import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

/// Recordatorio diario de medicación por notificación local (SPEC §5). Todo es
/// local: no hay servidor ni cuenta. Un único aviso al día a la hora elegida.

/// Claves de ajuste donde se guarda el estado del recordatorio.
const String ajusteRecordatorioActivo = 'recordatorio_activo';
const String ajusteRecordatorioHora = 'recordatorio_hora'; // 'HH:mm'

/// Siguiente ocurrencia diaria de [hora]:[minuto] a partir de [ahora]: hoy si
/// aún no ha pasado, mañana si ya pasó. Puro: la aritmética se prueba sin la
/// zona horaria del dispositivo.
DateTime proximaDiaria(DateTime ahora, int hora, int minuto) {
  var siguiente = DateTime(ahora.year, ahora.month, ahora.day, hora, minuto);
  if (!siguiente.isAfter(ahora)) {
    siguiente = siguiente.add(const Duration(days: 1));
  }
  return siguiente;
}

/// Formatea una hora como 'HH:mm'.
String horaIso(int hora, int minuto) =>
    '${hora.toString().padLeft(2, '0')}:${minuto.toString().padLeft(2, '0')}';

/// Lee una hora 'HH:mm' a (hora, minuto); null si no es válida.
(int, int)? parseHora(String? texto) {
  if (texto == null) return null;
  final p = texto.split(':');
  if (p.length != 2) return null;
  final h = int.tryParse(p[0]);
  final m = int.tryParse(p[1]);
  if (h == null || m == null || h < 0 || h > 23 || m < 0 || m > 59) return null;
  return (h, m);
}

const int _idRecordatorioDiario = 1001;

/// Las notificaciones de cita usan un id propio por cita, para no pisar el
/// recordatorio diario (1001) ni a las demás citas.
int _idNotifCita(int citaId) => 2000 + citaId;

class Recordatorios {
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _listo = false;

  /// Inicializa el plugin y la zona horaria. Idempotente.
  Future<void> init() async {
    if (_listo) return;
    tzdata.initializeTimeZones();
    try {
      final info = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(info.identifier));
    } catch (_) {
      // Si no se puede resolver, queda en UTC: el aviso sigue, con posible
      // desfase horario. No es motivo para que falle la app.
    }
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    await _plugin.initialize(
      settings: const InitializationSettings(android: android),
    );
    _listo = true;
  }

  /// Implementación Android del plugin (null en otras plataformas).
  AndroidFlutterLocalNotificationsPlugin? get _android =>
      _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();

  /// Pide el permiso de notificaciones (Android 13+) y, si hace falta, el de
  /// alarmas exactas ("Alarmas y recordatorios"). Devuelve si las
  /// notificaciones quedaron concedidas (true también donde no hay que
  /// pedirlas). El permiso de alarmas exactas es best-effort: si el usuario lo
  /// deniega, el recordatorio se programa en modo inexacto (ver [_modo]).
  Future<bool> pedirPermiso() async {
    await init();
    final concedido = await _android?.requestNotificationsPermission();
    final puedeExactas = await _android?.canScheduleExactNotifications() ?? true;
    if (puedeExactas != true) {
      await _android?.requestExactAlarmsPermission();
    }
    return concedido ?? true;
  }

  /// Modo de programación: exacto si el sistema permite alarmas exactas, e
  /// inexacto en caso contrario. Evita que la programación falle en Android 13+
  /// cuando el usuario no ha concedido "Alarmas y recordatorios".
  Future<AndroidScheduleMode> _modo() async {
    final exactas = await _android?.canScheduleExactNotifications() ?? true;
    return exactas == true
        ? AndroidScheduleMode.exactAllowWhileIdle
        : AndroidScheduleMode.inexactAllowWhileIdle;
  }

  /// Programa (o reprograma) el recordatorio diario a [hora]:[minuto].
  Future<void> programarDiario(int hora, int minuto) async {
    await init();
    final ahora = tz.TZDateTime.now(tz.local);
    final prox = proximaDiaria(ahora, hora, minuto);
    final cuando = tz.TZDateTime(
        tz.local, prox.year, prox.month, prox.day, prox.hour, prox.minute);
    final modo = await _modo();
    await _plugin.zonedSchedule(
      id: _idRecordatorioDiario,
      title: 'Diario EM',
      body: 'Es la hora de tu medicación. Marca la toma cuando la hagas.',
      scheduledDate: cuando,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'recordatorios_medicacion',
          'Recordatorios de medicación',
          channelDescription: 'Aviso diario a la hora que elijas.',
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
      androidScheduleMode: modo,
      matchDateTimeComponents: DateTimeComponents.time, // cada día a esa hora
    );
  }

  /// Cancela el recordatorio diario.
  Future<void> cancelar() async {
    await init();
    await _plugin.cancel(id: _idRecordatorioDiario);
  }

  /// Programa (o reprograma) el aviso de una cita para el día antes. Si la cita
  /// es en menos de 24 h, avisa en el momento; si ya pasó, cancela y no avisa.
  /// Reusar el mismo [citaId] reemplaza el aviso anterior.
  Future<void> programarCita(
    int citaId,
    DateTime cuando, {
    required String titulo,
    required String cuerpo,
  }) async {
    await init();
    final ahora = DateTime.now();
    if (!cuando.isAfter(ahora)) {
      await _plugin.cancel(id: _idNotifCita(citaId));
      return;
    }
    final diaAntes = cuando.subtract(const Duration(days: 1));
    final cuandoAviso = diaAntes.isAfter(ahora)
        ? diaAntes
        : ahora.add(const Duration(minutes: 1));
    final tzCuando = tz.TZDateTime(
      tz.local,
      cuandoAviso.year,
      cuandoAviso.month,
      cuandoAviso.day,
      cuandoAviso.hour,
      cuandoAviso.minute,
    );
    final modo = await _modo();
    await _plugin.zonedSchedule(
      id: _idNotifCita(citaId),
      title: titulo,
      body: cuerpo,
      scheduledDate: tzCuando,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'recordatorios_citas',
          'Recordatorios de citas',
          channelDescription: 'Aviso el día antes de una cita médica.',
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
      androidScheduleMode: modo,
    );
  }

  /// Cancela el aviso de una cita (al borrarla).
  Future<void> cancelarCita(int citaId) async {
    await init();
    await _plugin.cancel(id: _idNotifCita(citaId));
  }
}

/// Instancia única del servicio (lo usa la UI directamente).
final Recordatorios recordatorios = Recordatorios();

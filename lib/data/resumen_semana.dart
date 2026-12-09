/// Resumen de los últimos 7 días para la tira de «Hoy»: qué días hay check-in,
/// el ánimo de cada uno y la racha de días seguidos registrando hasta hoy.
/// Lógica pura y testeable; la pinta `_TiraSemana`.
library;

import 'checkin.dart';

/// Un día de la tira: su fecha ISO, la inicial del día de la semana, si es hoy
/// y el check-in de ese día (null si no se registró).
class DiaSemana {
  final String fecha;
  final String inicial; // L M X J V S D
  final bool esHoy;
  final Checkin? checkin;

  const DiaSemana({
    required this.fecha,
    required this.inicial,
    required this.esHoy,
    required this.checkin,
  });

  bool get registrado => checkin != null;
}

/// La semana (7 días, del más antiguo a hoy) y la racha hasta hoy.
class ResumenSemana {
  final List<DiaSemana> dias;
  final int racha; // días consecutivos con check-in terminando hoy

  const ResumenSemana({required this.dias, required this.racha});

  /// Nº de días con check-in en la ventana mostrada.
  int get registrados => dias.where((d) => d.registrado).length;
}

const List<String> _inicialesDia = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];

/// Construye el resumen de los [ventana] días que terminan en [hoy] a partir
/// de los check-ins indexados por fecha ISO. La racha cuenta hacia atrás desde
/// hoy mientras haya check-in (se queda dentro de la ventana).
ResumenSemana resumenSemana(
  DateTime hoy,
  Map<String, Checkin> porFecha, {
  int ventana = 7,
}) {
  final dias = <DiaSemana>[];
  for (var i = ventana - 1; i >= 0; i--) {
    final d = DateTime(hoy.year, hoy.month, hoy.day).subtract(Duration(days: i));
    final iso = Checkin.hoyIso(d);
    dias.add(DiaSemana(
      fecha: iso,
      inicial: _inicialesDia[d.weekday - 1],
      esHoy: i == 0,
      checkin: porFecha[iso],
    ));
  }
  var racha = 0;
  for (var i = dias.length - 1; i >= 0; i--) {
    if (dias[i].registrado) {
      racha++;
    } else {
      break;
    }
  }
  return ResumenSemana(dias: dias, racha: racha);
}

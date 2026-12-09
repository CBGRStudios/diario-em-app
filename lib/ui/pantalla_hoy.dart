import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../l10n/etiquetas.dart';
import '../data/checkin.dart';
import '../data/correlacion.dart';
import '../data/db.dart';
import '../data/resumen_semana.dart';
import 'checkin_sheet.dart';
import 'pantalla_brote.dart';
import 'pantalla_sintomas.dart';

/// Pestaña «Hoy»: encabezado con la fecha, el check-in de 1 toque como
/// protagonista, la tira de la semana (racha y últimos 7 días), los registros
/// del día y la banda del motor de correlación.
class PantallaHoy extends StatefulWidget {
  const PantallaHoy({super.key, required this.db});

  final AppDb db;

  @override
  State<PantallaHoy> createState() => _PantallaHoyState();
}

class _PantallaHoyState extends State<PantallaHoy> {
  Checkin? _hoy;
  int _numSintomas = 0;
  int _calorHoy = 0;
  ResultadoPatrones? _patrones;
  ResumenSemana? _semana;
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final ahora = DateTime.now();
    final hi = Checkin.hoyIso(ahora);
    final di = Checkin.hoyIso(ahora.subtract(const Duration(days: 6)));
    final c = await widget.db.checkinDeHoy();
    final sintomas = await widget.db.sintomasDe(hi);
    final patrones = await widget.db.patronesRecientes();
    final semanaCheckins = await widget.db.checkinsEntre(di, hi);
    if (!mounted) return;
    setState(() {
      _hoy = c;
      _numSintomas = sintomas.length;
      _calorHoy = sintomas['calor'] ?? 0;
      _patrones = patrones;
      _semana = resumenSemana(
        ahora,
        {for (final x in semanaCheckins) x.fecha: x},
      );
      _cargando = false;
    });
  }

  Future<void> _abrirSintomas() async {
    final guardado = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            PantallaSintomas(db: widget.db, fecha: Checkin.hoyIso()),
      ),
    );
    if (guardado == true) await _cargar();
  }

  Future<void> _abrirBrote() async {
    await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => PantallaBrote(db: widget.db, fecha: Checkin.hoyIso()),
      ),
    );
  }

  Future<void> _abrirCheckin() async {
    final resultado = await mostrarHojaCheckin(
      context,
      inicial: _hoy,
      calorInicial: _calorHoy,
    );
    if (resultado == null) return;
    final (checkin, calor) = resultado;
    await widget.db.guardarCheckin(checkin);
    // El calor se guarda como el síntoma `calor`, que el motor ya cruza con el
    // ánimo y la fatiga (Uhthoff). guardarSintomas solo toca esa clave.
    await widget.db.guardarSintomas(checkin.fecha, {'calor': calor});
    if (!mounted) return;
    setState(() {
      _hoy = checkin;
      _calorHoy = calor;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context)!.checkinGuardado)),
    );
    await _cargar(); // refresca el resumen, la semana y los patrones
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final hecho = _hoy != null;
    return Scaffold(
      appBar: AppBar(title: const Text('Diario EM')),
      body: SafeArea(
        child: _cargando
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                children: [
                  _Encabezado(hecho: hecho),
                  const SizedBox(height: 16),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: _TarjetaCheckin(
                      key: ValueKey(hecho),
                      hecho: hecho,
                      checkin: _hoy,
                      calor: _calorHoy,
                      onPulsar: _abrirCheckin,
                    ),
                  ),
                  if (_semana != null) ...[
                    const SizedBox(height: 16),
                    _TiraSemana(resumen: _semana!),
                  ],
                  const SizedBox(height: 20),
                  _RegistroExtra(
                    icono: Icons.healing_outlined,
                    titulo: l.hoySintomasTitulo,
                    subtitulo: _numSintomas > 0
                        ? l.hoySintomasRegistrados(_numSintomas)
                        : l.hoyTocaRegistrar,
                    marcado: _numSintomas > 0,
                    onPulsar: _abrirSintomas,
                  ),
                  const SizedBox(height: 10),
                  _RegistroExtra(
                    icono: Icons.warning_amber_outlined,
                    titulo: l.hoyBroteTitulo,
                    subtitulo: l.hoyBroteSubtitulo,
                    marcado: false,
                    onPulsar: _abrirBrote,
                  ),
                  const SizedBox(height: 24),
                  if (_patrones != null) _BandaPatrones(resultado: _patrones!),
                ],
              ),
      ),
    );
  }
}

/// Encabezado de «Hoy»: fecha en español y un saludo según falte o no el
/// check-in del día.
class _Encabezado extends StatelessWidget {
  const _Encabezado({required this.hecho});

  final bool hecho;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final fecha =
        DateFormat.MMMMEEEEd(Localizations.localeOf(context).toString())
            .format(DateTime.now());
    final fechaCap =
        fecha.isEmpty ? fecha : fecha[0].toUpperCase() + fecha.substring(1);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          fechaCap,
          style: theme.textTheme.labelLarge?.copyWith(
            color: theme.colorScheme.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 2),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: Text(
            hecho ? l.hoyTodoAnotado : l.hoyComoEstas,
            key: ValueKey(hecho),
            style: theme.textTheme.headlineSmall,
          ),
        ),
      ],
    );
  }
}

/// Tarjeta protagonista del check-in de 1 toque. Si ya está hecho, muestra el
/// resumen dentro y el botón pasa a «editar».
class _TarjetaCheckin extends StatelessWidget {
  const _TarjetaCheckin({
    super.key,
    required this.hecho,
    required this.checkin,
    required this.calor,
    required this.onPulsar,
  });

  final bool hecho;
  final Checkin? checkin;
  final int calor;
  final VoidCallback onPulsar;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final c = checkin;
    return Card(
      color: theme.colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (hecho && c != null) ...[
              Row(
                children: [
                  Text(
                    Checkin.animoEmoji[c.animo],
                    style: const TextStyle(fontSize: 34),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          animoL10n(l, c.animo),
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: theme.colorScheme.onPrimaryContainer,
                          ),
                        ),
                        Text(
                          '${l.etqFatiga}: ${fatigaL10n(l, c.fatiga)}'
                          '${calor > 0 ? ' · ${l.etqCalor}: ${calorL10n(l, calor)}' : ''}',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (c.nota != null && c.nota!.isNotEmpty) ...[
                const SizedBox(height: 12),
                Text(
                  c.nota!,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),
              ],
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: onPulsar,
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                ),
                child: Text(l.hoyEditarCheckin),
              ),
            ] else ...[
              Text(
                l.hoyCheckinTitulo,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l.hoyCheckinSubtitulo,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: onPulsar,
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(64),
                  textStyle: theme.textTheme.titleMedium,
                ),
                child: Text(l.hoyHacerCheckin),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Tira de la semana: racha de días seguidos y los últimos 7 días con su ánimo
/// (emoji) o un hueco si no hubo check-in. Hoy va resaltado.
class _TiraSemana extends StatelessWidget {
  const _TiraSemana({required this.resumen});

  final ResumenSemana resumen;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final racha = resumen.racha;
    final textoRacha = racha == 0 ? l.hoyRachaEmpieza : l.hoyRacha(racha);
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.local_fire_department_outlined,
                    size: 20, color: theme.colorScheme.primary),
                const SizedBox(width: 6),
                Text(textoRacha, style: theme.textTheme.titleSmall),
                const Spacer(),
                Text(
                  '${resumen.registrados}/7',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [for (final d in resumen.dias) _Dia(dia: d)],
            ),
          ],
        ),
      ),
    );
  }
}

class _Dia extends StatelessWidget {
  const _Dia({required this.dia});

  final DiaSemana dia;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return Column(
      children: [
        Text(
          dia.inicial,
          style: theme.textTheme.labelSmall?.copyWith(
            color: dia.esHoy ? cs.primary : cs.onSurfaceVariant,
            fontWeight: dia.esHoy ? FontWeight.w700 : FontWeight.w400,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          width: 36,
          height: 36,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: dia.registrado
                ? cs.primaryContainer
                : cs.surfaceContainerHighest,
            shape: BoxShape.circle,
            border: dia.esHoy
                ? Border.all(color: cs.primary, width: 2)
                : null,
          ),
          child: dia.registrado
              ? Text(
                  Checkin.animoEmoji[dia.checkin!.animo],
                  style: const TextStyle(fontSize: 18),
                )
              : Icon(Icons.remove, size: 14, color: cs.outlineVariant),
        ),
      ],
    );
  }
}

/// Fila-tarjeta para los registros secundarios (síntomas, brote): icono,
/// título, subtítulo y una marca cuando ya hay algo hoy.
class _RegistroExtra extends StatelessWidget {
  const _RegistroExtra({
    required this.icono,
    required this.titulo,
    required this.subtitulo,
    required this.marcado,
    required this.onPulsar,
  });

  final IconData icono;
  final String titulo;
  final String subtitulo;
  final bool marcado;
  final VoidCallback onPulsar;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: InkWell(
        onTap: onPulsar,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Icon(icono, color: theme.colorScheme.primary),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(titulo, style: theme.textTheme.titleSmall),
                    const SizedBox(height: 2),
                    Text(
                      subtitulo,
                      style: theme.textTheme.bodySmall
                          ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              Icon(
                marcado ? Icons.check_circle : Icons.chevron_right,
                color: marcado
                    ? theme.colorScheme.primary
                    : theme.colorScheme.outline,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Banda del motor de correlación (SPEC §7). Muestra posibles relaciones en
/// los datos de la persona, con el «N de días» detrás, o explica por qué aún
/// no dice nada. Nunca afirma causas ni nada por debajo del umbral.
class _BandaPatrones extends StatelessWidget {
  const _BandaPatrones({required this.resultado});

  final ResultadoPatrones resultado;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    return Card(
      color: theme.colorScheme.secondaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.auto_graph,
                    size: 20, color: theme.colorScheme.onSecondaryContainer),
                const SizedBox(width: 8),
                Text(
                  l.hoyPatronesTitulo,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.onSecondaryContainer,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ..._contenido(theme, l),
          ],
        ),
      ),
    );
  }

  List<Widget> _contenido(ThemeData theme, AppLocalizations l) {
    final onCont = theme.colorScheme.onSecondaryContainer;
    final tenue = onCont.withValues(alpha: 0.75);
    if (!resultado.suficientesDatos) {
      final progreso = resultado.nMin == 0
          ? 0.0
          : (resultado.diasConCheckin / resultado.nMin).clamp(0.0, 1.0);
      return [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: progreso,
            minHeight: 8,
            backgroundColor: onCont.withValues(alpha: 0.15),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          l.hoyPatronesProgreso(resultado.diasConCheckin, resultado.nMin),
          style: theme.textTheme.bodyMedium?.copyWith(color: onCont),
        ),
      ];
    }
    if (resultado.patrones.isEmpty) {
      return [
        Text(
          l.hoyPatronesSinRelaciones(resultado.diasConCheckin),
          style: theme.textTheme.bodyMedium?.copyWith(color: onCont),
        ),
      ];
    }
    return [
      for (final p in resultado.patrones)
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(p.frase,
                  style: theme.textTheme.bodyLarge?.copyWith(color: onCont)),
              Text(
                l.hoyPatronesSegun(
                    p.fuerte ? l.hoyRelacionFuerte : l.hoyRelacionModerada,
                    p.n),
                style: theme.textTheme.bodySmall?.copyWith(color: tenue),
              ),
            ],
          ),
        ),
      Text(
        l.hoyPatronesAviso,
        style: theme.textTheme.bodySmall?.copyWith(color: tenue),
      ),
    ];
  }
}

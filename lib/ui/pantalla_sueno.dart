import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../l10n/etiquetas.dart';
import '../data/db.dart';
import '../data/sueno.dart';
import 'mini_grafica.dart';

/// Control de sueño: a qué hora te acuestas y te levantas, y cuántos
/// despertares. Con botones «Me voy a dormir» / «Me levanto» para la noche de
/// hoy, y edición manual de las horas. Todo se guarda en el dispositivo.
class PantallaSueno extends StatefulWidget {
  const PantallaSueno({super.key, required this.db});

  final AppDb db;

  @override
  State<PantallaSueno> createState() => _PantallaSuenoState();
}

class _PantallaSuenoState extends State<PantallaSueno> {
  List<Sueno> _noches = [];
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final noches = await widget.db.suenos();
    if (!mounted) return;
    setState(() {
      _noches = noches;
      _cargando = false;
    });
  }

  String get _nocheActual => Sueno.nocheDe(DateTime.now());

  Future<void> _dormir() async {
    await widget.db.fijarAcostado(_nocheActual, DateTime.now());
    await _cargar();
  }

  Future<void> _levantar() async {
    await widget.db.fijarLevantado(_nocheActual, DateTime.now());
    await _cargar();
  }

  Future<void> _despertares(int delta) async {
    await widget.db.ajustarDespertares(_nocheActual, delta);
    await _cargar();
  }

  Future<void> _editar(String fecha) async {
    final cambio = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => _EditorSueno(db: widget.db, fecha: fecha),
      ),
    );
    if (cambio == true) await _cargar();
  }

  @override
  Widget build(BuildContext context) {
    final nocheActual = _nocheActual;
    final actual = _noches.firstWhere(
      (s) => s.fecha == nocheActual,
      orElse: () => Sueno(fecha: nocheActual),
    );
    final historial =
        _noches.where((s) => s.fecha != nocheActual).toList();
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l.suenoTitulo)),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
              children: [
                _TarjetaNoche(
                  sueno: actual,
                  onDormir: _dormir,
                  onLevantar: _levantar,
                  onMas: () => _despertares(1),
                  onMenos: () => _despertares(-1),
                  onEditar: () => _editar(actual.fecha),
                ),
                if (serieMinutosSueno(_noches).length >= 2) ...[
                  const SizedBox(height: 16),
                  _TarjetaGrafica(serie: serieMinutosSueno(_noches)),
                ],
                if (historial.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  Text(l.navHistorial,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                          )),
                  const SizedBox(height: 8),
                  for (final s in historial)
                    _TarjetaHistorial(sueno: s, onTap: () => _editar(s.fecha)),
                ],
              ],
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _editar(Sueno.nocheDe(DateTime.now())),
        icon: const Icon(Icons.edit_calendar_outlined),
        label: Text(l.suenoAMano),
      ),
    );
  }
}

/// «7 h 30 min», «8 h», «45 min».
String formatearDuracion(Duration d) {
  final h = d.inHours;
  final m = d.inMinutes % 60;
  if (h > 0 && m > 0) return '$h h $m min';
  if (h > 0) return '$h h';
  return '$m min';
}

String _hhmm(DateTime d) =>
    '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

/// Color de cada valoración del sueño, dentro del esquema del tema.
Color colorCalidad(CalidadSueno c, ColorScheme cs) => switch (c) {
      CalidadSueno.bueno => cs.primary,
      CalidadSueno.aceptable => cs.tertiary,
      CalidadSueno.justo => cs.secondary,
      CalidadSueno.malo => cs.error,
    };

/// Tarjeta de la noche actual: botones de dormir/levantar, despertares y
/// resumen con la duración.
class _TarjetaNoche extends StatelessWidget {
  const _TarjetaNoche({
    required this.sueno,
    required this.onDormir,
    required this.onLevantar,
    required this.onMas,
    required this.onMenos,
    required this.onEditar,
  });

  final Sueno sueno;
  final VoidCallback onDormir;
  final VoidCallback onLevantar;
  final VoidCallback onMas;
  final VoidCallback onMenos;
  final VoidCallback onEditar;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final cs = theme.colorScheme;
    final acostado = sueno.horaAcostado;
    final levantado = sueno.horaLevantado;
    final dur = sueno.duracion;
    return Card(
      color: cs.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l.suenoEstaNoche,
              style: theme.textTheme.titleMedium
                  ?.copyWith(color: cs.onPrimaryContainer),
            ),
            const SizedBox(height: 2),
            Text(
              fechaLargaL10n(context, DateTime.parse(sueno.fecha)),
              style: theme.textTheme.bodyMedium?.copyWith(
                color: cs.onPrimaryContainer.withValues(alpha: 0.8),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _Dato(
                    icono: Icons.bedtime_outlined,
                    etiqueta: l.suenoMeAcoste,
                    valor: acostado != null ? _hhmm(acostado) : '—',
                  ),
                ),
                Expanded(
                  child: _Dato(
                    icono: Icons.wb_sunny_outlined,
                    etiqueta: l.suenoMeLevante,
                    valor: levantado != null ? _hhmm(levantado) : '—',
                  ),
                ),
              ],
            ),
            if (dur != null) ...[
              const SizedBox(height: 12),
              Text(
                l.suenoHasDormido(formatearDuracion(dur)),
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: cs.onPrimaryContainer,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (sueno.calidad != null)
                Text(
                  calidadSuenoL10n(l, sueno.calidad!),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: cs.onPrimaryContainer.withValues(alpha: 0.85),
                  ),
                ),
            ],
            const SizedBox(height: 16),
            if (acostado == null)
              FilledButton.icon(
                onPressed: onDormir,
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(56),
                ),
                icon: const Icon(Icons.bedtime),
                label: Text(l.suenoVoyDormir),
              )
            else if (levantado == null)
              FilledButton.icon(
                onPressed: onLevantar,
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(56),
                ),
                icon: const Icon(Icons.wb_sunny),
                label: Text(l.suenoMeLevanto),
              ),
            const SizedBox(height: 12),
            // Despertares.
            Row(
              children: [
                Icon(Icons.nightlight_outlined,
                    size: 20, color: cs.onPrimaryContainer),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(l.suenoDespertares,
                      style: theme.textTheme.bodyLarge
                          ?.copyWith(color: cs.onPrimaryContainer)),
                ),
                IconButton.filledTonal(
                  onPressed: sueno.despertares > 0 ? onMenos : null,
                  icon: const Icon(Icons.remove),
                  tooltip: l.suenoUnoMenos,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text('${sueno.despertares}',
                      style: theme.textTheme.titleLarge
                          ?.copyWith(color: cs.onPrimaryContainer)),
                ),
                IconButton.filledTonal(
                  onPressed: onMas,
                  icon: const Icon(Icons.add),
                  tooltip: l.suenoUnoMas,
                ),
              ],
            ),
            const SizedBox(height: 4),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: onEditar,
                icon: const Icon(Icons.edit_outlined, size: 18),
                label: Text(l.suenoEditarHoras),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Mini-gráfica de horas dormidas por noche (como las del Historial), con la
/// media debajo. [serie] son minutos por noche en orden cronológico.
class _TarjetaGrafica extends StatelessWidget {
  const _TarjetaGrafica({required this.serie});

  final List<int> serie;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final cs = theme.colorScheme;
    final media = serie.reduce((a, b) => a + b) / serie.length;
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.show_chart, size: 20, color: cs.primary),
                const SizedBox(width: 6),
                Text(l.suenoHorasDormidas, style: theme.textTheme.titleSmall),
                const Spacer(),
                Text(l.suenoNNoches(serie.length),
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: cs.onSurfaceVariant)),
              ],
            ),
            const SizedBox(height: 8),
            MiniGrafica(
              valores: serie,
              maximo: maxMinutosGrafica,
              color: cs.primary,
            ),
            const SizedBox(height: 6),
            Text(
              l.suenoMediaPie(
                  formatearDuracion(Duration(minutes: media.round()))),
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: cs.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}

class _Dato extends StatelessWidget {
  const _Dato({
    required this.icono,
    required this.etiqueta,
    required this.valor,
  });

  final IconData icono;
  final String etiqueta;
  final String valor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return Column(
      children: [
        Icon(icono, color: cs.onPrimaryContainer),
        const SizedBox(height: 4),
        Text(etiqueta,
            style: theme.textTheme.bodySmall?.copyWith(
                color: cs.onPrimaryContainer.withValues(alpha: 0.8))),
        Text(valor,
            style: theme.textTheme.titleLarge
                ?.copyWith(color: cs.onPrimaryContainer)),
      ],
    );
  }
}

class _TarjetaHistorial extends StatelessWidget {
  const _TarjetaHistorial({required this.sueno, required this.onTap});

  final Sueno sueno;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final cs = theme.colorScheme;
    final a = sueno.horaAcostado;
    final lev = sueno.horaLevantado;
    final dur = sueno.duracion;
    final horas = (a != null && lev != null)
        ? '${_hhmm(a)} → ${_hhmm(lev)}'
        : (a != null ? l.suenoAcosteALas(_hhmm(a)) : l.suenoSinHoras);
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(fechaLargaL10n(context, DateTime.parse(sueno.fecha)),
                        style: theme.textTheme.titleSmall),
                    const SizedBox(height: 2),
                    Text(horas,
                        style: theme.textTheme.bodyMedium
                            ?.copyWith(color: cs.onSurfaceVariant)),
                    if (sueno.despertares > 0)
                      Text(l.suenoNDespertares(sueno.despertares),
                          style: theme.textTheme.bodySmall
                              ?.copyWith(color: cs.outline)),
                    if (sueno.calidad != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          calidadSuenoL10n(l, sueno.calidad!),
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: colorCalidad(sueno.calidad!, cs),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              if (dur != null)
                Text(formatearDuracion(dur),
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: cs.primary,
                      fontWeight: FontWeight.w700,
                    )),
            ],
          ),
        ),
      ),
    );
  }
}

/// Editor manual de una noche: fecha, hora de acostarse, hora de levantarse y
/// despertares. Reconstruye las fecha-hora (si la hora de levantarse es
/// anterior o igual a la de acostarse, se entiende que es del día siguiente).
class _EditorSueno extends StatefulWidget {
  const _EditorSueno({required this.db, required this.fecha});

  final AppDb db;
  final String fecha;

  @override
  State<_EditorSueno> createState() => _EditorSuenoState();
}

class _EditorSuenoState extends State<_EditorSueno> {
  late DateTime _noche;
  TimeOfDay _acostado = const TimeOfDay(hour: 23, minute: 0);
  TimeOfDay _levantado = const TimeOfDay(hour: 7, minute: 0);
  int _despertares = 0;
  bool _existia = false;
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _noche = DateTime.parse(widget.fecha);
    _cargar();
  }

  Future<void> _cargar() async {
    final s = await widget.db.suenoDe(widget.fecha);
    if (!mounted) return;
    setState(() {
      if (s != null) {
        _existia = true;
        final a = s.horaAcostado;
        final l = s.horaLevantado;
        if (a != null) _acostado = TimeOfDay(hour: a.hour, minute: a.minute);
        if (l != null) _levantado = TimeOfDay(hour: l.hour, minute: l.minute);
        _despertares = s.despertares;
      }
      _cargando = false;
    });
  }

  Future<void> _elegirNoche() async {
    final hoy = DateTime.now();
    final elegida = await showDatePicker(
      context: context,
      initialDate: _noche,
      firstDate: DateTime(hoy.year - 1),
      lastDate: hoy,
    );
    if (elegida == null) return;
    setState(() => _noche = elegida);
  }

  Future<void> _elegirHora(bool acostado) async {
    final elegida = await showTimePicker(
      context: context,
      initialTime: acostado ? _acostado : _levantado,
    );
    if (elegida == null) return;
    setState(() {
      if (acostado) {
        _acostado = elegida;
      } else {
        _levantado = elegida;
      }
    });
  }

  Future<void> _guardar() async {
    final noche = DateTime(_noche.year, _noche.month, _noche.day);
    final bed = DateTime(
        noche.year, noche.month, noche.day, _acostado.hour, _acostado.minute);
    final bedMin = _acostado.hour * 60 + _acostado.minute;
    final wakeMin = _levantado.hour * 60 + _levantado.minute;
    final diaDespierta =
        wakeMin <= bedMin ? noche.add(const Duration(days: 1)) : noche;
    final wake = DateTime(diaDespierta.year, diaDespierta.month,
        diaDespierta.day, _levantado.hour, _levantado.minute);
    await widget.db.guardarSueno(Sueno(
      fecha: Sueno.isoFecha(noche),
      acostado: Sueno.isoDateTime(bed),
      levantado: Sueno.isoDateTime(wake),
      despertares: _despertares,
    ));
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  Future<void> _eliminar() async {
    await widget.db.eliminarSueno(widget.fecha);
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final bedMin = _acostado.hour * 60 + _acostado.minute;
    final wakeMin = _levantado.hour * 60 + _levantado.minute;
    final cruza = wakeMin <= bedMin;
    final durMin = (cruza ? wakeMin + 24 * 60 : wakeMin) - bedMin;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.suenoEditorTitulo),
        actions: [
          if (_existia)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: l.eliminar,
              onPressed: _cargando ? null : _eliminar,
            ),
          IconButton(
            icon: const Icon(Icons.check),
            tooltip: l.guardar,
            onPressed: _cargando ? null : _guardar,
          ),
        ],
      ),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.calendar_today_outlined),
                  title: Text(l.suenoNocheDel),
                  trailing: Text(fechaLargaL10n(context, _noche),
                      style: theme.textTheme.titleMedium),
                  onTap: _elegirNoche,
                ),
                const Divider(),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.bedtime_outlined),
                  title: Text(l.suenoMeAcoste),
                  trailing: Text(_acostado.format(context),
                      style: theme.textTheme.titleMedium),
                  onTap: () => _elegirHora(true),
                ),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.wb_sunny_outlined),
                  title: Text(l.suenoMeLevante),
                  subtitle:
                      cruza ? Text(l.suenoDiaSiguiente) : null,
                  trailing: Text(_levantado.format(context),
                      style: theme.textTheme.titleMedium),
                  onTap: () => _elegirHora(false),
                ),
                const SizedBox(height: 8),
                Text(
                  l.suenoDormirias(
                      formatearDuracion(Duration(minutes: durMin))),
                  style: theme.textTheme.bodyMedium
                      ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                ),
                const Divider(height: 32),
                Row(
                  children: [
                    Expanded(child: Text(l.suenoDespertares)),
                    IconButton.filledTonal(
                      onPressed: _despertares > 0
                          ? () => setState(() => _despertares--)
                          : null,
                      icon: const Icon(Icons.remove),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text('$_despertares',
                          style: theme.textTheme.titleLarge),
                    ),
                    IconButton.filledTonal(
                      onPressed: () => setState(() => _despertares++),
                      icon: const Icon(Icons.add),
                    ),
                  ],
                ),
              ],
            ),
    );
  }
}

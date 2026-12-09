import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../l10n/etiquetas.dart';
import '../calendario/calendario.dart';
import '../data/cita.dart';
import '../data/db.dart';
import '../notificaciones/recordatorios.dart';

/// Citas médicas: próximas visitas (neurólogo, rehabilitación, analíticas…)
/// con aviso el día antes. Se guardan en el dispositivo y, con un toque, se
/// pueden añadir al calendario de Android.
class PantallaCitas extends StatefulWidget {
  const PantallaCitas({super.key, required this.db});

  final AppDb db;

  @override
  State<PantallaCitas> createState() => _PantallaCitasState();
}

class _PantallaCitasState extends State<PantallaCitas> {
  List<Cita> _citas = [];
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final citas = await widget.db.citas();
    if (!mounted) return;
    setState(() {
      _citas = citas;
      _cargando = false;
    });
  }

  Future<void> _editar([Cita? inicial]) async {
    final cambio = await mostrarEditorCita(context, widget.db, inicial: inicial);
    if (cambio == true) await _cargar();
  }

  Future<void> _alCalendario(Cita c) async {
    final err = AppLocalizations.of(context)!.citasSinCalendario;
    final ok = await anadirCitaAlCalendario(c);
    if (!mounted) return;
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(err)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final ahora = DateTime.now();
    final proximas = _citas.where((c) => c.fechaHora.isAfter(ahora)).toList();
    final pasadas =
        _citas.reversed.where((c) => !c.fechaHora.isAfter(ahora)).toList();
    return Scaffold(
      appBar: AppBar(title: Text(l.citasTitulo)),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : _citas.isEmpty
              ? const _Vacio()
              : ListView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
                  children: [
                    if (proximas.isNotEmpty) ...[
                      _Titulo(l.citasProximas),
                      for (final c in proximas)
                        _TarjetaCita(
                          cita: c,
                          onEditar: () => _editar(c),
                          onCalendario: () => _alCalendario(c),
                        ),
                    ],
                    if (pasadas.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      _Titulo(l.citasPasadas),
                      for (final c in pasadas)
                        _TarjetaCita(
                          cita: c,
                          pasada: true,
                          onEditar: () => _editar(c),
                        ),
                    ],
                  ],
                ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _editar(),
        icon: const Icon(Icons.add),
        label: Text(l.anadir),
      ),
    );
  }
}

/// Fecha y hora legibles de una cita: «Miércoles, 3 de diciembre · 10:30».
String citaLegible(BuildContext context, DateTime d) {
  final hh = d.hour.toString().padLeft(2, '0');
  final mm = d.minute.toString().padLeft(2, '0');
  return '${fechaLargaL10n(context, d)} · $hh:$mm';
}

class _Titulo extends StatelessWidget {
  const _Titulo(this.texto);
  final String texto;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 4),
      child: Text(
        texto,
        style: theme.textTheme.titleMedium
            ?.copyWith(color: theme.colorScheme.primary),
      ),
    );
  }
}

class _TarjetaCita extends StatelessWidget {
  const _TarjetaCita({
    required this.cita,
    required this.onEditar,
    this.onCalendario,
    this.pasada = false,
  });

  final Cita cita;
  final VoidCallback onEditar;
  final VoidCallback? onCalendario;
  final bool pasada;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final cs = theme.colorScheme;
    final d = cita.fechaHora;
    return Opacity(
      opacity: pasada ? 0.6 : 1,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 8, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Fecha(d: d),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(cita.titulo, style: theme.textTheme.titleMedium),
                        Text(
                          citaLegible(context, d),
                          style: theme.textTheme.bodyMedium
                              ?.copyWith(color: cs.onSurfaceVariant),
                        ),
                        if (cita.lugar != null && cita.lugar!.trim().isNotEmpty)
                          Row(
                            children: [
                              Icon(Icons.place_outlined,
                                  size: 15, color: cs.outline),
                              const SizedBox(width: 3),
                              Expanded(
                                child: Text(cita.lugar!,
                                    style: theme.textTheme.bodyMedium),
                              ),
                            ],
                          ),
                        if (cita.nota != null && cita.nota!.trim().isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Text(cita.nota!,
                                style: theme.textTheme.bodySmall
                                    ?.copyWith(color: cs.outline)),
                          ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit_outlined),
                    tooltip: l.editar,
                    onPressed: onEditar,
                  ),
                ],
              ),
              if (onCalendario != null)
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton.icon(
                    onPressed: onCalendario,
                    icon: const Icon(Icons.event_available, size: 18),
                    label: Text(l.citasAlCalendario),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Recuadro con el día y el mes, como una hoja de calendario.
class _Fecha extends StatelessWidget {
  const _Fecha({required this.d});
  final DateTime d;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final locale = Localizations.localeOf(context).toString();
    final mes = DateFormat.MMM(locale).format(d).toUpperCase();
    return Container(
      width: 52,
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: cs.primaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            d.day.toString(),
            style: TextStyle(
              color: cs.onPrimaryContainer,
              fontWeight: FontWeight.w700,
              fontSize: 20,
              height: 1,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            mes,
            style: TextStyle(
              color: cs.onPrimaryContainer,
              fontWeight: FontWeight.w600,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

class _Vacio extends StatelessWidget {
  const _Vacio();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.event_outlined,
              size: 64,
              color: theme.colorScheme.primary.withValues(alpha: 0.6)),
          const SizedBox(height: 16),
          Text(l.citasVacioTitulo, style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(
            l.citasVacioCuerpo,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium
                ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

/// Alta o edición de una cita. Guarda o elimina y devuelve `true` si cambió.
Future<bool?> mostrarEditorCita(
  BuildContext context,
  AppDb db, {
  Cita? inicial,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _EditorCita(db: db, inicial: inicial),
  );
}

class _EditorCita extends StatefulWidget {
  const _EditorCita({required this.db, this.inicial});

  final AppDb db;
  final Cita? inicial;

  @override
  State<_EditorCita> createState() => _EditorCitaState();
}

class _EditorCitaState extends State<_EditorCita> {
  late final TextEditingController _titulo;
  late final TextEditingController _lugar;
  late final TextEditingController _nota;
  late DateTime _cuando;
  bool _guardando = false;

  @override
  void initState() {
    super.initState();
    final ini = widget.inicial;
    _titulo = TextEditingController(text: ini?.titulo ?? '');
    _lugar = TextEditingController(text: ini?.lugar ?? '');
    _nota = TextEditingController(text: ini?.nota ?? '');
    _cuando = ini?.fechaHora ??
        DateTime.now().add(const Duration(days: 1)).copyWith(
              hour: 10,
              minute: 0,
              second: 0,
              millisecond: 0,
              microsecond: 0,
            );
  }

  @override
  void dispose() {
    _titulo.dispose();
    _lugar.dispose();
    _nota.dispose();
    super.dispose();
  }

  Future<void> _elegirFecha() async {
    final hoy = DateTime.now();
    final elegida = await showDatePicker(
      context: context,
      initialDate: _cuando,
      firstDate: DateTime(hoy.year - 1),
      lastDate: DateTime(hoy.year + 3),
    );
    if (elegida == null) return;
    setState(() {
      _cuando = _cuando.copyWith(
        year: elegida.year,
        month: elegida.month,
        day: elegida.day,
      );
    });
  }

  Future<void> _elegirHora() async {
    final elegida = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: _cuando.hour, minute: _cuando.minute),
    );
    if (elegida == null) return;
    setState(() {
      _cuando = _cuando.copyWith(hour: elegida.hour, minute: elegida.minute);
    });
  }

  String? _limpio(TextEditingController c) {
    final t = c.text.trim();
    return t.isEmpty ? null : t;
  }

  Future<void> _guardar() async {
    final l = AppLocalizations.of(context)!;
    final titulo = _titulo.text.trim();
    if (titulo.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l.citasTituloVacio)),
      );
      return;
    }
    setState(() => _guardando = true);

    final cita = Cita(
      id: widget.inicial?.id,
      cuando: Cita.isoDe(_cuando),
      titulo: titulo,
      lugar: _limpio(_lugar),
      nota: _limpio(_nota),
    );

    // Texto del aviso del día antes, resuelto antes del await (usa el context).
    final legible = citaLegible(context, _cuando);
    final cuerpo = cita.lugar != null ? '$legible · ${cita.lugar}' : legible;
    final tituloAviso = l.citasAvisoTitulo(titulo);

    final id = await widget.db.guardarCita(cita);
    await recordatorios.programarCita(
      id,
      _cuando,
      titulo: tituloAviso,
      cuerpo: cuerpo,
    );

    if (!mounted) return;
    Navigator.pop(context, true);
  }

  Future<void> _eliminar() async {
    final cita = widget.inicial!;
    await recordatorios.cancelarCita(cita.id!);
    await widget.db.eliminarCita(cita.id!);
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final insets = MediaQuery.of(context).viewInsets.bottom;
    final editando = widget.inicial != null;
    final hh = _cuando.hour.toString().padLeft(2, '0');
    final mm = _cuando.minute.toString().padLeft(2, '0');
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, 16 + insets),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              editando ? l.citasEditar : l.citasNueva,
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _titulo,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l.citasPara,
                hintText: l.citasParaHint,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _guardando ? null : _elegirFecha,
                    icon: const Icon(Icons.calendar_today, size: 18),
                    label: Text(fechaLargaL10n(context, _cuando)),
                  ),
                ),
                const SizedBox(width: 12),
                OutlinedButton.icon(
                  onPressed: _guardando ? null : _elegirHora,
                  icon: const Icon(Icons.schedule, size: 18),
                  label: Text('$hh:$mm'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _lugar,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l.citasLugar,
                hintText: l.citasLugarHint,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nota,
              textCapitalization: TextCapitalization.sentences,
              maxLines: 3,
              minLines: 1,
              decoration: InputDecoration(
                labelText: l.notaOpcional,
                hintText: l.citasNotaHint,
              ),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _guardando ? null : _guardar,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(56),
              ),
              child: _guardando
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(l.guardar),
            ),
            if (editando)
              TextButton(
                onPressed: _guardando ? null : _eliminar,
                child: Text(l.eliminar),
              ),
          ],
        ),
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../l10n/etiquetas.dart';
import '../data/checkin.dart';
import '../data/db.dart';
import '../data/medicamento.dart';

/// Medicación y TME (SPEC §5, pantalla 4). Lista los medicamentos activos,
/// permite darlos de alta/editar y marcar la toma de hoy (adherencia).
/// Los recordatorios por notificación quedan para un paso posterior.
class PantallaMedicacion extends StatefulWidget {
  const PantallaMedicacion({super.key, required this.db});

  final AppDb db;

  @override
  State<PantallaMedicacion> createState() => _PantallaMedicacionState();
}

class _PantallaMedicacionState extends State<PantallaMedicacion> {
  final String _hoy = Checkin.hoyIso();

  List<Medicamento> _meds = [];
  Set<int> _tomadas = {};
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final meds = await widget.db.medicamentosActivos();
    final tomadas = await widget.db.tomasDe(_hoy);
    if (!mounted) return;
    setState(() {
      _meds = meds;
      _tomadas = tomadas;
      _cargando = false;
    });
  }

  Future<void> _toggle(Medicamento m, bool tomada) async {
    await widget.db.marcarToma(_hoy, m.id!, tomada);
    if (!mounted) return;
    setState(() {
      if (tomada) {
        _tomadas.add(m.id!);
      } else {
        _tomadas.remove(m.id!);
      }
    });
  }

  Future<void> _editar([Medicamento? inicial]) async {
    final cambio = await mostrarEditorMedicamento(
      context,
      widget.db,
      inicial: inicial,
    );
    if (cambio == true) await _cargar();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l.medTitulo)),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : _meds.isEmpty
              ? const _Vacio()
              : ListView(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 88),
                  children: [
                    for (final m in _meds) ...[
                      Card(
                        color: _tomadas.contains(m.id)
                            ? theme.colorScheme.primaryContainer
                            : null,
                        child: CheckboxListTile(
                          controlAffinity: ListTileControlAffinity.leading,
                          value: _tomadas.contains(m.id),
                          onChanged: (v) => _toggle(m, v ?? false),
                          title: Text(m.nombre,
                              style: theme.textTheme.titleSmall),
                          subtitle: Text(_subtitulo(l, m)),
                          secondary: IconButton(
                            icon: const Icon(Icons.edit_outlined),
                            tooltip: l.editar,
                            onPressed: () => _editar(m),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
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

String _subtitulo(AppLocalizations l, Medicamento m) => [
      tipoMedL10n(l, m.tipo),
      if (m.dosis != null && m.dosis!.isNotEmpty) m.dosis!,
      if (m.pauta != null && m.pauta!.isNotEmpty) m.pauta!,
    ].join(' · ');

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
          Icon(Icons.medication_outlined,
              size: 64, color: theme.colorScheme.primary.withValues(alpha: 0.6)),
          const SizedBox(height: 16),
          Text(l.medVacioTitulo,
              style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(
            l.medVacioCuerpo,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium
                ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

/// Alta o edición de un medicamento. Guarda o elimina contra la base y
/// devuelve `true` si hubo cambios.
Future<bool?> mostrarEditorMedicamento(
  BuildContext context,
  AppDb db, {
  Medicamento? inicial,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _EditorMedicamento(db: db, inicial: inicial),
  );
}

class _EditorMedicamento extends StatefulWidget {
  const _EditorMedicamento({required this.db, this.inicial});

  final AppDb db;
  final Medicamento? inicial;

  @override
  State<_EditorMedicamento> createState() => _EditorMedicamentoState();
}

class _EditorMedicamentoState extends State<_EditorMedicamento> {
  late final TextEditingController _nombre;
  late final TextEditingController _dosis;
  late final TextEditingController _pauta;
  late String _tipo;

  @override
  void initState() {
    super.initState();
    _nombre = TextEditingController(text: widget.inicial?.nombre ?? '');
    _dosis = TextEditingController(text: widget.inicial?.dosis ?? '');
    _pauta = TextEditingController(text: widget.inicial?.pauta ?? '');
    _tipo = widget.inicial?.tipo ?? TipoMedicamento.tme;
  }

  @override
  void dispose() {
    _nombre.dispose();
    _dosis.dispose();
    _pauta.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    final nombre = _nombre.text.trim();
    if (nombre.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.medNombreVacio)),
      );
      return;
    }
    String? limpio(TextEditingController c) {
      final t = c.text.trim();
      return t.isEmpty ? null : t;
    }

    await widget.db.guardarMedicamento(Medicamento(
      id: widget.inicial?.id,
      nombre: nombre,
      tipo: _tipo,
      dosis: limpio(_dosis),
      pauta: limpio(_pauta),
    ));
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  Future<void> _eliminar() async {
    await widget.db.desactivarMedicamento(widget.inicial!.id!);
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final insets = MediaQuery.of(context).viewInsets.bottom;
    final editando = widget.inicial != null;
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, 16 + insets),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              editando ? l.medEditar : l.medNuevo,
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _nombre,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l.campoNombre,
              ),
            ),
            const SizedBox(height: 16),
            Text(l.medTipo, style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            SegmentedButton<String>(
              showSelectedIcon: false,
              segments: [
                for (final t in TipoMedicamento.orden)
                  ButtonSegment<String>(
                    value: t,
                    label: Text(tipoMedL10n(l, t)),
                  ),
              ],
              selected: {_tipo},
              onSelectionChanged: (s) => setState(() => _tipo = s.first),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _dosis,
              decoration: InputDecoration(
                labelText: l.medDosis,
                hintText: l.medDosisHint,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _pauta,
              decoration: InputDecoration(
                labelText: l.medPauta,
                hintText: l.medPautaHint,
              ),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _guardar,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(56),
              ),
              child: Text(l.guardar),
            ),
            if (editando)
              TextButton(
                onPressed: _eliminar,
                child: Text(l.eliminar),
              ),
          ],
        ),
      ),
    );
  }
}

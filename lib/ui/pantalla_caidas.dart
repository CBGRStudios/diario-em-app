import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../l10n/etiquetas.dart';
import '../data/caida.dart';
import '../data/checkin.dart';
import '../data/db.dart';

/// Registro de caídas y tropiezos. Cada caída es un evento con su fecha, si
/// hubo lesión y la circunstancia; se listan y se llevan al informe. Dato
/// clínico relevante en EM, fácil de olvidar entre visitas.
class PantallaCaidas extends StatefulWidget {
  const PantallaCaidas({super.key, required this.db});

  final AppDb db;

  @override
  State<PantallaCaidas> createState() => _PantallaCaidasState();
}

class _PantallaCaidasState extends State<PantallaCaidas> {
  List<Caida> _caidas = [];
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final caidas = await widget.db.caidas();
    if (!mounted) return;
    setState(() {
      _caidas = caidas;
      _cargando = false;
    });
  }

  Future<void> _editar([Caida? inicial]) async {
    final cambio = await mostrarEditorCaida(context, widget.db, inicial: inicial);
    if (cambio == true) await _cargar();
  }

  /// Caídas de los últimos 90 días.
  int get _ultimos90 {
    final limite = Checkin.hoyIso(
        DateTime.now().subtract(const Duration(days: 89)));
    return _caidas.where((c) => c.fecha.compareTo(limite) >= 0).length;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l.caidasTitulo)),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
              children: [
                _TarjetaResumen(total: _caidas.length, ultimos90: _ultimos90),
                if (_caidas.isEmpty) ...[
                  const SizedBox(height: 24),
                  Text(
                    l.caidasVacio,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant),
                  ),
                ] else ...[
                  const SizedBox(height: 20),
                  Text(l.navHistorial,
                      style: theme.textTheme.titleMedium
                          ?.copyWith(color: theme.colorScheme.primary)),
                  const SizedBox(height: 4),
                  for (final c in _caidas)
                    _FilaCaida(caida: c, onTap: () => _editar(c)),
                ],
              ],
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _editar(),
        icon: const Icon(Icons.personal_injury_outlined),
        label: Text(l.caidasFab),
      ),
    );
  }
}

class _TarjetaResumen extends StatelessWidget {
  const _TarjetaResumen({required this.total, required this.ultimos90});

  final int total;
  final int ultimos90;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final cs = theme.colorScheme;
    return Card(
      color: cs.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.caidasResumenTitulo,
                style: theme.textTheme.titleSmall
                    ?.copyWith(color: cs.onPrimaryContainer)),
            const SizedBox(height: 8),
            Text('$ultimos90',
                style: theme.textTheme.displaySmall?.copyWith(
                  color: cs.onPrimaryContainer,
                  fontWeight: FontWeight.w700,
                )),
            Text(
              l.caidasResumenPie(total),
              style: theme.textTheme.bodySmall?.copyWith(
                  color: cs.onPrimaryContainer.withValues(alpha: 0.85)),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilaCaida extends StatelessWidget {
  const _FilaCaida({required this.caida, required this.onTap});

  final Caida caida;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final cs = theme.colorScheme;
    final sub = StringBuffer(circunstanciaCaidaL10n(l, caida.circunstancia));
    if (caida.nota != null && caida.nota!.trim().isNotEmpty) {
      sub.write(' · ${caida.nota!.trim()}');
    }
    return Card(
      child: ListTile(
        leading: Icon(Icons.personal_injury_outlined, color: cs.primary),
        title: Text(fechaLargaL10n(context, DateTime.parse(caida.fecha))),
        subtitle: Text(sub.toString()),
        trailing: caida.lesion
            ? Chip(
                label: Text(l.caidasLesion),
                visualDensity: VisualDensity.compact,
                backgroundColor: cs.errorContainer,
                labelStyle: theme.textTheme.labelSmall
                    ?.copyWith(color: cs.onErrorContainer),
                side: BorderSide.none,
              )
            : const Icon(Icons.edit_outlined),
        onTap: onTap,
      ),
    );
  }
}

/// Alta o edición de una caída. Devuelve `true` si cambió algo.
Future<bool?> mostrarEditorCaida(
  BuildContext context,
  AppDb db, {
  Caida? inicial,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _EditorCaida(db: db, inicial: inicial),
  );
}

class _EditorCaida extends StatefulWidget {
  const _EditorCaida({required this.db, this.inicial});

  final AppDb db;
  final Caida? inicial;

  @override
  State<_EditorCaida> createState() => _EditorCaidaState();
}

class _EditorCaidaState extends State<_EditorCaida> {
  late DateTime _fecha;
  late bool _lesion;
  late String? _circunstancia;
  late final TextEditingController _nota;

  @override
  void initState() {
    super.initState();
    final ini = widget.inicial;
    _fecha = ini != null ? DateTime.parse(ini.fecha) : DateTime.now();
    _lesion = ini?.lesion ?? false;
    _circunstancia = ini?.circunstancia;
    _nota = TextEditingController(text: ini?.nota ?? '');
  }

  @override
  void dispose() {
    _nota.dispose();
    super.dispose();
  }

  Future<void> _elegirFecha() async {
    final hoy = DateTime.now();
    final elegida = await showDatePicker(
      context: context,
      initialDate: _fecha,
      firstDate: DateTime(hoy.year - 1),
      lastDate: hoy,
    );
    if (elegida == null) return;
    setState(() => _fecha = elegida);
  }

  Future<void> _guardar() async {
    final texto = _nota.text.trim();
    await widget.db.guardarCaida(Caida(
      id: widget.inicial?.id,
      fecha: Checkin.hoyIso(_fecha),
      lesion: _lesion,
      circunstancia: _circunstancia,
      nota: texto.isEmpty ? null : texto,
    ));
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  Future<void> _eliminar() async {
    await widget.db.eliminarCaida(widget.inicial!.id!);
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
            Text(editando ? l.caidasEditar : l.caidasNueva,
                style: theme.textTheme.headlineSmall),
            const SizedBox(height: 20),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.calendar_today_outlined),
              title: Text(l.campoFecha),
              trailing: Text(fechaLargaL10n(context, _fecha),
                  style: theme.textTheme.titleMedium),
              onTap: _elegirFecha,
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String?>(
              initialValue: _circunstancia,
              decoration: InputDecoration(labelText: l.caidasQuePaso),
              items: [
                DropdownMenuItem<String?>(
                    value: null, child: Text(l.caidasSinEspecificar)),
                for (final clave in circunstanciasCaida.keys)
                  DropdownMenuItem<String?>(
                      value: clave,
                      child: Text(circunstanciaCaidaL10n(l, clave))),
              ],
              onChanged: (v) => setState(() => _circunstancia = v),
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l.caidasHuboLesion),
              subtitle: Text(l.caidasHuboLesionSub),
              value: _lesion,
              onChanged: (v) => setState(() => _lesion = v),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _nota,
              textCapitalization: TextCapitalization.sentences,
              minLines: 1,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: l.notaOpcional,
                hintText: l.caidasNotaHint,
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

import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../data/db.dart';
import '../data/pregunta.dart';

/// Preguntas para la consulta: dudas que se van apuntando entre visitas y se
/// marcan como resueltas al responderlas. Así no llegas a la consulta sin
/// ellas. Todo se guarda en el dispositivo.
class PantallaPreguntas extends StatefulWidget {
  const PantallaPreguntas({super.key, required this.db});

  final AppDb db;

  @override
  State<PantallaPreguntas> createState() => _PantallaPreguntasState();
}

class _PantallaPreguntasState extends State<PantallaPreguntas> {
  List<Pregunta> _preguntas = [];
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final preguntas = await widget.db.preguntas();
    if (!mounted) return;
    setState(() {
      _preguntas = preguntas;
      _cargando = false;
    });
  }

  Future<void> _editar([Pregunta? inicial]) async {
    final cambio =
        await mostrarEditorPregunta(context, widget.db, inicial: inicial);
    if (cambio == true) await _cargar();
  }

  Future<void> _alternar(Pregunta p) async {
    await widget.db.marcarPreguntaResuelta(p.id!, !p.resuelta);
    await _cargar();
  }

  Future<void> _eliminar(Pregunta p) async {
    await widget.db.eliminarPregunta(p.id!);
    await _cargar();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final pendientes = _preguntas.where((p) => !p.resuelta).toList();
    final resueltas = _preguntas.where((p) => p.resuelta).toList();
    return Scaffold(
      appBar: AppBar(title: Text(l.pregTitulo)),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : _preguntas.isEmpty
              ? const _Vacio()
              : ListView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
                  children: [
                    if (pendientes.isNotEmpty) ...[
                      _Titulo(l.pregPendientes(pendientes.length)),
                      for (final p in pendientes)
                        _TarjetaPregunta(
                          pregunta: p,
                          onAlternar: () => _alternar(p),
                          onEditar: () => _editar(p),
                          onEliminar: () => _eliminar(p),
                        ),
                    ],
                    if (resueltas.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      _Titulo(l.pregResueltas),
                      for (final p in resueltas)
                        _TarjetaPregunta(
                          pregunta: p,
                          onAlternar: () => _alternar(p),
                          onEditar: () => _editar(p),
                          onEliminar: () => _eliminar(p),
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

class _TarjetaPregunta extends StatelessWidget {
  const _TarjetaPregunta({
    required this.pregunta,
    required this.onAlternar,
    required this.onEditar,
    required this.onEliminar,
  });

  final Pregunta pregunta;
  final VoidCallback onAlternar;
  final VoidCallback onEditar;
  final VoidCallback onEliminar;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final cs = theme.colorScheme;
    final resuelta = pregunta.resuelta;
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(4, 2, 4, 2),
        child: Row(
          children: [
            IconButton(
              icon: Icon(
                resuelta
                    ? Icons.check_circle
                    : Icons.radio_button_unchecked,
                color: resuelta ? cs.primary : cs.outline,
              ),
              tooltip: resuelta ? l.pregMarcarPendiente : l.pregMarcarResuelta,
              onPressed: onAlternar,
            ),
            Expanded(
              child: InkWell(
                onTap: onEditar,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    pregunta.texto,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: resuelta ? cs.onSurfaceVariant : cs.onSurface,
                      decoration:
                          resuelta ? TextDecoration.lineThrough : null,
                    ),
                  ),
                ),
              ),
            ),
            IconButton(
              icon: Icon(Icons.delete_outline, color: cs.outline),
              tooltip: l.eliminar,
              onPressed: onEliminar,
            ),
          ],
        ),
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
          Icon(Icons.help_outline,
              size: 64,
              color: theme.colorScheme.primary.withValues(alpha: 0.6)),
          const SizedBox(height: 16),
          Text(l.pregVacioTitulo, style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(
            l.pregVacioCuerpo,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium
                ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

/// Alta o edición de una pregunta. Devuelve `true` si cambió algo.
Future<bool?> mostrarEditorPregunta(
  BuildContext context,
  AppDb db, {
  Pregunta? inicial,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _EditorPregunta(db: db, inicial: inicial),
  );
}

class _EditorPregunta extends StatefulWidget {
  const _EditorPregunta({required this.db, this.inicial});

  final AppDb db;
  final Pregunta? inicial;

  @override
  State<_EditorPregunta> createState() => _EditorPreguntaState();
}

class _EditorPreguntaState extends State<_EditorPregunta> {
  late final TextEditingController _texto;

  @override
  void initState() {
    super.initState();
    _texto = TextEditingController(text: widget.inicial?.texto ?? '');
  }

  @override
  void dispose() {
    _texto.dispose();
    super.dispose();
  }

  static String _hoyIso() {
    final d = DateTime.now();
    String dos(int n) => n.toString().padLeft(2, '0');
    return '${d.year}-${dos(d.month)}-${dos(d.day)}';
  }

  Future<void> _guardar() async {
    final texto = _texto.text.trim();
    if (texto.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.pregVacia)),
      );
      return;
    }
    final ini = widget.inicial;
    await widget.db.guardarPregunta(
      ini == null
          ? Pregunta(texto: texto, creada: _hoyIso())
          : ini.copiarCon(texto: texto),
    );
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
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            editando ? l.pregEditar : l.pregNueva,
            style: theme.textTheme.headlineSmall,
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _texto,
            autofocus: true,
            textCapitalization: TextCapitalization.sentences,
            maxLines: 4,
            minLines: 1,
            decoration: InputDecoration(
              labelText: l.pregLabel,
              hintText: l.pregHint,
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
        ],
      ),
    );
  }
}

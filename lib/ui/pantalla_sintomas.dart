import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../l10n/etiquetas.dart';
import '../data/db.dart';
import '../data/sintomas_catalogo.dart';

/// Registro detallado de síntomas del día. Por categorías plegables,
/// cerradas por defecto: registrar es opcional y no abruma (SPEC §5).
/// Devuelve `true` al guardar.
class PantallaSintomas extends StatefulWidget {
  const PantallaSintomas({super.key, required this.db, required this.fecha});

  final AppDb db;
  final String fecha;

  @override
  State<PantallaSintomas> createState() => _PantallaSintomasState();
}

class _PantallaSintomasState extends State<PantallaSintomas> {
  final Map<String, int> _valores = {};
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final guardados = await widget.db.sintomasDe(widget.fecha);
    if (!mounted) return;
    setState(() {
      _valores
        ..clear()
        ..addAll(guardados);
      _cargando = false;
    });
  }

  Future<void> _guardar() async {
    await widget.db.guardarSintomas(widget.fecha, _valores);
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l.hoySintomasTitulo)),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                children: [
                  for (final cat in catalogoSintomas) ...[
                    _CategoriaTile(
                      categoria: cat,
                      valores: _valores,
                      onCambio: (clave, v) =>
                          setState(() => _valores[clave] = v),
                    ),
                    const SizedBox(height: 10),
                  ],
                ],
              ),
            ),
      bottomNavigationBar: _cargando
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: FilledButton(
                  onPressed: _guardar,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(56),
                  ),
                  child: Text(l.guardar),
                ),
              ),
            ),
    );
  }
}

/// Icono para una categoría de síntomas, por su título.
IconData _iconoCategoria(String titulo) {
  if (titulo.startsWith('Visión')) return Icons.visibility_outlined;
  if (titulo.startsWith('Cognición')) return Icons.psychology_outlined;
  if (titulo.startsWith('Energía')) return Icons.wb_sunny_outlined;
  return Icons.accessibility_new; // neurológico y motor
}

/// Una categoría como tarjeta plegable (cerrada por defecto), con icono y un
/// contador de cuántos síntomas tienen algo registrado hoy.
class _CategoriaTile extends StatelessWidget {
  const _CategoriaTile({
    required this.categoria,
    required this.valores,
    required this.onCambio,
  });

  final CategoriaSintomas categoria;
  final Map<String, int> valores;
  final void Function(String clave, int valor) onCambio;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final cs = theme.colorScheme;
    final conValor =
        categoria.sintomas.where((s) => (valores[s.clave] ?? 0) > 0).length;
    return Card(
      child: Theme(
        // Quita las líneas divisorias por defecto del ExpansionTile.
        data: theme.copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          shape: const Border(),
          collapsedShape: const Border(),
          leading: Icon(_iconoCategoria(categoria.titulo), color: cs.primary),
          title: Text(categoriaSintomasL10n(l, categoria.titulo),
              style: theme.textTheme.titleSmall),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (conValor > 0)
                Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: cs.primaryContainer,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '$conValor',
                    style: theme.textTheme.labelMedium
                        ?.copyWith(color: cs.onPrimaryContainer),
                  ),
                ),
              Icon(Icons.expand_more, color: cs.onSurfaceVariant),
            ],
          ),
          children: [
            for (final s in categoria.sintomas)
              _FilaSintoma(
                sintoma: s,
                valor: valores[s.clave] ?? 0,
                onCambio: (v) => onCambio(s.clave, v),
              ),
          ],
        ),
      ),
    );
  }
}

class _FilaSintoma extends StatelessWidget {
  const _FilaSintoma({
    required this.sintoma,
    required this.valor,
    required this.onCambio,
  });

  final SintomaDef sintoma;
  final int valor;
  final ValueChanged<int> onCambio;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(sintomaL10n(l, sintoma.clave), style: theme.textTheme.bodyLarge),
          const SizedBox(height: 8),
          SegmentedButton<int>(
            showSelectedIcon: false,
            segments: [
              for (var i = 0; i < intensidadLabels.length; i++)
                ButtonSegment<int>(value: i, label: Text(intensidadL10n(l, i))),
            ],
            selected: {valor},
            onSelectionChanged: (s) => onCambio(s.first),
          ),
        ],
      ),
    );
  }
}

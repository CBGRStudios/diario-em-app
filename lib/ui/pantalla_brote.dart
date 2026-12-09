import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../l10n/etiquetas.dart';
import '../data/brote.dart';
import '../data/db.dart';

/// Registro de un posible brote con triaje orientativo en vivo (SPEC §5).
/// Devuelve `true` al guardar.
class PantallaBrote extends StatefulWidget {
  const PantallaBrote({super.key, required this.db, required this.fecha});

  final AppDb db;
  final String fecha;

  @override
  State<PantallaBrote> createState() => _PantallaBroteState();
}

class _PantallaBroteState extends State<PantallaBrote> {
  bool _desencadenante = false;
  bool _mayor24h = false;
  bool _sintomaNuevo = false;
  final TextEditingController _nota = TextEditingController();

  @override
  void dispose() {
    _nota.dispose();
    super.dispose();
  }

  Future<void> _guardar(ResultadoBrote r) async {
    final texto = _nota.text.trim();
    await widget.db.guardarBrote(Brote(
      fecha: widget.fecha,
      desencadenante: _desencadenante,
      mayor24h: _mayor24h,
      sintomaNuevo: _sintomaNuevo,
      nota: texto.isEmpty ? null : texto,
      categoria: r.categoria,
    ));
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final r = evaluarBrote(
      desencadenante: _desencadenante,
      mayor24h: _mayor24h,
      sintomaNuevo: _sintomaNuevo,
    );
    return Scaffold(
      appBar: AppBar(title: Text(l.broteTitulo)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Column(
                children: [
                  SwitchListTile(
                    title: Text(l.broteDesencadenante),
                    subtitle: Text(l.broteDesencadenanteSub),
                    value: _desencadenante,
                    onChanged: (v) => setState(() => _desencadenante = v),
                  ),
                  SwitchListTile(
                    title: Text(l.broteMayor24h),
                    value: _mayor24h,
                    onChanged: (v) => setState(() => _mayor24h = v),
                  ),
                  SwitchListTile(
                    title: Text(l.broteSintomaNuevo),
                    value: _sintomaNuevo,
                    onChanged: (v) => setState(() => _sintomaNuevo = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            _TarjetaResultado(categoria: r.categoria),
            const SizedBox(height: 16),
            TextField(
              controller: _nota,
              minLines: 1,
              maxLines: 4,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l.broteNotaLabel,
                hintText: l.broteNotaHint,
              ),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => _guardar(r),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(56),
              ),
              child: Text(l.broteGuardar),
            ),
          ],
        ),
      ),
    );
  }
}

class _TarjetaResultado extends StatelessWidget {
  const _TarjetaResultado({required this.categoria});

  final String categoria;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;

    // Color según la categoría (sin alarmar de más).
    late final Color fondo;
    late final Color texto;
    switch (categoria) {
      case CategoriaBrote.brote:
        fondo = cs.errorContainer;
        texto = cs.onErrorContainer;
      case CategoriaBrote.pseudobrote:
        fondo = cs.tertiaryContainer;
        texto = cs.onTertiaryContainer;
      default:
        fondo = cs.secondaryContainer;
        texto = cs.onSecondaryContainer;
    }

    return Card(
      color: fondo,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              broteTituloL10n(l, categoria),
              style: theme.textTheme.titleMedium?.copyWith(color: texto),
            ),
            const SizedBox(height: 8),
            Text(
              broteConsejoL10n(l, categoria),
              style: theme.textTheme.bodyMedium?.copyWith(color: texto),
            ),
            const SizedBox(height: 12),
            Text(
              l.broteAviso,
              style: theme.textTheme.bodySmall?.copyWith(color: texto),
            ),
          ],
        ),
      ),
    );
  }
}

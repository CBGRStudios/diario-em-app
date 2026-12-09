import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/app_localizations.dart';
import '../data/asociaciones.dart';

/// Directorio de asociaciones de EM en España (SPEC: apoyo). Lista estática con
/// buscador; cada una se puede llamar o abrir su web. Nada sale del móvil hasta
/// que la persona pulsa llamar o visitar.
class PantallaAsociaciones extends StatefulWidget {
  const PantallaAsociaciones({super.key});

  @override
  State<PantallaAsociaciones> createState() => _PantallaAsociacionesState();
}

class _PantallaAsociacionesState extends State<PantallaAsociaciones> {
  String _busqueda = '';

  List<Asociacion> get _filtradas {
    final q = _busqueda.trim().toLowerCase();
    if (q.isEmpty) return asociacionesEs;
    return asociacionesEs
        .where((a) =>
            a.nombre.toLowerCase().contains(q) ||
            a.lugar.toLowerCase().contains(q))
        .toList();
  }

  void _avisar(String texto) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(texto)));
  }

  Future<void> _llamar(String telefono) async {
    final uri = Uri(scheme: 'tel', path: telefono.replaceAll(' ', ''));
    final err = AppLocalizations.of(context)!.errAbrirMarcador;
    try {
      final ok = await launchUrl(uri);
      if (!ok && mounted) _avisar(err);
    } catch (_) {
      if (mounted) _avisar(err);
    }
  }

  Future<void> _abrir(String url) async {
    final err = AppLocalizations.of(context)!.errAbrirEnlace;
    try {
      final ok = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
      if (!ok && mounted) _avisar(err);
    } catch (_) {
      if (mounted) _avisar(err);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final lista = _filtradas;
    return Scaffold(
      appBar: AppBar(title: Text(l.asocTitulo)),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: TextField(
                onChanged: (v) => setState(() => _busqueda = v),
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search),
                  hintText: l.asocBuscar,
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            Expanded(
              child: lista.isEmpty
                  ? _Vacio(busqueda: _busqueda)
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                      itemCount: lista.length + 1,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (_, i) {
                        if (i == 0) return const _Intro();
                        return _Tarjeta(
                          a: lista[i - 1],
                          onLlamar: _llamar,
                          onWeb: _abrir,
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Intro extends StatelessWidget {
  const _Intro();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        l.asocIntro,
        style: theme.textTheme.bodySmall
            ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
      ),
    );
  }
}

class _Tarjeta extends StatelessWidget {
  const _Tarjeta({
    required this.a,
    required this.onLlamar,
    required this.onWeb,
  });

  final Asociacion a;
  final void Function(String) onLlamar;
  final void Function(String) onWeb;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(a.nombre, style: theme.textTheme.titleSmall),
            const SizedBox(height: 2),
            Row(
              children: [
                Icon(Icons.place_outlined,
                    size: 16, color: theme.colorScheme.onSurfaceVariant),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    a.lugar,
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                if (a.telUri != null)
                  TextButton.icon(
                    onPressed: () => onLlamar(a.telUri!),
                    icon: const Icon(Icons.call, size: 18),
                    label: Text(l.accionLlamar),
                  ),
                if (a.web != null)
                  TextButton.icon(
                    onPressed: () => onWeb(a.web!),
                    icon: const Icon(Icons.open_in_new, size: 18),
                    label: Text(l.asocWeb),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Vacio extends StatelessWidget {
  const _Vacio({required this.busqueda});

  final String busqueda;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search_off,
                size: 56, color: theme.colorScheme.primary.withValues(alpha: 0.6)),
            const SizedBox(height: 12),
            Text(
              l.asocVacio(busqueda),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}

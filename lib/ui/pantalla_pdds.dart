import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../l10n/etiquetas.dart';
import '../data/checkin.dart';
import '../data/db.dart';
import '../data/pdds.dart';
import 'mini_grafica.dart';

/// Discapacidad (PDDS): autoevaluación de la discapacidad en EM en 9 niveles
/// (0 normal … 8 encamado), con su evolución. Orientativa para la consulta,
/// no sustituye la valoración del neurólogo.
class PantallaPdds extends StatefulWidget {
  const PantallaPdds({super.key, required this.db});

  final AppDb db;

  @override
  State<PantallaPdds> createState() => _PantallaPddsState();
}

class _PantallaPddsState extends State<PantallaPdds> {
  List<Pdds> _lista = [];
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final lista = await widget.db.listaPdds();
    if (!mounted) return;
    setState(() {
      _lista = lista;
      _cargando = false;
    });
  }

  Future<void> _registrar([Pdds? inicial]) async {
    final cambio = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => _Selector(db: widget.db, inicial: inicial),
      ),
    );
    if (cambio == true) await _cargar();
  }

  List<int> get _serie {
    final conValor = _lista.take(14).toList().reversed; // cronológico
    return conValor.map((p) => p.nivel).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final ultimo = _lista.isNotEmpty ? _lista.first : null;
    return Scaffold(
      appBar: AppBar(title: Text(l.pddsTitulo)),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
              children: [
                _TarjetaUltimo(ultimo: ultimo),
                if (_serie.length >= 2) ...[
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.show_chart,
                                  size: 20, color: theme.colorScheme.primary),
                              const SizedBox(width: 6),
                              Text(l.pddsEvolucion,
                                  style: theme.textTheme.titleSmall),
                            ],
                          ),
                          const SizedBox(height: 8),
                          MiniGrafica(
                            valores: _serie,
                            maximo: pddsMax,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            l.pddsEvolucionPie,
                            style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                if (_lista.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  Text(l.navHistorial,
                      style: theme.textTheme.titleMedium
                          ?.copyWith(color: theme.colorScheme.primary)),
                  const SizedBox(height: 4),
                  for (final p in _lista)
                    Card(
                      child: ListTile(
                        title:
                            Text(fechaLargaL10n(context, DateTime.parse(p.fecha))),
                        subtitle:
                            Text('${p.nivel} · ${pddsEtiquetaL10n(l, p.nivel)}'),
                        trailing: Text('${p.nivel}/8',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: theme.colorScheme.primary,
                              fontWeight: FontWeight.w700,
                            )),
                        onTap: () => _registrar(p),
                      ),
                    ),
                ],
              ],
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _registrar(),
        icon: const Icon(Icons.accessible_outlined),
        label: Text(l.pddsFabLabel),
      ),
    );
  }
}

class _TarjetaUltimo extends StatelessWidget {
  const _TarjetaUltimo({required this.ultimo});

  final Pdds? ultimo;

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
            Text(l.pddsTarjetaTitulo,
                style: theme.textTheme.titleSmall
                    ?.copyWith(color: cs.onPrimaryContainer)),
            const SizedBox(height: 8),
            if (ultimo == null)
              Text(
                l.pddsVacio,
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: cs.onPrimaryContainer),
              )
            else ...[
              Text('${ultimo!.nivel}/8',
                  style: theme.textTheme.displaySmall?.copyWith(
                    color: cs.onPrimaryContainer,
                    fontWeight: FontWeight.w700,
                  )),
              Text(pddsEtiquetaL10n(l, ultimo!.nivel),
                  style: theme.textTheme.titleMedium
                      ?.copyWith(color: cs.onPrimaryContainer)),
              const SizedBox(height: 4),
              Text(
                l.pddsUltimoPie(
                    fechaLargaL10n(context, DateTime.parse(ultimo!.fecha))),
                style: theme.textTheme.bodySmall?.copyWith(
                    color: cs.onPrimaryContainer.withValues(alpha: 0.85)),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Selector de nivel PDDS a pantalla completa.
class _Selector extends StatefulWidget {
  const _Selector({required this.db, this.inicial});

  final AppDb db;
  final Pdds? inicial;

  @override
  State<_Selector> createState() => _SelectorState();
}

class _SelectorState extends State<_Selector> {
  late int _nivel;
  late final TextEditingController _nota;

  @override
  void initState() {
    super.initState();
    _nivel = widget.inicial?.nivel ?? 0;
    _nota = TextEditingController(text: widget.inicial?.nota ?? '');
  }

  @override
  void dispose() {
    _nota.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    await widget.db.guardarPdds(
      Pdds(
        fecha: widget.inicial?.fecha ?? Checkin.hoyIso(),
        nivel: _nivel,
        nota: _nota.text,
      ),
    );
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  Future<void> _eliminar() async {
    await widget.db.eliminarPdds(widget.inicial!.fecha);
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final editando = widget.inicial != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.pddsSelectorTitulo),
        actions: [
          if (editando)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: l.eliminar,
              onPressed: _eliminar,
            ),
          IconButton(
            icon: const Icon(Icons.check),
            tooltip: l.guardar,
            onPressed: _guardar,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          Text(l.pddsPregunta, style: theme.textTheme.titleMedium),
          const SizedBox(height: 12),
          for (var n = 0; n <= pddsMax; n++)
            Card(
              color: n == _nivel ? theme.colorScheme.primaryContainer : null,
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => setState(() => _nivel = n),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 10, 14, 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 12, top: 2),
                        child: Icon(
                          n == _nivel
                              ? Icons.radio_button_checked
                              : Icons.radio_button_unchecked,
                          color: n == _nivel
                              ? theme.colorScheme.primary
                              : theme.colorScheme.outline,
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('$n · ${pddsEtiquetaL10n(l, n)}',
                                style: theme.textTheme.titleSmall),
                            const SizedBox(height: 2),
                            Text(pddsDescripcionL10n(l, n),
                                style: theme.textTheme.bodySmall?.copyWith(
                                    color:
                                        theme.colorScheme.onSurfaceVariant)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          const SizedBox(height: 12),
          TextField(
            controller: _nota,
            minLines: 1,
            maxLines: 3,
            decoration: InputDecoration(
              labelText: l.notaOpcional,
              border: const OutlineInputBorder(),
            ),
          ),
        ],
      ),
    );
  }
}

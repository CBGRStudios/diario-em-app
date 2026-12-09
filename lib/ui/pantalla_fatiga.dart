import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../l10n/etiquetas.dart';
import '../data/checkin.dart';
import '../data/db.dart';
import '../data/mfis5.dart';
import 'mini_grafica.dart';

/// Fatiga (MFIS-5): cuestionario breve y validado del impacto de la fatiga en
/// las últimas 4 semanas, con su evolución. Orientativo para la consulta, no
/// diagnóstico.
class PantallaFatiga extends StatefulWidget {
  const PantallaFatiga({super.key, required this.db});

  final AppDb db;

  @override
  State<PantallaFatiga> createState() => _PantallaFatigaState();
}

class _PantallaFatigaState extends State<PantallaFatiga> {
  List<Mfis5> _lista = [];
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final lista = await widget.db.listaMfis();
    if (!mounted) return;
    setState(() {
      _lista = lista;
      _cargando = false;
    });
  }

  Future<void> _hacer([Mfis5? inicial]) async {
    final cambio = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => _Cuestionario(db: widget.db, inicial: inicial),
      ),
    );
    if (cambio == true) await _cargar();
  }

  List<int> get _serie {
    final conValor = _lista.take(14).toList().reversed; // cronológico
    return conValor.map((m) => m.total).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final ultimo = _lista.isNotEmpty ? _lista.first : null;
    return Scaffold(
      appBar: AppBar(title: Text(l.fatigaMfisTitulo)),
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
                              Text(l.mfisEvolucion,
                                  style: theme.textTheme.titleSmall),
                            ],
                          ),
                          const SizedBox(height: 8),
                          MiniGrafica(
                            valores: _serie,
                            maximo: mfis5Max,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            l.mfisEvolucionPie,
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
                  for (final m in _lista)
                    Card(
                      child: ListTile(
                        title:
                            Text(fechaLargaL10n(context, DateTime.parse(m.fecha))),
                        trailing: Text('${m.total}/20',
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: theme.colorScheme.primary,
                              fontWeight: FontWeight.w700,
                            )),
                        onTap: () => _hacer(m),
                      ),
                    ),
                ],
              ],
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _hacer(),
        icon: const Icon(Icons.assignment_outlined),
        label: Text(l.mfisFabLabel),
      ),
    );
  }
}

class _TarjetaUltimo extends StatelessWidget {
  const _TarjetaUltimo({required this.ultimo});

  final Mfis5? ultimo;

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
            Text(l.mfisTarjetaTitulo,
                style: theme.textTheme.titleSmall
                    ?.copyWith(color: cs.onPrimaryContainer)),
            const SizedBox(height: 8),
            if (ultimo == null)
              Text(
                l.mfisVacio,
                style: theme.textTheme.bodyMedium
                    ?.copyWith(color: cs.onPrimaryContainer),
              )
            else ...[
              Text('${ultimo!.total}/20',
                  style: theme.textTheme.displaySmall?.copyWith(
                    color: cs.onPrimaryContainer,
                    fontWeight: FontWeight.w700,
                  )),
              Text(
                l.mfisUltimoPie(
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

/// Cuestionario MFIS-5 a pantalla completa.
class _Cuestionario extends StatefulWidget {
  const _Cuestionario({required this.db, this.inicial});

  final AppDb db;
  final Mfis5? inicial;

  @override
  State<_Cuestionario> createState() => _CuestionarioState();
}

class _CuestionarioState extends State<_Cuestionario> {
  late List<int> _valores;

  @override
  void initState() {
    super.initState();
    _valores = widget.inicial != null
        ? List<int>.from(widget.inicial!.valores)
        : List<int>.filled(mfis5Items.length, 0);
  }

  int get _total => _valores.fold(0, (a, b) => a + b);

  Future<void> _guardar() async {
    await widget.db.guardarMfis(
      Mfis5(
        fecha: widget.inicial?.fecha ?? Checkin.hoyIso(),
        valores: _valores,
      ),
    );
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  Future<void> _eliminar() async {
    await widget.db.eliminarMfis(widget.inicial!.fecha);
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
        title: const Text('MFIS-5'),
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
          Text(l.mfisEnunciado, style: theme.textTheme.titleMedium),
          const SizedBox(height: 4),
          Text(l.mfisEscala,
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          const SizedBox(height: 16),
          for (var i = 0; i < mfis5Items.length; i++) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${i + 1}. ${mfisItemL10n(l, i)}',
                        style: theme.textTheme.bodyLarge),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: SegmentedButton<int>(
                        showSelectedIcon: false,
                        segments: [
                          for (var v = 0; v < mfis5Respuestas.length; v++)
                            ButtonSegment<int>(
                                value: v, label: Text('$v')),
                        ],
                        selected: {_valores[i]},
                        onSelectionChanged: (s) =>
                            setState(() => _valores[i] = s.first),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(mfisRespuestaL10n(l, _valores[i]),
                        style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 8),
          Center(
            child: Text(l.mfisTotal(_total),
                style: theme.textTheme.titleLarge?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w700,
                )),
          ),
        ],
      ),
    );
  }
}

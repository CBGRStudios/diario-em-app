import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../l10n/etiquetas.dart';
import '../data/checkin.dart';
import '../data/db.dart';
import '../data/entrada_diario.dart';

/// Diario libre: una nota de texto por día, aparte del check-in, con su
/// historial. Para contar cómo fue el día o lo que no cabe en los campos del
/// check-in. Todo se guarda en el dispositivo.
class PantallaDiario extends StatefulWidget {
  const PantallaDiario({super.key, required this.db});

  final AppDb db;

  @override
  State<PantallaDiario> createState() => _PantallaDiarioState();
}

class _PantallaDiarioState extends State<PantallaDiario> {
  List<EntradaDiario> _entradas = [];
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final entradas = await widget.db.entradasDiario();
    if (!mounted) return;
    setState(() {
      _entradas = entradas;
      _cargando = false;
    });
  }

  Future<void> _abrir({EntradaDiario? entrada, String? fecha}) async {
    final f = entrada?.fecha ?? fecha ?? Checkin.hoyIso();
    final cambio = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => _EditorDiario(db: widget.db, fecha: f),
      ),
    );
    if (cambio == true) await _cargar();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final hoy = Checkin.hoyIso();
    final tieneHoy = _entradas.any((e) => e.fecha == hoy);
    return Scaffold(
      appBar: AppBar(title: Text(l.diarioTitulo)),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : _entradas.isEmpty
              ? _Vacio(onEscribir: () => _abrir())
              : ListView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
                  children: [
                    for (final e in _entradas)
                      _TarjetaEntrada(
                        entrada: e,
                        esHoy: e.fecha == hoy,
                        onTap: () => _abrir(entrada: e),
                      ),
                  ],
                ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _abrir(),
        icon: Icon(tieneHoy ? Icons.edit_outlined : Icons.add),
        label: Text(tieneHoy ? l.diarioEditarHoy : l.diarioEscribirHoy),
      ),
    );
  }
}

class _TarjetaEntrada extends StatelessWidget {
  const _TarjetaEntrada({
    required this.entrada,
    required this.esHoy,
    required this.onTap,
  });

  final EntradaDiario entrada;
  final bool esHoy;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final cs = theme.colorScheme;
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    fechaLargaL10n(context, DateTime.parse(entrada.fecha)),
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: esHoy ? cs.primary : cs.onSurfaceVariant,
                    ),
                  ),
                  if (esHoy) ...[
                    const SizedBox(width: 6),
                    _Etiqueta(l.navHoy),
                  ],
                ],
              ),
              const SizedBox(height: 6),
              Text(
                entrada.texto,
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Etiqueta extends StatelessWidget {
  const _Etiqueta(this.texto);
  final String texto;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: cs.primaryContainer,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        texto,
        style: TextStyle(
          color: cs.onPrimaryContainer,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _Vacio extends StatelessWidget {
  const _Vacio({required this.onEscribir});
  final VoidCallback onEscribir;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.menu_book_outlined,
              size: 64,
              color: theme.colorScheme.primary.withValues(alpha: 0.6)),
          const SizedBox(height: 16),
          Text(l.diarioVacioTitulo, style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(
            l.diarioVacioCuerpo,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium
                ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: onEscribir,
            icon: const Icon(Icons.add),
            label: Text(l.diarioEscribirHoy),
          ),
        ],
      ),
    );
  }
}

/// Editor a pantalla completa de la entrada de un día.
class _EditorDiario extends StatefulWidget {
  const _EditorDiario({required this.db, required this.fecha});

  final AppDb db;
  final String fecha;

  @override
  State<_EditorDiario> createState() => _EditorDiarioState();
}

class _EditorDiarioState extends State<_EditorDiario> {
  final TextEditingController _texto = TextEditingController();
  bool _cargando = true;
  bool _existia = false;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final entrada = await widget.db.entradaDiarioDe(widget.fecha);
    if (!mounted) return;
    setState(() {
      _texto.text = entrada?.texto ?? '';
      _existia = entrada != null;
      _cargando = false;
    });
  }

  @override
  void dispose() {
    _texto.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    await widget.db.guardarEntradaDiario(widget.fecha, _texto.text);
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  Future<void> _eliminar() async {
    await widget.db.eliminarEntradaDiario(widget.fecha);
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(fechaLargaL10n(context, DateTime.parse(widget.fecha))),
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
          : Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                controller: _texto,
                autofocus: !_existia,
                expands: true,
                maxLines: null,
                minLines: null,
                textAlignVertical: TextAlignVertical.top,
                textCapitalization: TextCapitalization.sentences,
                keyboardType: TextInputType.multiline,
                style: theme.textTheme.bodyLarge,
                decoration: InputDecoration(
                  hintText: l.diarioHint,
                ),
              ),
            ),
    );
  }
}

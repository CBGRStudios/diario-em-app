import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../l10n/etiquetas.dart';
import '../data/checkin.dart';
import '../data/db.dart';
import '../data/inyeccion.dart';

/// Rotación del sitio de inyección (TME inyectable): la app sugiere la zona que
/// llevas más tiempo sin usar, registras con un toque y ves el historial. Todo
/// en el dispositivo.
class PantallaInyeccion extends StatefulWidget {
  const PantallaInyeccion({super.key, required this.db});

  final AppDb db;

  @override
  State<PantallaInyeccion> createState() => _PantallaInyeccionState();
}

class _PantallaInyeccionState extends State<PantallaInyeccion> {
  List<Inyeccion> _inyecciones = [];
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final inyecciones = await widget.db.inyecciones();
    if (!mounted) return;
    setState(() {
      _inyecciones = inyecciones;
      _cargando = false;
    });
  }

  Future<void> _registrarHoy(String sitio) async {
    final l = AppLocalizations.of(context)!;
    await widget.db.guardarInyeccion(
      Inyeccion(fecha: Checkin.hoyIso(), sitio: sitio),
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l.inyRegistrada(sitioInyeccionL10n(l, sitio)))),
    );
    await _cargar();
  }

  Future<void> _editar([Inyeccion? inicial]) async {
    final cambio = await mostrarEditorInyeccion(
      context,
      widget.db,
      inicial: inicial,
      sitioSugerido: siguienteSitio(_inyecciones),
    );
    if (cambio == true) await _cargar();
  }

  /// Último uso de cada zona (ISO) o null.
  Map<String, String?> _ultimoUso() {
    final mapa = <String, String?>{for (final s in sitiosInyeccion) s: null};
    for (final i in _inyecciones) {
      // _inyecciones viene de más reciente a más antigua: el primero que
      // veamos por zona es el más reciente.
      if (mapa.containsKey(i.sitio) && mapa[i.sitio] == null) {
        mapa[i.sitio] = i.fecha;
      }
    }
    return mapa;
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final sugerido = siguienteSitio(_inyecciones);
    final ultimoUso = _ultimoUso();
    return Scaffold(
      appBar: AppBar(title: Text(l.inyTitulo)),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
              children: [
                _TarjetaSugerencia(
                  sitio: sugerido,
                  onRegistrar: () => _registrarHoy(sugerido),
                ),
                const SizedBox(height: 20),
                Text(l.inyZonas,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Theme.of(context).colorScheme.primary,
                        )),
                const SizedBox(height: 4),
                Card(
                  child: Column(
                    children: [
                      for (final s in sitiosInyeccion)
                        _FilaZona(
                          sitio: s,
                          ultimoUso: ultimoUso[s],
                          sugerido: s == sugerido,
                          onTap: () => _registrarHoy(s),
                        ),
                    ],
                  ),
                ),
                if (_inyecciones.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  Text(l.navHistorial,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                          )),
                  const SizedBox(height: 4),
                  for (final i in _inyecciones.take(20))
                    _FilaHistorial(inyeccion: i, onTap: () => _editar(i)),
                ],
              ],
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _editar(),
        icon: const Icon(Icons.edit_calendar_outlined),
        label: Text(l.aMano),
      ),
    );
  }
}

class _TarjetaSugerencia extends StatelessWidget {
  const _TarjetaSugerencia({required this.sitio, required this.onRegistrar});

  final String sitio;
  final VoidCallback onRegistrar;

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
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l.inySugerida,
                style: theme.textTheme.titleSmall
                    ?.copyWith(color: cs.onPrimaryContainer)),
            const SizedBox(height: 6),
            Row(
              children: [
                Icon(Icons.vaccines_outlined, color: cs.onPrimaryContainer),
                const SizedBox(width: 10),
                Text(sitioInyeccionL10n(l, sitio),
                    style: theme.textTheme.headlineSmall
                        ?.copyWith(color: cs.onPrimaryContainer)),
              ],
            ),
            const SizedBox(height: 4),
            Text(l.inySugeridaPie,
                style: theme.textTheme.bodySmall?.copyWith(
                    color: cs.onPrimaryContainer.withValues(alpha: 0.8))),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onRegistrar,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(56),
              ),
              icon: const Icon(Icons.check),
              label: Text(l.inyRegistrarHoy),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilaZona extends StatelessWidget {
  const _FilaZona({
    required this.sitio,
    required this.ultimoUso,
    required this.sugerido,
    required this.onTap,
  });

  final String sitio;
  final String? ultimoUso;
  final bool sugerido;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final cs = theme.colorScheme;
    return ListTile(
      leading: Icon(
        sugerido ? Icons.my_location : Icons.place_outlined,
        color: sugerido ? cs.primary : cs.outline,
      ),
      title: Text(sitioInyeccionL10n(l, sitio)),
      subtitle: Text(l.inyUltimaVez(desdeTextoL10n(l, ultimoUso))),
      trailing: TextButton(
        onPressed: onTap,
        child: Text(l.inyRegistrar),
      ),
      onTap: onTap,
    );
  }
}

class _FilaHistorial extends StatelessWidget {
  const _FilaHistorial({required this.inyeccion, required this.onTap});

  final Inyeccion inyeccion;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final cs = theme.colorScheme;
    return Card(
      child: ListTile(
        leading: Icon(Icons.vaccines_outlined, color: cs.primary),
        title: Text(sitioInyeccionL10n(l, inyeccion.sitio)),
        subtitle: Text(
          fechaLargaL10n(context, DateTime.parse(inyeccion.fecha)) +
              (inyeccion.nota != null && inyeccion.nota!.trim().isNotEmpty
                  ? ' · ${inyeccion.nota}'
                  : ''),
        ),
        trailing: const Icon(Icons.edit_outlined),
        onTap: onTap,
      ),
    );
  }
}

/// Alta o edición de una inyección. Devuelve `true` si cambió algo.
Future<bool?> mostrarEditorInyeccion(
  BuildContext context,
  AppDb db, {
  Inyeccion? inicial,
  required String sitioSugerido,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _EditorInyeccion(
      db: db,
      inicial: inicial,
      sitioSugerido: sitioSugerido,
    ),
  );
}

class _EditorInyeccion extends StatefulWidget {
  const _EditorInyeccion({
    required this.db,
    this.inicial,
    required this.sitioSugerido,
  });

  final AppDb db;
  final Inyeccion? inicial;
  final String sitioSugerido;

  @override
  State<_EditorInyeccion> createState() => _EditorInyeccionState();
}

class _EditorInyeccionState extends State<_EditorInyeccion> {
  late DateTime _fecha;
  late String _sitio;
  late final TextEditingController _nota;

  @override
  void initState() {
    super.initState();
    final ini = widget.inicial;
    _fecha = ini != null ? DateTime.parse(ini.fecha) : DateTime.now();
    _sitio = ini?.sitio ??
        (widget.sitioSugerido.isNotEmpty
            ? widget.sitioSugerido
            : sitiosInyeccion.first);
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
    await widget.db.guardarInyeccion(Inyeccion(
      id: widget.inicial?.id,
      fecha: Checkin.hoyIso(_fecha),
      sitio: _sitio,
      nota: texto.isEmpty ? null : texto,
    ));
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  Future<void> _eliminar() async {
    await widget.db.eliminarInyeccion(widget.inicial!.id!);
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final insets = MediaQuery.of(context).viewInsets.bottom;
    final editando = widget.inicial != null;
    // Si la zona guardada no está en la lista (texto antiguo), la añadimos.
    final opciones = [
      ...sitiosInyeccion,
      if (!sitiosInyeccion.contains(_sitio)) _sitio,
    ];
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, 16 + insets),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(editando ? l.inyEditar : l.inyNueva,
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
            DropdownButtonFormField<String>(
              initialValue: _sitio,
              decoration: InputDecoration(labelText: l.inyZona),
              items: [
                for (final s in opciones)
                  DropdownMenuItem(
                      value: s, child: Text(sitioInyeccionL10n(l, s))),
              ],
              onChanged: (v) => setState(() => _sitio = v ?? _sitio),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nota,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l.notaOpcional,
                hintText: l.inyNotaHint,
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

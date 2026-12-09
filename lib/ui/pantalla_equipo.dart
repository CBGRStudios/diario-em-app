import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/app_localizations.dart';
import '../data/contacto.dart';
import '../data/db.dart';

/// Equipo de atención (SPEC §5): los contactos de EM a mano, con un botón para
/// llamar. Todo se guarda en el dispositivo.
class PantallaEquipo extends StatefulWidget {
  const PantallaEquipo({super.key, required this.db});

  final AppDb db;

  @override
  State<PantallaEquipo> createState() => _PantallaEquipoState();
}

class _PantallaEquipoState extends State<PantallaEquipo> {
  List<Contacto> _contactos = [];
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final contactos = await widget.db.contactos();
    if (!mounted) return;
    setState(() {
      _contactos = contactos;
      _cargando = false;
    });
  }

  Future<void> _editar([Contacto? inicial]) async {
    final cambio = await mostrarEditorContacto(context, widget.db, inicial: inicial);
    if (cambio == true) await _cargar();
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

  void _avisar(String texto) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(texto)));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l.equipoTitulo)),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : _contactos.isEmpty
              ? const _Vacio()
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    for (final c in _contactos)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
                          child: Row(
                            children: [
                              _Avatar(nombre: c.nombre),
                              const SizedBox(width: 12),
                              Expanded(child: _Datos(contacto: c)),
                              if (c.telefono != null && c.telefono!.trim().isNotEmpty)
                                IconButton.filledTonal(
                                  icon: const Icon(Icons.call),
                                  tooltip: l.accionLlamar,
                                  onPressed: () => _llamar(c.telefono!),
                                ),
                              IconButton(
                                icon: const Icon(Icons.edit_outlined),
                                tooltip: l.editar,
                                onPressed: () => _editar(c),
                              ),
                            ],
                          ),
                        ),
                      ),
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

class _Avatar extends StatelessWidget {
  const _Avatar({required this.nombre});

  final String nombre;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final inicial = nombre.trim().isEmpty ? '?' : nombre.trim()[0].toUpperCase();
    return CircleAvatar(
      radius: 22,
      backgroundColor: cs.primaryContainer,
      child: Text(
        inicial,
        style: TextStyle(
          color: cs.onPrimaryContainer,
          fontWeight: FontWeight.w700,
          fontSize: 18,
        ),
      ),
    );
  }
}

class _Datos extends StatelessWidget {
  const _Datos({required this.contacto});

  final Contacto contacto;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final c = contacto;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(c.nombre, style: theme.textTheme.titleMedium),
        if (c.rol != null && c.rol!.trim().isNotEmpty)
          Text(c.rol!, style: theme.textTheme.bodyMedium),
        if (c.telefono != null && c.telefono!.trim().isNotEmpty)
          Text(c.telefono!, style: theme.textTheme.bodyMedium),
        if (c.nota != null && c.nota!.trim().isNotEmpty)
          Text(c.nota!,
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: theme.colorScheme.outline)),
      ],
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
          Icon(Icons.groups_outlined,
              size: 64, color: theme.colorScheme.primary.withValues(alpha: 0.6)),
          const SizedBox(height: 16),
          Text(l.equipoVacioTitulo, style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Text(
            l.equipoVacioCuerpo,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium
                ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

/// Alta o edición de un contacto. Guarda o elimina y devuelve `true` si cambió.
Future<bool?> mostrarEditorContacto(
  BuildContext context,
  AppDb db, {
  Contacto? inicial,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _EditorContacto(db: db, inicial: inicial),
  );
}

class _EditorContacto extends StatefulWidget {
  const _EditorContacto({required this.db, this.inicial});

  final AppDb db;
  final Contacto? inicial;

  @override
  State<_EditorContacto> createState() => _EditorContactoState();
}

class _EditorContactoState extends State<_EditorContacto> {
  late final TextEditingController _nombre;
  late final TextEditingController _rol;
  late final TextEditingController _telefono;
  late final TextEditingController _nota;

  @override
  void initState() {
    super.initState();
    _nombre = TextEditingController(text: widget.inicial?.nombre ?? '');
    _rol = TextEditingController(text: widget.inicial?.rol ?? '');
    _telefono = TextEditingController(text: widget.inicial?.telefono ?? '');
    _nota = TextEditingController(text: widget.inicial?.nota ?? '');
  }

  @override
  void dispose() {
    _nombre.dispose();
    _rol.dispose();
    _telefono.dispose();
    _nota.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    final nombre = _nombre.text.trim();
    if (nombre.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.equipoNombreVacio)),
      );
      return;
    }
    String? limpio(TextEditingController c) {
      final t = c.text.trim();
      return t.isEmpty ? null : t;
    }

    await widget.db.guardarContacto(Contacto(
      id: widget.inicial?.id,
      nombre: nombre,
      rol: limpio(_rol),
      telefono: limpio(_telefono),
      nota: limpio(_nota),
    ));
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  Future<void> _eliminar() async {
    await widget.db.eliminarContacto(widget.inicial!.id!);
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
              editando ? l.equipoEditar : l.equipoNuevo,
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _nombre,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: l.equipoNombre,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _rol,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l.equipoRol,
                hintText: l.equipoRolHint,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _telefono,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: l.equipoTelefono,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nota,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l.notaOpcional,
                hintText: l.equipoNotaHint,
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

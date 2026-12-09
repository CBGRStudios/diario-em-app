import 'package:material_ui/material_ui.dart';
import 'package:printing/printing.dart';

import '../l10n/app_localizations.dart';
import '../l10n/etiquetas.dart';
import '../data/contacto.dart';
import '../data/db.dart';
import '../data/medicamento.dart';
import '../data/urgencias.dart';
import '../pdf/fuentes_pdf.dart';
import '../pdf/tarjeta_urgencias_pdf.dart';

/// Tarjeta de urgencias: lo imprescindible que enseñar al personal sanitario
/// en una urgencia. La persona rellena diagnóstico, alergias, grupo, avisos y
/// un contacto; el tratamiento se toma en vivo de la medicación activa. Se ve
/// en el móvil y se comparte como PDF. Nunca se bloquea: es información de
/// seguridad.
class PantallaUrgencias extends StatefulWidget {
  const PantallaUrgencias({super.key, required this.db});

  final AppDb db;

  @override
  State<PantallaUrgencias> createState() => _PantallaUrgenciasState();
}

class _PantallaUrgenciasState extends State<PantallaUrgencias> {
  DatosUrgencias _datos = const DatosUrgencias();
  List<Medicamento> _medicamentos = [];
  bool _cargando = true;
  bool _generando = false;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final datos = await widget.db.leerUrgencias();
    final medicamentos = await widget.db.medicamentosActivos();
    if (!mounted) return;
    setState(() {
      _datos = datos;
      _medicamentos = medicamentos;
      _cargando = false;
    });
  }

  Future<void> _editar() async {
    final cambio = await mostrarEditorUrgencias(context, widget.db, _datos);
    if (cambio == true) await _cargar();
  }

  Future<void> _compartir() async {
    if (_generando) return;
    final l = AppLocalizations.of(context)!;
    setState(() => _generando = true);
    try {
      final tema = await temaInforme();
      final bytes = await construirTarjetaUrgenciasPdf(
        _datos,
        medicamentos: _medicamentos,
        tema: tema,
        l: l,
      );
      await Printing.sharePdf(bytes: bytes, filename: nombreArchivoTarjeta);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l.urgPdfError)),
        );
      }
    } finally {
      if (mounted) setState(() => _generando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.urgTitulo),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_outlined),
            tooltip: l.editar,
            onPressed: _cargando ? null : _editar,
          ),
        ],
      ),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              children: [
                if (_datos.vacio && _medicamentos.isEmpty)
                  _Vacio(onRellenar: _editar)
                else
                  _TarjetaPreview(
                    datos: _datos,
                    medicamentos: _medicamentos,
                  ),
                const SizedBox(height: 16),
                Text(
                  l.urgAyuda,
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: (_datos.vacio && _medicamentos.isEmpty) ||
                          _generando
                      ? null
                      : _compartir,
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(56),
                  ),
                  icon: _generando
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.ios_share),
                  label: Text(_generando ? l.urgGenerando : l.urgCompartir),
                ),
              ],
            ),
    );
  }
}

class _Vacio extends StatelessWidget {
  const _Vacio({required this.onRellenar});

  final VoidCallback onRellenar;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(Icons.medical_services_outlined,
                size: 40, color: theme.colorScheme.primary),
            const SizedBox(height: 12),
            Text(l.urgVacioTitulo,
                style: theme.textTheme.titleMedium, textAlign: TextAlign.center),
            const SizedBox(height: 6),
            Text(
              l.urgVacioCuerpo,
              style: theme.textTheme.bodySmall
                  ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onRellenar,
              icon: const Icon(Icons.edit_outlined),
              label: Text(l.urgRellenar),
            ),
          ],
        ),
      ),
    );
  }
}

/// Vista de la tarjeta tal como se verá, con acento rojo de urgencias.
class _TarjetaPreview extends StatelessWidget {
  const _TarjetaPreview({required this.datos, required this.medicamentos});

  final DatosUrgencias datos;
  final List<Medicamento> medicamentos;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: Colors.red.shade700,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.urgTitulo.toUpperCase(),
                    style: theme.textTheme.titleLarge?.copyWith(
                        color: Colors.white, fontWeight: FontWeight.w800)),
                const SizedBox(height: 2),
                Text(l.urgSubcabecera,
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(color: Colors.white)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (datos.avisos != null && datos.avisos!.trim().isNotEmpty) ...[
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      border:
                          Border.all(color: Colors.red.shade700, width: 1.5),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l.urgAvisos.toUpperCase(),
                            style: theme.textTheme.labelMedium?.copyWith(
                                color: Colors.red.shade700,
                                fontWeight: FontWeight.w700)),
                        const SizedBox(height: 4),
                        Text(datos.avisos!.trim(),
                            style: TextStyle(color: Colors.red.shade900)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                _Fila(l.urgDiagnostico, datos.tipoEm ?? l.urgEmDefault),
                if (datos.grupoSanguineo != null &&
                    datos.grupoSanguineo!.trim().isNotEmpty)
                  _Fila(l.urgGrupo, datos.grupoSanguineo!),
                if (datos.alergias != null && datos.alergias!.trim().isNotEmpty)
                  _Fila(l.urgAlergias, datos.alergias!),
                if (medicamentos.isNotEmpty)
                  _Fila(l.urgTratamiento, _tratamiento(l, medicamentos)),
                if (datos.tieneContacto)
                  _Fila(l.urgContacto, _contacto(datos)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static String _tratamiento(AppLocalizations l, List<Medicamento> meds) =>
      meds.map((m) {
        final extra = [
          tipoMedL10n(l, m.tipo),
          if (m.dosis != null && m.dosis!.trim().isNotEmpty) m.dosis!.trim(),
          if (m.pauta != null && m.pauta!.trim().isNotEmpty) m.pauta!.trim(),
        ].join(', ');
        return '${m.nombre} ($extra)';
      }).join('\n');

  static String _contacto(DatosUrgencias d) => [
        if (d.contactoNombre != null && d.contactoNombre!.trim().isNotEmpty)
          d.contactoNombre!.trim(),
        if (d.contactoTelefono != null && d.contactoTelefono!.trim().isNotEmpty)
          d.contactoTelefono!.trim(),
      ].join(' · ');
}

class _Fila extends StatelessWidget {
  const _Fila(this.etiqueta, this.valor);

  final String etiqueta;
  final String valor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(etiqueta,
                style: theme.textTheme.labelLarge
                    ?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          ),
          Expanded(
            child: Text(valor, style: theme.textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }
}

/// Editor de la tarjeta. Devuelve `true` si se guardó.
Future<bool?> mostrarEditorUrgencias(
  BuildContext context,
  AppDb db,
  DatosUrgencias inicial,
) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _EditorUrgencias(db: db, inicial: inicial),
  );
}

class _EditorUrgencias extends StatefulWidget {
  const _EditorUrgencias({required this.db, required this.inicial});

  final AppDb db;
  final DatosUrgencias inicial;

  @override
  State<_EditorUrgencias> createState() => _EditorUrgenciasState();
}

class _EditorUrgenciasState extends State<_EditorUrgencias> {
  late final TextEditingController _tipoEm;
  late final TextEditingController _alergias;
  late final TextEditingController _avisos;
  late final TextEditingController _contactoNombre;
  late final TextEditingController _contactoTelefono;
  late String _grupo;

  @override
  void initState() {
    super.initState();
    final i = widget.inicial;
    _tipoEm = TextEditingController(text: i.tipoEm ?? '');
    _alergias = TextEditingController(text: i.alergias ?? '');
    _avisos = TextEditingController(text: i.avisos ?? '');
    _contactoNombre = TextEditingController(text: i.contactoNombre ?? '');
    _contactoTelefono = TextEditingController(text: i.contactoTelefono ?? '');
    _grupo = (i.grupoSanguineo != null &&
            gruposSanguineos.contains(i.grupoSanguineo))
        ? i.grupoSanguineo!
        : '';
  }

  @override
  void dispose() {
    _tipoEm.dispose();
    _alergias.dispose();
    _avisos.dispose();
    _contactoNombre.dispose();
    _contactoTelefono.dispose();
    super.dispose();
  }

  Future<void> _rellenarDesdeEquipo() async {
    final contactos = await widget.db.contactos();
    if (!mounted) return;
    if (contactos.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.urgSinContactos)),
      );
      return;
    }
    final elegido = await showModalBottomSheet<Contacto>(
      context: context,
      showDragHandle: true,
      builder: (_) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            for (final c in contactos)
              ListTile(
                leading: const Icon(Icons.person_outline),
                title: Text(c.nombre),
                subtitle: Text([
                  if (c.rol != null && c.rol!.trim().isNotEmpty) c.rol!.trim(),
                  if (c.telefono != null && c.telefono!.trim().isNotEmpty)
                    c.telefono!.trim(),
                ].join(' · ')),
                onTap: () => Navigator.pop(context, c),
              ),
          ],
        ),
      ),
    );
    if (elegido == null || !mounted) return;
    setState(() {
      _contactoNombre.text = elegido.nombre;
      _contactoTelefono.text = elegido.telefono ?? '';
    });
  }

  Future<void> _guardar() async {
    await widget.db.guardarUrgencias(DatosUrgencias(
      tipoEm: _tipoEm.text,
      alergias: _alergias.text,
      grupoSanguineo: _grupo,
      avisos: _avisos.text,
      contactoNombre: _contactoNombre.text,
      contactoTelefono: _contactoTelefono.text,
    ));
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final insets = MediaQuery.of(context).viewInsets.bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, 16 + insets),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l.urgTitulo, style: theme.textTheme.headlineSmall),
            const SizedBox(height: 20),
            TextField(
              controller: _tipoEm,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l.urgDiagLabel,
                hintText: l.urgDiagHint,
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _grupo,
              decoration: InputDecoration(labelText: l.urgGrupo),
              items: [
                for (final g in gruposSanguineos)
                  DropdownMenuItem(
                      value: g,
                      child: Text(g.isEmpty ? l.caidasSinEspecificar : g)),
              ],
              onChanged: (v) => setState(() => _grupo = v ?? ''),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _alergias,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l.urgAlergias,
                hintText: l.urgAlergiasHint,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _avisos,
              textCapitalization: TextCapitalization.sentences,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: l.urgAvisos,
                hintText: l.urgAvisosHint,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(l.urgContacto,
                      style: theme.textTheme.titleSmall),
                ),
                TextButton.icon(
                  onPressed: _rellenarDesdeEquipo,
                  icon: const Icon(Icons.groups_outlined, size: 18),
                  label: Text(l.urgDelEquipo),
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _contactoNombre,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(labelText: l.campoNombre),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _contactoTelefono,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(labelText: l.campoTelefono),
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
      ),
    );
  }
}

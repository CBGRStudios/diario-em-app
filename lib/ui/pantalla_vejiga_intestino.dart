import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../l10n/etiquetas.dart';
import '../data/checkin.dart';
import '../data/db.dart';
import '../data/sintoma_vb.dart';

/// Vejiga e intestino: seguimiento discreto de molestias urinarias e
/// intestinales, frecuentes en EM y poco preguntadas en consulta. Hoy se marca
/// de un toque; el historial se edita tocándolo. Todo en el dispositivo.
class PantallaVejigaIntestino extends StatefulWidget {
  const PantallaVejigaIntestino({super.key, required this.db});

  final AppDb db;

  @override
  State<PantallaVejigaIntestino> createState() =>
      _PantallaVejigaIntestinoState();
}

class _PantallaVejigaIntestinoState extends State<PantallaVejigaIntestino> {
  List<SintomaVb> _historial = [];
  SintomaVb _hoy = SintomaVb(fecha: Checkin.hoyIso());
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final hoyIso = Checkin.hoyIso();
    final hoy = await widget.db.sintomaVbDe(hoyIso);
    final historial = await widget.db.sintomasVb();
    if (!mounted) return;
    setState(() {
      _hoy = hoy ?? SintomaVb(fecha: hoyIso);
      _historial = historial;
      _cargando = false;
    });
  }

  Future<void> _guardarHoy(SintomaVb nuevo) async {
    setState(() => _hoy = nuevo);
    await widget.db.guardarSintomaVb(nuevo);
    final historial = await widget.db.sintomasVb();
    if (!mounted) return;
    setState(() => _historial = historial);
  }

  Future<void> _editar(SintomaVb inicial) async {
    final cambio = await mostrarEditorVb(context, widget.db, inicial: inicial);
    if (cambio == true) await _cargar();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    // El historial sin el día de hoy (hoy ya se ve en su tarjeta).
    final pasados =
        _historial.where((r) => r.fecha != _hoy.fecha).toList();
    return Scaffold(
      appBar: AppBar(title: Text(l.vbTitulo)),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              children: [
                _TarjetaHoy(
                  registro: _hoy,
                  onVejiga: (v) =>
                      _guardarHoy(_hoy.copiarCon(vejiga: v)),
                  onIntestino: (v) =>
                      _guardarHoy(_hoy.copiarCon(intestino: v)),
                ),
                const SizedBox(height: 8),
                Text(
                  l.vbAyuda,
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                ),
                if (pasados.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  Text(l.navHistorial,
                      style: theme.textTheme.titleMedium
                          ?.copyWith(color: theme.colorScheme.primary)),
                  const SizedBox(height: 4),
                  for (final r in pasados)
                    _FilaHistorial(registro: r, onTap: () => _editar(r)),
                ],
              ],
            ),
    );
  }
}

/// Tarjeta del día de hoy: dos escalas de 0 a 3, con guardado automático.
class _TarjetaHoy extends StatelessWidget {
  const _TarjetaHoy({
    required this.registro,
    required this.onVejiga,
    required this.onIntestino,
  });

  final SintomaVb registro;
  final ValueChanged<int> onVejiga;
  final ValueChanged<int> onIntestino;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    return Card(
      color: theme.colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.navHoy,
                style: theme.textTheme.titleSmall
                    ?.copyWith(color: theme.colorScheme.onPrimaryContainer)),
            const SizedBox(height: 12),
            _Escala(
              icono: Icons.water_drop_outlined,
              etiqueta: l.vbVejiga,
              valor: registro.vejiga,
              onChanged: onVejiga,
              color: theme.colorScheme.onPrimaryContainer,
            ),
            const SizedBox(height: 16),
            _Escala(
              icono: Icons.wc_outlined,
              etiqueta: l.vbIntestino,
              valor: registro.intestino,
              onChanged: onIntestino,
              color: theme.colorScheme.onPrimaryContainer,
            ),
          ],
        ),
      ),
    );
  }
}

/// Una escala 0..3 con su título y la palabra del nivel elegido.
class _Escala extends StatelessWidget {
  const _Escala({
    required this.icono,
    required this.etiqueta,
    required this.valor,
    required this.onChanged,
    this.color,
  });

  final IconData icono;
  final String etiqueta;
  final int valor;
  final ValueChanged<int> onChanged;

  /// Color del texto/icono (p. ej. onPrimaryContainer en la tarjeta de hoy).
  /// Por defecto, el del texto normal sobre la superficie.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final color = this.color ?? theme.colorScheme.onSurface;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icono, size: 20, color: color),
            const SizedBox(width: 8),
            Text(etiqueta,
                style: theme.textTheme.titleMedium?.copyWith(color: color)),
            const Spacer(),
            Text(escalaVbL10n(l, valor),
                style: theme.textTheme.bodyMedium?.copyWith(
                    color: color, fontWeight: FontWeight.w600)),
          ],
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: SegmentedButton<int>(
            showSelectedIcon: false,
            segments: [
              for (var v = 0; v <= maxVb; v++)
                ButtonSegment<int>(value: v, label: Text('$v')),
            ],
            selected: {valor},
            onSelectionChanged: (s) => onChanged(s.first),
          ),
        ),
      ],
    );
  }
}

class _FilaHistorial extends StatelessWidget {
  const _FilaHistorial({required this.registro, required this.onTap});

  final SintomaVb registro;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final partes = <String>[
      '${l.vbVejiga}: ${escalaVbL10n(l, registro.vejiga)}',
      '${l.vbIntestino}: ${escalaVbL10n(l, registro.intestino)}',
    ];
    final nota = (registro.nota != null && registro.nota!.trim().isNotEmpty)
        ? ' · ${registro.nota!.trim()}'
        : '';
    return Card(
      child: ListTile(
        leading: Icon(Icons.healing_outlined, color: theme.colorScheme.primary),
        title: Text(fechaLargaL10n(context, DateTime.parse(registro.fecha))),
        subtitle: Text('${partes.join(' · ')}$nota'),
        trailing: const Icon(Icons.edit_outlined),
        onTap: onTap,
      ),
    );
  }
}

/// Editor de un día (del historial): cambiar las escalas, la nota o eliminar.
/// Devuelve `true` si cambió algo.
Future<bool?> mostrarEditorVb(
  BuildContext context,
  AppDb db, {
  required SintomaVb inicial,
}) {
  return showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _EditorVb(db: db, inicial: inicial),
  );
}

class _EditorVb extends StatefulWidget {
  const _EditorVb({required this.db, required this.inicial});

  final AppDb db;
  final SintomaVb inicial;

  @override
  State<_EditorVb> createState() => _EditorVbState();
}

class _EditorVbState extends State<_EditorVb> {
  late int _vejiga;
  late int _intestino;
  late final TextEditingController _nota;

  @override
  void initState() {
    super.initState();
    _vejiga = widget.inicial.vejiga;
    _intestino = widget.inicial.intestino;
    _nota = TextEditingController(text: widget.inicial.nota ?? '');
  }

  @override
  void dispose() {
    _nota.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    final texto = _nota.text.trim();
    await widget.db.guardarSintomaVb(SintomaVb(
      fecha: widget.inicial.fecha,
      vejiga: _vejiga,
      intestino: _intestino,
      nota: texto.isEmpty ? null : texto,
    ));
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  Future<void> _eliminar() async {
    await widget.db.eliminarSintomaVb(widget.inicial.fecha);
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
            Text(fechaLargaL10n(context, DateTime.parse(widget.inicial.fecha)),
                style: theme.textTheme.headlineSmall),
            const SizedBox(height: 20),
            _Escala(
              icono: Icons.water_drop_outlined,
              etiqueta: l.vbVejiga,
              valor: _vejiga,
              onChanged: (v) => setState(() => _vejiga = v),
            ),
            const SizedBox(height: 16),
            _Escala(
              icono: Icons.wc_outlined,
              etiqueta: l.vbIntestino,
              valor: _intestino,
              onChanged: (v) => setState(() => _intestino = v),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nota,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l.notaOpcional,
                hintText: l.vbNotaHint,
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

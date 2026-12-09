import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../l10n/etiquetas.dart';
import '../data/checkin.dart';
import '../data/db.dart';
import '../data/dolor_mapa.dart';

/// Colores por intensidad (0 = sin dolor … 3 = intenso). Fijos para que la
/// intensidad se lea igual en claro y oscuro.
const List<Color> _coloresDolor = [
  Color(0x00000000), // 0: sin color (vacío)
  Color(0xFFFFC107), // 1: leve (ámbar)
  Color(0xFFFF7043), // 2: moderado (naranja)
  Color(0xFFE53935), // 3: intenso (rojo)
];

/// Mapa corporal del dolor: toca una zona para subir su intensidad (0→3→0).
/// Cada día guarda su propio mapa; el informe resume las zonas más frecuentes.
class PantallaDolor extends StatefulWidget {
  const PantallaDolor({super.key, required this.db});

  final AppDb db;

  @override
  State<PantallaDolor> createState() => _PantallaDolorState();
}

class _PantallaDolorState extends State<PantallaDolor> {
  DateTime _fecha = DateTime.now();
  VistaCuerpo _vista = VistaCuerpo.frente;
  Map<String, int> _intensidades = {};
  Map<String, int> _historial = {}; // fecha → nº de zonas
  bool _cargando = true;

  String get _fechaIso => Checkin.hoyIso(_fecha);

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final dolor = await widget.db.dolorDe(_fechaIso);
    final historial = await widget.db.conteoDolorPorDia();
    if (!mounted) return;
    setState(() {
      _intensidades = dolor;
      _historial = historial;
      _cargando = false;
    });
  }

  Future<void> _cargarDia(String fechaIso) async {
    final dolor = await widget.db.dolorDe(fechaIso);
    if (!mounted) return;
    setState(() {
      _fecha = DateTime.parse(fechaIso);
      _intensidades = dolor;
    });
  }

  Future<void> _tocarZona(String clave) async {
    final actual = _intensidades[clave] ?? 0;
    final nuevo = (actual + 1) % (maxDolor + 1); // 0→1→2→3→0
    setState(() {
      if (nuevo == 0) {
        _intensidades.remove(clave);
      } else {
        _intensidades[clave] = nuevo;
      }
    });
    await widget.db.guardarDolor(_fechaIso, {clave: nuevo});
    final historial = await widget.db.conteoDolorPorDia();
    if (!mounted) return;
    setState(() => _historial = historial);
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
    await _cargarDia(Checkin.hoyIso(elegida));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    final zonas = zonasDe(_vista);
    final conDolor = _intensidades.length;
    final esHoy = _fechaIso == Checkin.hoyIso();
    final fechaLarga = fechaLargaL10n(context, _fecha);
    return Scaffold(
      appBar: AppBar(
        title: Text(l.dolorTitulo),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today_outlined),
            tooltip: l.dolorElegirDia,
            onPressed: _elegirFecha,
          ),
        ],
      ),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
              children: [
                Text(
                  esHoy ? l.dolorDiaHoy(fechaLarga) : l.dolorDia(fechaLarga),
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  l.dolorInstruccion(conDolor),
                  style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant),
                ),
                const SizedBox(height: 12),
                SegmentedButton<VistaCuerpo>(
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(
                        value: VistaCuerpo.frente, label: Text(l.dolorFrente)),
                    ButtonSegment(
                        value: VistaCuerpo.espalda, label: Text(l.dolorEspalda)),
                  ],
                  selected: {_vista},
                  onSelectionChanged: (s) =>
                      setState(() => _vista = s.first),
                ),
                const SizedBox(height: 12),
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 320),
                    child: AspectRatio(
                      aspectRatio: 0.5,
                      child: _MapaCuerpo(
                        zonas: zonas,
                        intensidades: _intensidades,
                        onTocar: _tocarZona,
                        colorSilueta: theme.colorScheme.surfaceContainerHighest,
                        colorBorde: theme.colorScheme.outline,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                _Leyenda(),
                if (_historial.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  Text(l.dolorDiasConDolor,
                      style: theme.textTheme.titleMedium
                          ?.copyWith(color: theme.colorScheme.primary)),
                  const SizedBox(height: 4),
                  for (final e in _historial.entries)
                    Card(
                      child: ListTile(
                        leading: Icon(Icons.accessibility_new,
                            color: theme.colorScheme.primary),
                        title: Text(
                            fechaLargaL10n(context, DateTime.parse(e.key))),
                        subtitle: Text(l.dolorNZonas(e.value)),
                        selected: e.key == _fechaIso,
                        onTap: () => _cargarDia(e.key),
                      ),
                    ),
                ],
              ],
            ),
    );
  }
}

/// Leyenda de colores por intensidad.
class _Leyenda extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;
    return Wrap(
      spacing: 14,
      runSpacing: 6,
      children: [
        for (var i = 1; i <= maxDolor; i++)
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  color: _coloresDolor[i],
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Text(escalaDolorL10n(l, i), style: theme.textTheme.bodySmall),
            ],
          ),
      ],
    );
  }
}

/// La silueta con sus puntos tocables, dimensionada por el espacio disponible.
class _MapaCuerpo extends StatelessWidget {
  const _MapaCuerpo({
    required this.zonas,
    required this.intensidades,
    required this.onTocar,
    required this.colorSilueta,
    required this.colorBorde,
  });

  final List<ZonaCuerpo> zonas;
  final Map<String, int> intensidades;
  final ValueChanged<String> onTocar;
  final Color colorSilueta;
  final Color colorBorde;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return LayoutBuilder(
      builder: (context, c) {
        final w = c.maxWidth;
        final h = c.maxHeight;
        const r = 17.0; // radio del punto tocable
        return Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: _SiluetaPainter(color: colorSilueta),
              ),
            ),
            for (final z in zonas)
              Positioned(
                left: z.x * w - r,
                top: z.y * h - r,
                child: _Punto(
                  radio: r,
                  intensidad: intensidades[z.clave] ?? 0,
                  etiqueta: zonaDolorL10n(l, z.clave),
                  colorBorde: colorBorde,
                  onTap: () => onTocar(z.clave),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _Punto extends StatelessWidget {
  const _Punto({
    required this.radio,
    required this.intensidad,
    required this.etiqueta,
    required this.colorBorde,
    required this.onTap,
  });

  final double radio;
  final int intensidad;
  final String etiqueta;
  final Color colorBorde;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final activo = intensidad > 0;
    return Semantics(
      label: '$etiqueta: ${escalaDolorL10n(l, intensidad)}',
      button: true,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: radio * 2,
          height: radio * 2,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: activo
                ? _coloresDolor[intensidad]
                : colorBorde.withValues(alpha: 0.18),
            border: Border.all(
              color: activo ? Colors.white : colorBorde,
              width: activo ? 2 : 1,
            ),
          ),
          alignment: Alignment.center,
          child: activo
              ? Text('$intensidad',
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.bold))
              : null,
        ),
      ),
    );
  }
}

/// Dibuja una silueta humana estilizada (sirve de frente y de espaldas).
class _SiluetaPainter extends CustomPainter {
  _SiluetaPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size s) {
    final p = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..strokeCap = StrokeCap.round;
    final w = s.width;
    final h = s.height;

    // Cabeza y cuello.
    canvas.drawCircle(Offset(0.5 * w, 0.07 * h), 0.058 * h, p);
    canvas.drawRect(
      Rect.fromLTWH(0.44 * w, 0.11 * h, 0.12 * w, 0.06 * h),
      p,
    );

    // Tronco (hombros a cadera).
    final tronco = RRect.fromRectAndRadius(
      Rect.fromLTWH(0.30 * w, 0.15 * h, 0.40 * w, 0.37 * h),
      Radius.circular(0.08 * w),
    );
    canvas.drawRRect(tronco, p);

    // Brazos.
    final brazo = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 0.075 * w;
    canvas.drawLine(
        Offset(0.33 * w, 0.20 * h), Offset(0.17 * w, 0.49 * h), brazo);
    canvas.drawLine(
        Offset(0.67 * w, 0.20 * h), Offset(0.83 * w, 0.49 * h), brazo);

    // Piernas.
    final pierna = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 0.10 * w;
    canvas.drawLine(
        Offset(0.43 * w, 0.50 * h), Offset(0.42 * w, 0.97 * h), pierna);
    canvas.drawLine(
        Offset(0.57 * w, 0.50 * h), Offset(0.58 * w, 0.97 * h), pierna);
  }

  @override
  bool shouldRepaint(covariant _SiluetaPainter old) => old.color != color;
}

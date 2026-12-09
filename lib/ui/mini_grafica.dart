import 'package:material_ui/material_ui.dart';

/// Normaliza valores enteros (0..[maximo]) a 0..1, recortando fuera de rango.
/// Está aparte para poder probarla sin pintar nada.
List<double> normalizaSerie(List<int> valores, int maximo) {
  if (maximo <= 0) return List<double>.filled(valores.length, 0);
  return valores.map((v) => v.clamp(0, maximo) / maximo).toList();
}

/// Gráfica mínima de línea para una serie corta (sin dependencias externas):
/// un punto por día unidos por una línea, con relleno degradado debajo, una
/// línea base tenue y el último valor resaltado. Valor más alto = más arriba.
class MiniGrafica extends StatelessWidget {
  const MiniGrafica({
    super.key,
    required this.valores,
    required this.maximo,
    required this.color,
  });

  final List<int> valores;
  final int maximo;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final fondoPunto = Theme.of(context).colorScheme.surfaceContainerLow;
    return SizedBox(
      height: 72,
      width: double.infinity,
      child: CustomPaint(
        painter: _SeriePainter(
          normalizaSerie(valores, maximo),
          color,
          fondoPunto,
        ),
      ),
    );
  }
}

class _SeriePainter extends CustomPainter {
  _SeriePainter(this.norm, this.color, this.fondoPunto);

  final List<double> norm;
  final Color color;
  final Color fondoPunto;

  static const double _pad = 8; // margen vertical para que no se corten puntos

  @override
  void paint(Canvas canvas, Size size) {
    if (norm.isEmpty) return;
    final n = norm.length;
    final alto = size.height - 2 * _pad;

    double x(int i) => n == 1 ? size.width / 2 : size.width * i / (n - 1);
    double y(double v) => _pad + (1 - v) * alto;
    final base = y(0);

    // Línea base tenue.
    canvas.drawLine(
      Offset(0, base),
      Offset(size.width, base),
      Paint()
        ..color = color.withValues(alpha: 0.15)
        ..strokeWidth = 1,
    );

    if (n > 1) {
      // Relleno degradado bajo la línea.
      final area = Path()..moveTo(x(0), base);
      for (var i = 0; i < n; i++) {
        area.lineTo(x(i), y(norm[i]));
      }
      area
        ..lineTo(x(n - 1), base)
        ..close();
      final rect = Rect.fromLTWH(0, _pad, size.width, alto);
      canvas.drawPath(
        area,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              color.withValues(alpha: 0.30),
              color.withValues(alpha: 0.02),
            ],
          ).createShader(rect),
      );

      // Línea.
      final linea = Path()..moveTo(x(0), y(norm[0]));
      for (var i = 1; i < n; i++) {
        linea.lineTo(x(i), y(norm[i]));
      }
      canvas.drawPath(
        linea,
        Paint()
          ..color = color
          ..strokeWidth = 2.5
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }

    // Puntos; el último, resaltado con anillo.
    final relleno = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    for (var i = 0; i < n; i++) {
      canvas.drawCircle(Offset(x(i), y(norm[i])), 2.5, relleno);
    }
    final ultimo = Offset(x(n - 1), y(norm[n - 1]));
    canvas.drawCircle(ultimo, 6, Paint()..color = fondoPunto);
    canvas.drawCircle(ultimo, 4.5, relleno);
  }

  @override
  bool shouldRepaint(_SeriePainter old) =>
      old.color != color ||
      old.fondoPunto != fondoPunto ||
      !_igual(old.norm, norm);

  static bool _igual(List<double> a, List<double> b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

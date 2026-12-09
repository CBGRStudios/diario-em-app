import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/widgets.dart' as pw;

/// Tema del PDF con Roboto embebido. La fuente integrada del PDF (Helvetica)
/// no dibuja los acentos ni el guion largo del español, así que el informe
/// usa una fuente Unicode propia. Se carga una sola vez.
pw.ThemeData? _cache;

Future<pw.ThemeData> temaInforme() async {
  final cacheado = _cache;
  if (cacheado != null) return cacheado;
  final base = pw.Font.ttf(await rootBundle.load('assets/fonts/Roboto-Regular.ttf'));
  final bold = pw.Font.ttf(await rootBundle.load('assets/fonts/Roboto-Bold.ttf'));
  return _cache = pw.ThemeData.withFont(base: base, bold: bold);
}

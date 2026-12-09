import 'dart:typed_data';
import 'dart:ui' show Locale;

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../data/checkin.dart';
import '../data/medicamento.dart';
import '../data/urgencias.dart';
import '../l10n/app_localizations.dart';
import '../l10n/etiquetas.dart';

/// Autor de todo documento descargable de la casa.
const String _autor = 'Borja Ahijado Ventura';

/// Nombre de archivo sugerido para la tarjeta de urgencias.
const String nombreArchivoTarjeta = 'diario-em-tarjeta-urgencias.pdf';

/// Construye una tarjeta de urgencias de una página: lo imprescindible para el
/// personal sanitario (diagnóstico, alergias, grupo, avisos, tratamiento actual
/// y contacto). Pura respecto a la base: recibe los datos y la medicación
/// activa ya resueltos. [tema] trae la fuente Unicode embebida (acentos).
/// [l] son las cadenas localizadas; si es null, sale en español (pruebas).
Future<Uint8List> construirTarjetaUrgenciasPdf(
  DatosUrgencias datos, {
  required List<Medicamento> medicamentos,
  DateTime? generado,
  pw.ThemeData? tema,
  AppLocalizations? l,
}) async {
  final loc = l ?? await AppLocalizations.delegate.load(const Locale('es'));
  final ahora = generado ?? DateTime.now();
  final doc = pw.Document(
    theme: tema,
    author: _autor,
    creator: _autor,
    title: loc.pdfUrgDocTitulo,
    subject: loc.pdfUrgDocSubject,
  );

  doc.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(32),
      build: (ctx) => pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.stretch,
        children: [
          _cabecera(loc),
          pw.SizedBox(height: 14),
          _ficha(loc, datos, medicamentos),
          pw.Spacer(),
          _pie(loc, ahora),
        ],
      ),
    ),
  );

  return doc.save();
}

pw.Widget _cabecera(AppLocalizations l) {
  return pw.Container(
    padding: const pw.EdgeInsets.all(14),
    decoration: const pw.BoxDecoration(color: PdfColors.red700),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          l.urgTitulo.toUpperCase(),
          style: pw.TextStyle(
            fontSize: 20,
            fontWeight: pw.FontWeight.bold,
            color: PdfColors.white,
          ),
        ),
        pw.SizedBox(height: 2),
        pw.Text(
          l.urgSubcabecera,
          style: const pw.TextStyle(fontSize: 12, color: PdfColors.white),
        ),
      ],
    ),
  );
}

pw.Widget _ficha(
    AppLocalizations l, DatosUrgencias d, List<Medicamento> medicamentos) {
  final filas = <pw.Widget>[];
  void fila(String etiqueta, String? valor) {
    if (valor == null || valor.trim().isEmpty) return;
    filas.add(_fila(etiqueta, valor.trim()));
  }

  fila(l.urgDiagnostico, d.tipoEm ?? l.urgEmDefault);
  fila(l.urgGrupo, d.grupoSanguineo);
  fila(l.urgAlergias, d.alergias);

  // Tratamiento actual, en vivo desde la medicación activa.
  if (medicamentos.isNotEmpty) {
    final texto = medicamentos.map((m) {
      final extra = [
        tipoMedL10n(l, m.tipo),
        if (m.dosis != null && m.dosis!.trim().isNotEmpty) m.dosis!.trim(),
        if (m.pauta != null && m.pauta!.trim().isNotEmpty) m.pauta!.trim(),
      ].join(', ');
      return '${m.nombre} ($extra)';
    }).join('\n');
    filas.add(_fila(l.urgTratamiento, texto));
  }

  if (d.tieneContacto) {
    final partes = [
      if (d.contactoNombre != null && d.contactoNombre!.trim().isNotEmpty)
        d.contactoNombre!.trim(),
      if (d.contactoTelefono != null && d.contactoTelefono!.trim().isNotEmpty)
        d.contactoTelefono!.trim(),
    ];
    filas.add(_fila(l.urgContacto, partes.join(' · ')));
  }

  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.stretch,
    children: [
      // Avisos importantes, destacados arriba.
      if (d.avisos != null && d.avisos!.trim().isNotEmpty) ...[
        pw.Container(
          padding: const pw.EdgeInsets.all(12),
          decoration: pw.BoxDecoration(
            color: PdfColors.red50,
            border: pw.Border.all(color: PdfColors.red700, width: 1.5),
            borderRadius: pw.BorderRadius.circular(6),
          ),
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(l.urgAvisos.toUpperCase(),
                  style: pw.TextStyle(
                      fontSize: 11,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.red700)),
              pw.SizedBox(height: 4),
              pw.Text(d.avisos!.trim(),
                  style: const pw.TextStyle(fontSize: 12)),
            ],
          ),
        ),
        pw.SizedBox(height: 12),
      ],
      ...filas,
    ],
  );
}

pw.Widget _fila(String etiqueta, String valor) {
  return pw.Container(
    padding: const pw.EdgeInsets.symmetric(vertical: 8),
    decoration: const pw.BoxDecoration(
      border: pw.Border(
        bottom: pw.BorderSide(color: PdfColors.grey300),
      ),
    ),
    child: pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.SizedBox(
          width: 130,
          child: pw.Text(etiqueta,
              style: pw.TextStyle(
                  fontSize: 11,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.grey700)),
        ),
        pw.Expanded(
          child: pw.Text(valor, style: const pw.TextStyle(fontSize: 12)),
        ),
      ],
    ),
  );
}

pw.Widget _pie(AppLocalizations l, DateTime ahora) {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Container(
        padding: const pw.EdgeInsets.all(10),
        decoration: pw.BoxDecoration(
          color: PdfColors.grey100,
          borderRadius: pw.BorderRadius.circular(6),
        ),
        child: pw.Text(
          l.pdfUrgPie,
          style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey800),
        ),
      ),
      pw.SizedBox(height: 6),
      pw.Text(l.pdfUrgActualizada(_fecha(Checkin.hoyIso(ahora))),
          style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey600)),
    ],
  );
}

/// ISO `YYYY-MM-DD` → `DD/MM/YYYY`.
String _fecha(String iso) {
  final p = iso.split('-');
  if (p.length != 3) return iso;
  return '${p[2]}/${p[1]}/${p[0]}';
}

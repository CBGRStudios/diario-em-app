import 'dart:typed_data';
import 'dart:ui' show Locale;

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../data/brote.dart';
import '../data/checkin.dart';
import '../data/informe.dart';
import '../data/sueno.dart';
import '../l10n/app_localizations.dart';
import '../l10n/etiquetas.dart';

/// Autor de todo documento descargable de la casa.
const String autorInforme = 'Borja Ahijado Ventura';

/// Nombre de archivo sugerido para el informe de un periodo.
String nombreArchivoInforme(DatosInforme d) =>
    'diario-em-informe-${d.desde}_a_${d.hasta}.pdf';

/// Qué apartados incluir en el informe. La persona lo elige antes de generar.
/// Por defecto, todos.
class SeccionesInforme {
  final bool resumen;
  final bool sintomas;
  final bool dolor;
  final bool brotes;
  final bool caidas;
  final bool medicacion;
  final bool sueno;
  final bool fatiga;
  final bool vb;
  final bool pdds;
  final bool preguntas;

  const SeccionesInforme({
    this.resumen = true,
    this.sintomas = true,
    this.dolor = true,
    this.brotes = true,
    this.caidas = true,
    this.medicacion = true,
    this.sueno = true,
    this.fatiga = true,
    this.vb = true,
    this.pdds = true,
    this.preguntas = true,
  });
}

/// Construye el PDF del informe para el neurólogo. Puro respecto a la base:
/// recibe ya resumidos los datos del periodo. [generado] permite fijar la
/// fecha en pruebas; por defecto, ahora. [tema] trae la fuente Unicode
/// embebida (ver [temaInforme]); sin él, la fuente integrada no dibuja los
/// acentos del español.
/// [preguntas] son las dudas pendientes que la persona quiere llevar a la
/// consulta; opcionales (lista vacía o sección desactivada = no se incluyen).
/// [secciones] elige qué apartados salen (por defecto, todos).
/// [l] son las cadenas localizadas; si es null, el informe sale en español
/// (útil en pruebas), cargando el locale base de forma síncrona.
Future<Uint8List> construirInformePdf(
  DatosInforme d, {
  DateTime? generado,
  pw.ThemeData? tema,
  List<String> preguntas = const [],
  SeccionesInforme secciones = const SeccionesInforme(),
  AppLocalizations? l,
}) async {
  final loc = l ?? await AppLocalizations.delegate.load(const Locale('es'));
  final ahora = generado ?? DateTime.now();
  final doc = pw.Document(
    theme: tema,
    author: autorInforme,
    creator: autorInforme, // PDF no tiene «modificado por»: lo más cercano.
    title: loc.pdfInfDocTitulo,
    subject: loc.pdfInfSubject(_fecha(d.desde), _fecha(d.hasta)),
  );

  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.fromLTRB(32, 36, 32, 36),
      footer: (ctx) => pw.Container(
        alignment: pw.Alignment.centerRight,
        margin: const pw.EdgeInsets.only(top: 8),
        child: pw.Text(
          loc.pdfInfPie(ctx.pageNumber, ctx.pagesCount),
          style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey600),
        ),
      ),
      build: (ctx) {
        final items = <pw.Widget>[_encabezado(loc, d, ahora)];
        void add(pw.Widget w) {
          items.add(pw.SizedBox(height: 16));
          items.add(w);
        }

        if (secciones.resumen) add(_seccionResumen(loc, d));
        if (secciones.sintomas) add(_seccionSintomas(loc, d));
        if (secciones.dolor) add(_seccionDolor(loc, d.dolor));
        if (secciones.brotes) add(_seccionBrotes(loc, d));
        if (secciones.caidas) add(_seccionCaidas(loc, d.caidas));
        if (secciones.medicacion) add(_seccionAdherencia(loc, d));
        if (secciones.sueno) add(_seccionSueno(loc, d.sueno));
        if (secciones.fatiga) add(_seccionFatiga(loc, d.fatiga));
        if (secciones.pdds) add(_seccionPdds(loc, d.pdds));
        if (secciones.vb) add(_seccionVb(loc, d.vb));
        if (secciones.preguntas && preguntas.isNotEmpty) {
          add(_seccionPreguntas(loc, preguntas));
        }
        items.add(pw.SizedBox(height: 20));
        items.add(_aviso(loc));
        return items;
      },
    ),
  );

  return doc.save();
}

pw.Widget _encabezado(AppLocalizations l, DatosInforme d, DateTime ahora) {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      pw.Text(
        l.pdfInfEncTitulo,
        style: pw.TextStyle(fontSize: 20, fontWeight: pw.FontWeight.bold),
      ),
      pw.SizedBox(height: 4),
      pw.Text(
        l.pdfInfPeriodo(_fecha(d.desde), _fecha(d.hasta), d.diasPeriodo),
        style: const pw.TextStyle(fontSize: 11),
      ),
      pw.Text(
        l.pdfInfGenerado(_fecha(Checkin.hoyIso(ahora))),
        style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
      ),
    ],
  );
}

pw.Widget _seccionResumen(AppLocalizations l, DatosInforme d) {
  final lineas = <String>[
    l.pdfInfDiasCheckin(d.diasConCheckin, d.diasPeriodo),
    l.pdfInfAnimoMedio(_media(l, d.mediaAnimo, 2, (i) => animoL10n(l, i))),
    l.pdfInfFatigaMedia(_media(l, d.mediaFatiga, 3, (i) => fatigaL10n(l, i))),
  ];
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      _tituloSeccion(l.pdfInfResumen),
      pw.SizedBox(height: 6),
      for (final t in lineas)
        pw.Bullet(text: t, style: const pw.TextStyle(fontSize: 11)),
    ],
  );
}

pw.Widget _seccionSintomas(AppLocalizations l, DatosInforme d) {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      _tituloSeccion(l.pdfInfSintomas),
      pw.SizedBox(height: 6),
      if (d.sintomas.isEmpty)
        _sinRegistros(l)
      else
        pw.TableHelper.fromTextArray(
          headerStyle: _estiloCabecera,
          headerDecoration: _decoracionCabecera,
          cellStyle: const pw.TextStyle(fontSize: 10),
          cellAlignments: {
            1: pw.Alignment.centerRight,
            2: pw.Alignment.centerRight,
          },
          headers: [l.pdfInfColSintoma, l.pdfInfColDias, l.pdfInfColIntensidad],
          data: [
            for (final s in d.sintomas)
              [
                sintomaL10n(l, s.clave),
                '${s.dias}',
                s.mediaIntensidad.toStringAsFixed(1),
              ],
          ],
        ),
    ],
  );
}

pw.Widget _seccionDolor(AppLocalizations l, ResumenDolor dolor) {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      _tituloSeccion(l.dolorTitulo),
      pw.SizedBox(height: 6),
      if (dolor.vacio)
        _sinRegistros(l)
      else ...[
        pw.Bullet(
          text: l.pdfInfDolorDias(dolor.dias),
          style: const pw.TextStyle(fontSize: 11),
        ),
        pw.SizedBox(height: 4),
        pw.TableHelper.fromTextArray(
          headerStyle: _estiloCabecera,
          headerDecoration: _decoracionCabecera,
          cellStyle: const pw.TextStyle(fontSize: 10),
          cellAlignments: {
            1: pw.Alignment.centerRight,
            2: pw.Alignment.centerRight,
          },
          headers: [l.pdfInfColZona, l.pdfInfColDias, l.pdfInfColIntensidad],
          data: [
            for (final z in dolor.zonas)
              [
                zonaDolorL10n(l, z.clave),
                '${z.dias}',
                z.mediaIntensidad.toStringAsFixed(1),
              ],
          ],
        ),
      ],
    ],
  );
}

pw.Widget _seccionBrotes(AppLocalizations l, DatosInforme d) {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      _tituloSeccion(l.pdfInfBrotes),
      pw.SizedBox(height: 6),
      if (d.brotes.isEmpty)
        _sinRegistros(l)
      else
        pw.TableHelper.fromTextArray(
          headerStyle: _estiloCabecera,
          headerDecoration: _decoracionCabecera,
          cellStyle: const pw.TextStyle(fontSize: 10),
          headers: [l.pdfInfColFecha, l.pdfInfColTriaje, l.pdfInfColDetalles],
          data: [
            for (final b in d.brotes)
              [
                _fecha(b.fecha),
                categoriaBroteL10n(l, b.categoria),
                _detallesBrote(l, b),
              ],
          ],
        ),
    ],
  );
}

pw.Widget _seccionCaidas(AppLocalizations l, ResumenCaidas c) {
  final lineas = <String>[
    l.pdfInfCaidasReg(c.total) +
        (c.dias > 0 ? l.pdfInfCaidasEnDias(c.dias) : ''),
    l.pdfInfCaidasLesion(c.conLesion),
  ];
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      _tituloSeccion(l.caidasTitulo),
      pw.SizedBox(height: 6),
      if (c.vacio)
        _sinRegistros(l)
      else
        for (final t in lineas)
          pw.Bullet(text: t, style: const pw.TextStyle(fontSize: 11)),
    ],
  );
}

pw.Widget _seccionAdherencia(AppLocalizations l, DatosInforme d) {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      _tituloSeccion(l.pdfInfAdherencia),
      pw.SizedBox(height: 6),
      if (d.adherencia.isEmpty)
        _sinRegistros(l)
      else
        pw.TableHelper.fromTextArray(
          headerStyle: _estiloCabecera,
          headerDecoration: _decoracionCabecera,
          cellStyle: const pw.TextStyle(fontSize: 10),
          cellAlignments: {
            2: pw.Alignment.centerRight,
            3: pw.Alignment.centerRight,
          },
          headers: [
            l.pdfInfColMed,
            l.pdfInfColTipo,
            l.pdfInfColDiasToma,
            '%',
          ],
          data: [
            for (final a in d.adherencia)
              [
                a.nombre,
                tipoMedL10n(l, a.claveTipo),
                l.pdfInfAdhDias(a.diasTomado, a.diasPeriodo),
                '${a.pct}%',
              ],
          ],
        ),
    ],
  );
}

pw.Widget _seccionSueno(AppLocalizations l, ResumenSueno s) {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      _tituloSeccion(l.suenoTitulo),
      pw.SizedBox(height: 6),
      if (s.noches == 0)
        _sinRegistros(l)
      else
        for (final t in _lineasSueno(l, s))
          pw.Bullet(text: t, style: const pw.TextStyle(fontSize: 11)),
    ],
  );
}

List<String> _lineasSueno(AppLocalizations l, ResumenSueno s) {
  final val = valorarSueno(s.mediaMinutos, s.mediaDespertares ?? 0);
  return [
    l.pdfInfSuenoNoches(s.noches),
    l.pdfInfSuenoDuracion(
        s.mediaMinutos == null ? l.pdfSinDatos : formatearMinutos(s.mediaMinutos!)),
    l.pdfInfSuenoDespertares(s.mediaDespertares == null
        ? l.pdfSinDatos
        : s.mediaDespertares!.toStringAsFixed(1)),
    if (val != null) l.pdfInfSuenoValoracion(calidadSuenoL10n(l, val)),
  ];
}

pw.Widget _seccionFatiga(AppLocalizations l, ResumenFatiga f) {
  final lineas = <String>[
    l.pdfInfFatUltimo(f.ultimoTotal ?? 0) +
        (f.ultimaFecha != null ? l.pdfInfFecha(_fecha(f.ultimaFecha!)) : ''),
    l.pdfInfFatCuestionarios(f.cuestionarios),
    l.pdfInfFatNota,
  ];
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      _tituloSeccion(l.fatigaMfisTitulo),
      pw.SizedBox(height: 6),
      if (f.vacio)
        _sinRegistros(l)
      else
        for (final t in lineas)
          pw.Bullet(text: t, style: const pw.TextStyle(fontSize: 11)),
    ],
  );
}

pw.Widget _seccionPdds(AppLocalizations l, ResumenPdds p) {
  final lineas = <String>[
    l.pdfInfPddsUltimo(
          p.ultimoNivel ?? 0,
          pddsEtiquetaL10n(l, p.ultimoNivel ?? 0),
        ) +
        (p.ultimaFecha != null ? l.pdfInfFecha(_fecha(p.ultimaFecha!)) : ''),
    l.pdfInfPddsRegistros(p.registros),
    l.pdfInfPddsNota,
  ];
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      _tituloSeccion(l.pdfInfPddsTitulo),
      pw.SizedBox(height: 6),
      if (p.vacio)
        _sinRegistros(l)
      else
        for (final t in lineas)
          pw.Bullet(text: t, style: const pw.TextStyle(fontSize: 11)),
    ],
  );
}

pw.Widget _seccionVb(AppLocalizations l, ResumenVb v) {
  String linea(String nombre, int dias, double? media) {
    if (dias == 0) return l.pdfInfVbSin(nombre);
    final base = l.pdfInfVbCon(nombre, dias);
    final m = media == null ? '' : l.pdfInfVbMedia(media.toStringAsFixed(1));
    return '$base$m';
  }

  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      _tituloSeccion(l.vbTitulo),
      pw.SizedBox(height: 6),
      if (v.vacio)
        _sinRegistros(l)
      else
        for (final t in [
          l.pdfInfVbDias(v.dias),
          linea(l.vbVejiga, v.diasVejiga, v.mediaVejiga),
          linea(l.vbIntestino, v.diasIntestino, v.mediaIntestino),
        ])
          pw.Bullet(text: t, style: const pw.TextStyle(fontSize: 11)),
    ],
  );
}

pw.Widget _seccionPreguntas(AppLocalizations l, List<String> preguntas) {
  return pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      _tituloSeccion(l.pregTitulo),
      pw.SizedBox(height: 6),
      for (final q in preguntas)
        pw.Bullet(text: q, style: const pw.TextStyle(fontSize: 11)),
    ],
  );
}

pw.Widget _aviso(AppLocalizations l) {
  return pw.Container(
    padding: const pw.EdgeInsets.all(10),
    decoration: pw.BoxDecoration(
      color: PdfColors.grey100,
      borderRadius: pw.BorderRadius.circular(6),
    ),
    child: pw.Text(
      l.pdfInfAviso,
      style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey800),
    ),
  );
}

pw.Widget _tituloSeccion(String texto) => pw.Text(
      texto,
      style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold),
    );

pw.Widget _sinRegistros(AppLocalizations l) => pw.Text(
      l.pdfInfSinRegistros,
      style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
    );

final pw.TextStyle _estiloCabecera = pw.TextStyle(
  fontSize: 10,
  fontWeight: pw.FontWeight.bold,
  color: PdfColors.white,
);

final pw.BoxDecoration _decoracionCabecera =
    const pw.BoxDecoration(color: PdfColors.teal700);

String _detallesBrote(AppLocalizations l, Brote b) {
  final partes = <String>[
    if (b.desencadenante) l.pdfInfBrDesencadenante,
    if (b.mayor24h) l.pdfInfBr24h,
    if (b.sintomaNuevo) l.pdfInfBrNuevo,
  ];
  final base = partes.isEmpty ? '—' : partes.join('; ');
  final nota =
      (b.nota != null && b.nota!.trim().isNotEmpty) ? ' · ${b.nota!.trim()}' : '';
  return '$base$nota';
}

/// Media formateada con su etiqueta más cercana, o «sin datos».
String _media(
  AppLocalizations l,
  double? valor,
  int maximo,
  String Function(int) etiqueta,
) {
  if (valor == null) return l.pdfSinDatos;
  return l.pdfInfMedia(valor.toStringAsFixed(1), maximo, etiqueta(valor.round()));
}

/// ISO `YYYY-MM-DD` → `DD/MM/YYYY`.
String _fecha(String iso) {
  final p = iso.split('-');
  if (p.length != 3) return iso;
  return '${p[2]}/${p[1]}/${p[0]}';
}

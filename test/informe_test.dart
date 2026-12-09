import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:pdf/widgets.dart' as pw;

import 'package:diario_em/data/brote.dart';
import 'package:diario_em/data/caida.dart';
import 'package:diario_em/data/checkin.dart';
import 'package:diario_em/data/dolor_mapa.dart';
import 'package:diario_em/data/informe.dart';
import 'package:diario_em/data/medicamento.dart';
import 'package:diario_em/data/mfis5.dart';
import 'package:diario_em/data/pdds.dart';
import 'package:diario_em/data/sintoma_vb.dart';
import 'package:diario_em/data/sueno.dart';
import 'package:diario_em/pdf/informe_pdf.dart';

DatosInforme _ejemplo() => DatosInforme.construir(
      desde: '2026-11-01',
      hasta: '2026-11-30',
      diasPeriodo: 30,
      checkins: const [
        Checkin(fecha: '2026-11-10', animo: 2, fatiga: 1),
        Checkin(fecha: '2026-11-11', animo: 0, fatiga: 3),
      ],
      sintomas: const [
        ResumenSintoma(
            clave: 'calor', etiqueta: 'Sensibilidad al calor', dias: 6, mediaIntensidad: 2.5),
      ],
      brotes: const [
        Brote(
          fecha: '2026-11-20',
          desencadenante: false,
          mayor24h: true,
          sintomaNuevo: true,
          categoria: CategoriaBrote.brote,
          nota: 'pierna izquierda',
        ),
      ],
      medicamentos: const [
        Medicamento(id: 5, nombre: 'Ocrelizumab', tipo: TipoMedicamento.tme),
      ],
      diasTomadoPorMed: const {5: 10},
      suenos: const [
        Sueno(
          fecha: '2026-11-10',
          acostado: '2026-11-10T23:00',
          levantado: '2026-11-11T07:00', // 8 h
          despertares: 1,
        ),
        Sueno(
          fecha: '2026-11-11',
          acostado: '2026-11-11T23:30',
          levantado: '2026-11-12T06:30', // 7 h
          despertares: 0,
        ),
      ],
      mfis: const [
        Mfis5(fecha: '2026-11-05', valores: [1, 1, 1, 1, 1]), // 5
        Mfis5(fecha: '2026-11-25', valores: [2, 2, 2, 2, 2]), // 10 (último)
      ],
      vb: const [
        SintomaVb(fecha: '2026-11-10', vejiga: 2, intestino: 0),
        SintomaVb(fecha: '2026-11-11', vejiga: 1, intestino: 3),
      ],
      pdds: const [
        Pdds(fecha: '2026-11-05', nivel: 2),
        Pdds(fecha: '2026-11-25', nivel: 3), // último
      ],
      caidas: const [
        Caida(fecha: '2026-11-12', lesion: true, circunstancia: 'equilibrio'),
        Caida(fecha: '2026-11-12'),
        Caida(fecha: '2026-11-28', lesion: false, circunstancia: 'tropiezo'),
      ],
      dolor: const [
        RegistroDolor(fecha: '2026-11-10', zona: 'lumbar', intensidad: 2),
        RegistroDolor(fecha: '2026-11-11', zona: 'lumbar', intensidad: 3),
        RegistroDolor(fecha: '2026-11-10', zona: 'mano_izq', intensidad: 1),
      ],
    );

void main() {
  group('promedio', () {
    test('serie vacía es null', () => expect(promedio(const <int>[]), isNull));
    test('media aritmética', () => expect(promedio(const [1, 2, 3]), 2.0));
  });

  group('diasInclusive', () {
    test('mes completo son 30', () {
      expect(diasInclusive('2026-11-01', '2026-11-30'), 30);
    });
    test('mismo día es 1', () {
      expect(diasInclusive('2026-11-05', '2026-11-05'), 1);
    });
    test('orden invertido es 0', () {
      expect(diasInclusive('2026-11-30', '2026-11-01'), 0);
    });
  });

  group('DatosInforme.construir', () {
    test('calcula medias y adherencia', () {
      final d = _ejemplo();
      expect(d.diasConCheckin, 2);
      expect(d.mediaAnimo, 1.0); // (2 + 0) / 2
      expect(d.mediaFatiga, 2.0); // (1 + 3) / 2
      expect(d.adherencia.single.pct, 33); // 10 / 30
      expect(d.adherencia.single.tipo, 'TME');
      expect(d.sueno.noches, 2);
      expect(d.sueno.mediaMinutos, 450); // (480 + 420) / 2 = 7 h 30 min
      expect(d.sueno.mediaDespertares, 0.5); // (1 + 0) / 2
      expect(d.fatiga.cuestionarios, 2);
      expect(d.fatiga.ultimoTotal, 10); // el más reciente (2026-11-25)
      expect(d.fatiga.ultimaFecha, '2026-11-25');
      expect(d.vb.dias, 2);
      expect(d.vb.diasVejiga, 2);
      expect(d.vb.mediaVejiga, 1.5); // (2 + 1) / 2
      expect(d.vb.diasIntestino, 1);
      expect(d.vb.mediaIntestino, 3.0);
      expect(d.pdds.registros, 2);
      expect(d.pdds.ultimoNivel, 3); // el más reciente (2026-11-25)
      expect(d.pdds.ultimaFecha, '2026-11-25');
      expect(d.caidas.total, 3);
      expect(d.caidas.dias, 2); // 11-12 y 11-28
      expect(d.caidas.conLesion, 1);
      expect(d.dolor.dias, 2);
      expect(d.dolor.zonas.first.clave, 'lumbar');
      expect(d.dolor.zonas.first.mediaIntensidad, 2.5);
      expect(d.vacio, isFalse);
    });

    test('sin datos es vacío', () {
      final d = DatosInforme.construir(
        desde: '2026-11-01',
        hasta: '2026-11-30',
        diasPeriodo: 30,
        checkins: const [],
        sintomas: const [],
        brotes: const [],
        medicamentos: const [
          Medicamento(id: 1, nombre: 'X', tipo: TipoMedicamento.tme),
        ],
        diasTomadoPorMed: const {},
      );
      expect(d.mediaAnimo, isNull);
      expect(d.vacio, isTrue);
    });

    test('adherencia con periodo 0 no divide por cero', () {
      const a = ResumenAdherencia(
          nombre: 'X', tipo: 'TME', diasTomado: 3, diasPeriodo: 0);
      expect(a.pct, 0);
    });
  });

  group('ResumenSueno', () {
    test('agrega: media de duración solo de noches completas', () {
      final r = ResumenSueno.construir(const [
        Sueno(
          fecha: '2026-11-10',
          acostado: '2026-11-10T23:00',
          levantado: '2026-11-11T07:00', // 8 h = 480
          despertares: 2,
        ),
        Sueno(fecha: '2026-11-11', despertares: 0), // sin horas
      ]);
      expect(r.noches, 2);
      expect(r.mediaMinutos, 480); // solo la noche completa
      expect(r.mediaDespertares, 1.0); // (2 + 0) / 2
    });

    test('lista vacía: sin noches ni medias', () {
      final r = ResumenSueno.construir(const []);
      expect(r.noches, 0);
      expect(r.vacio, isTrue);
      expect(r.mediaMinutos, isNull);
      expect(r.mediaDespertares, isNull);
    });
  });

  group('formatearMinutos', () {
    test('horas y minutos', () => expect(formatearMinutos(450), '7 h 30 min'));
    test('horas justas', () => expect(formatearMinutos(480), '8 h'));
    test('solo minutos', () => expect(formatearMinutos(45), '45 min'));
  });

  group('ResumenFatiga', () {
    test('toma el último cuestionario del periodo', () {
      final r = ResumenFatiga.construir(const [
        Mfis5(fecha: '2026-11-05', valores: [1, 1, 1, 1, 1]),
        Mfis5(fecha: '2026-11-25', valores: [2, 2, 2, 2, 2]),
      ]);
      expect(r.cuestionarios, 2);
      expect(r.ultimoTotal, 10);
      expect(r.ultimaFecha, '2026-11-25');
    });

    test('lista vacía', () {
      final r = ResumenFatiga.construir(const []);
      expect(r.vacio, isTrue);
      expect(r.ultimoTotal, isNull);
    });
  });

  group('construirInformePdf', () {
    test('produce un PDF no vacío con el autor correcto', () async {
      final bytes = await construirInformePdf(_ejemplo(),
          generado: DateTime(2026, 12, 2));
      expect(bytes.length, greaterThan(1000));
      final texto = String.fromCharCodes(bytes);
      expect(texto.startsWith('%PDF'), isTrue);
      expect(texto.contains('Borja Ahijado Ventura'), isTrue);
    });

    test('incluir preguntas añade contenido al PDF', () async {
      final sin = await construirInformePdf(_ejemplo(),
          generado: DateTime(2026, 12, 2));
      final con = await construirInformePdf(
        _ejemplo(),
        generado: DateTime(2026, 12, 2),
        preguntas: const [
          '¿El cansancio de las tardes es normal?',
          '¿Cambiamos la pauta de inyección?',
        ],
      );
      expect(con.length, greaterThan(sin.length));
      expect(String.fromCharCodes(con).startsWith('%PDF'), isTrue);
    });

    test('quitar un apartado reduce el PDF', () async {
      final completo = await construirInformePdf(_ejemplo(),
          generado: DateTime(2026, 12, 2));
      final sinSintomas = await construirInformePdf(
        _ejemplo(),
        generado: DateTime(2026, 12, 2),
        secciones: const SeccionesInforme(sintomas: false),
      );
      final sinSueno = await construirInformePdf(
        _ejemplo(),
        generado: DateTime(2026, 12, 2),
        secciones: const SeccionesInforme(sueno: false),
      );
      final sinFatiga = await construirInformePdf(
        _ejemplo(),
        generado: DateTime(2026, 12, 2),
        secciones: const SeccionesInforme(fatiga: false),
      );
      final sinVb = await construirInformePdf(
        _ejemplo(),
        generado: DateTime(2026, 12, 2),
        secciones: const SeccionesInforme(vb: false),
      );
      final sinPdds = await construirInformePdf(
        _ejemplo(),
        generado: DateTime(2026, 12, 2),
        secciones: const SeccionesInforme(pdds: false),
      );
      final sinCaidas = await construirInformePdf(
        _ejemplo(),
        generado: DateTime(2026, 12, 2),
        secciones: const SeccionesInforme(caidas: false),
      );
      final sinDolor = await construirInformePdf(
        _ejemplo(),
        generado: DateTime(2026, 12, 2),
        secciones: const SeccionesInforme(dolor: false),
      );
      expect(sinSintomas.length, lessThan(completo.length));
      expect(sinSueno.length, lessThan(completo.length));
      expect(sinFatiga.length, lessThan(completo.length));
      expect(sinVb.length, lessThan(completo.length));
      expect(sinPdds.length, lessThan(completo.length));
      expect(sinCaidas.length, lessThan(completo.length));
      expect(sinDolor.length, lessThan(completo.length));
    });

    test('nombre de archivo con el periodo', () {
      expect(
        nombreArchivoInforme(_ejemplo()),
        'diario-em-informe-2026-11-01_a_2026-11-30.pdf',
      );
    });

    test('con la fuente embebida incrusta el programa de fuente (acentos)',
        () async {
      // La fuente integrada no dibuja acentos; con Roboto embebida sí. Se
      // comprueba que el PDF lleva el programa de fuente TrueType incrustado.
      final datos = pw.Font.ttf(
        (await File('assets/fonts/Roboto-Regular.ttf').readAsBytes())
            .buffer
            .asByteData(),
      );
      final boldData = pw.Font.ttf(
        (await File('assets/fonts/Roboto-Bold.ttf').readAsBytes())
            .buffer
            .asByteData(),
      );
      final tema = pw.ThemeData.withFont(base: datos, bold: boldData);
      final bytes = await construirInformePdf(_ejemplo(), tema: tema);
      // El programa TrueType embebido se referencia con FontFile2.
      expect(String.fromCharCodes(bytes).contains('FontFile2'), isTrue);
    });
  });
}

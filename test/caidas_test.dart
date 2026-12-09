import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:diario_em/data/backup.dart';
import 'package:diario_em/data/caida.dart';
import 'package:diario_em/data/db.dart';
import 'package:diario_em/data/informe.dart';
import 'package:diario_em/pdf/informe_pdf.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  Future<AppDb> nuevaDb() =>
      AppDb.abrirCon(databaseFactoryFfi, inMemoryDatabasePath);

  group('Caida', () {
    test('etiqueta de la circunstancia, con fallback', () {
      expect(const Caida(fecha: '2026-12-01', circunstancia: 'tropiezo')
          .etiquetaCausa, 'Tropiezo con un obstáculo');
      expect(const Caida(fecha: '2026-12-01').etiquetaCausa, 'Sin especificar');
    });
  });

  group('persistencia', () {
    test('guardar (nuevo y edición), listar y eliminar', () async {
      final db = await nuevaDb();
      final id = await db.guardarCaida(const Caida(
        fecha: '2026-12-01',
        lesion: true,
        circunstancia: 'equilibrio',
        nota: 'en la ducha',
      ));
      var lista = await db.caidas();
      expect(lista.length, 1);
      expect(lista.single.lesion, isTrue);
      expect(lista.single.circunstancia, 'equilibrio');

      // Edición por id.
      await db.guardarCaida(Caida(id: id, fecha: '2026-12-01', lesion: false));
      lista = await db.caidas();
      expect(lista.length, 1);
      expect(lista.single.lesion, isFalse);

      await db.eliminarCaida(id);
      expect((await db.caidas()), isEmpty);
      await db.cerrar();
    });

    test('varias el mismo día; rango filtra por fecha', () async {
      final db = await nuevaDb();
      await db.guardarCaida(const Caida(fecha: '2026-12-01'));
      await db.guardarCaida(const Caida(fecha: '2026-12-01', lesion: true));
      await db.guardarCaida(const Caida(fecha: '2026-10-01'));
      expect((await db.caidas()).length, 3);
      final rango = await db.caidasEntre('2026-12-01', '2026-12-31');
      expect(rango.length, 2);
      await db.cerrar();
    });

    test('entra en la copia de seguridad', () async {
      final a = await nuevaDb();
      await a.guardarCaida(
          const Caida(fecha: '2026-12-01', lesion: true, nota: 'x'));
      final json = await exportarBackupJson(a);
      await a.cerrar();

      final b = await nuevaDb();
      await importarBackupJson(b, json);
      final lista = await b.caidas();
      expect(lista.single.lesion, isTrue);
      expect(lista.single.nota, 'x');
      await b.cerrar();
    });

    test('borrarTodo también borra las caídas', () async {
      final db = await nuevaDb();
      await db.guardarCaida(const Caida(fecha: '2026-12-01'));
      await db.borrarTodo();
      expect((await db.caidas()), isEmpty);
      await db.cerrar();
    });
  });

  group('ResumenCaidas', () {
    test('cuenta total, días distintos y lesiones', () {
      final r = ResumenCaidas.construir(const [
        Caida(fecha: '2026-12-01', lesion: true),
        Caida(fecha: '2026-12-01'),
        Caida(fecha: '2026-11-20', lesion: true),
      ]);
      expect(r.total, 3);
      expect(r.dias, 2);
      expect(r.conLesion, 2);
      expect(r.vacio, isFalse);
    });

    test('lista vacía', () {
      final r = ResumenCaidas.construir(const []);
      expect(r.vacio, isTrue);
      expect(r.total, 0);
    });
  });

  group('sección Caídas en el informe', () {
    DatosInforme ejemplo({List<Caida> caidas = const []}) =>
        DatosInforme.construir(
          desde: '2026-11-01',
          hasta: '2026-11-30',
          diasPeriodo: 30,
          checkins: const [],
          sintomas: const [],
          brotes: const [],
          medicamentos: const [],
          diasTomadoPorMed: const {},
          caidas: caidas,
        );

    test('con caídas el informe no está vacío', () {
      final d = ejemplo(caidas: const [Caida(fecha: '2026-11-10')]);
      expect(d.vacio, isFalse);
      expect(d.caidas.total, 1);
    });

    test('quitar el apartado Caídas reduce el PDF', () async {
      final d = ejemplo(
          caidas: const [Caida(fecha: '2026-11-10', lesion: true)]);
      final completo =
          await construirInformePdf(d, generado: DateTime(2026, 12, 6));
      final sinCaidas = await construirInformePdf(
        d,
        generado: DateTime(2026, 12, 6),
        secciones: const SeccionesInforme(caidas: false),
      );
      expect(sinCaidas.length, lessThan(completo.length));
    });
  });
}

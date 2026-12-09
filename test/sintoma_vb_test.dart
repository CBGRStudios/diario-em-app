import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:diario_em/data/backup.dart';
import 'package:diario_em/data/db.dart';
import 'package:diario_em/data/informe.dart';
import 'package:diario_em/data/sintoma_vb.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  Future<AppDb> nuevaDb() =>
      AppDb.abrirCon(databaseFactoryFfi, inMemoryDatabasePath);

  group('SintomaVb', () {
    test('vacío cuando no hay molestias ni nota', () {
      expect(const SintomaVb(fecha: '2026-12-01').vacio, isTrue);
      expect(
          const SintomaVb(fecha: '2026-12-01', vejiga: 1).vacio, isFalse);
      expect(
          const SintomaVb(fecha: '2026-12-01', nota: 'algo').vacio, isFalse);
      expect(const SintomaVb(fecha: '2026-12-01', nota: '  ').vacio, isTrue);
    });

    test('la escala tiene 4 niveles (0..3)', () {
      expect(escalaVb.length, 4);
      expect(maxVb, 3);
    });
  });

  group('persistencia', () {
    test('guardar, leer, listar descendente y eliminar', () async {
      final db = await nuevaDb();
      await db.guardarSintomaVb(
          const SintomaVb(fecha: '2026-12-01', vejiga: 2, intestino: 1));
      await db.guardarSintomaVb(
          const SintomaVb(fecha: '2026-12-10', vejiga: 0, intestino: 3));

      final uno = await db.sintomaVbDe('2026-12-01');
      expect(uno?.vejiga, 2);
      expect(uno?.intestino, 1);

      final lista = await db.sintomasVb();
      expect(lista.map((r) => r.fecha).toList(), ['2026-12-10', '2026-12-01']);

      await db.eliminarSintomaVb('2026-12-01');
      expect((await db.sintomasVb()).length, 1);
      await db.cerrar();
    });

    test('guardar un registro vacío lo borra (no guarda ruido)', () async {
      final db = await nuevaDb();
      await db.guardarSintomaVb(
          const SintomaVb(fecha: '2026-12-01', vejiga: 2));
      await db.guardarSintomaVb(const SintomaVb(fecha: '2026-12-01'));
      expect(await db.sintomaVbDe('2026-12-01'), isNull);
      await db.cerrar();
    });

    test('guardar reemplaza el del mismo día', () async {
      final db = await nuevaDb();
      await db.guardarSintomaVb(
          const SintomaVb(fecha: '2026-12-01', vejiga: 1));
      await db.guardarSintomaVb(
          const SintomaVb(fecha: '2026-12-01', vejiga: 3, nota: 'peor'));
      final lista = await db.sintomasVb();
      expect(lista.length, 1);
      expect(lista.single.vejiga, 3);
      expect(lista.single.nota, 'peor');
      await db.cerrar();
    });

    test('sintomasVbEntre filtra por rango, de antiguo a reciente', () async {
      final db = await nuevaDb();
      await db.guardarSintomaVb(
          const SintomaVb(fecha: '2026-10-01', vejiga: 1));
      await db.guardarSintomaVb(
          const SintomaVb(fecha: '2026-11-15', vejiga: 2));
      await db.guardarSintomaVb(
          const SintomaVb(fecha: '2026-12-20', vejiga: 3));
      final enRango = await db.sintomasVbEntre('2026-11-01', '2026-11-30');
      expect(enRango.map((r) => r.fecha).toList(), ['2026-11-15']);
      await db.cerrar();
    });

    test('entra en la copia de seguridad', () async {
      final a = await nuevaDb();
      await a.guardarSintomaVb(
          const SintomaVb(fecha: '2026-12-01', vejiga: 2, intestino: 1, nota: 'x'));
      final json = await exportarBackupJson(a);
      await a.cerrar();

      final b = await nuevaDb();
      await importarBackupJson(b, json);
      final r = await b.sintomaVbDe('2026-12-01');
      expect(r?.vejiga, 2);
      expect(r?.intestino, 1);
      expect(r?.nota, 'x');
      await b.cerrar();
    });

    test('borrarTodo también borra vejiga/intestino', () async {
      final db = await nuevaDb();
      await db.guardarSintomaVb(
          const SintomaVb(fecha: '2026-12-01', vejiga: 1));
      await db.borrarTodo();
      expect(await db.sintomasVb(), isEmpty);
      await db.cerrar();
    });
  });

  group('ResumenVb.construir', () {
    test('cuenta días y promedia solo los días con molestia', () {
      final r = ResumenVb.construir(const [
        SintomaVb(fecha: '2026-11-01', vejiga: 2, intestino: 0),
        SintomaVb(fecha: '2026-11-02', vejiga: 0, intestino: 3),
        SintomaVb(fecha: '2026-11-03', vejiga: 1, intestino: 0),
      ]);
      expect(r.dias, 3);
      expect(r.diasVejiga, 2);
      expect(r.mediaVejiga, 1.5); // (2 + 1) / 2
      expect(r.diasIntestino, 1);
      expect(r.mediaIntestino, 3.0);
      expect(r.vacio, isFalse);
    });

    test('lista vacía es un resumen vacío', () {
      final r = ResumenVb.construir(const []);
      expect(r.vacio, isTrue);
      expect(r.mediaVejiga, isNull);
      expect(r.mediaIntestino, isNull);
    });
  });
}

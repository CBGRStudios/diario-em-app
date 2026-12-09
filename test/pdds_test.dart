import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:diario_em/data/backup.dart';
import 'package:diario_em/data/db.dart';
import 'package:diario_em/data/informe.dart';
import 'package:diario_em/data/pdds.dart';
import 'package:diario_em/pdf/informe_pdf.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  Future<AppDb> nuevaDb() =>
      AppDb.abrirCon(databaseFactoryFfi, inMemoryDatabasePath);

  group('Pdds', () {
    test('etiqueta por nivel, protegida de rango', () {
      expect(const Pdds(fecha: '2026-12-01', nivel: 0).etiqueta, 'Normal');
      expect(const Pdds(fecha: '2026-12-01', nivel: 8).etiqueta, 'Encamado');
    });

    test('toMap deja la nota vacía en null', () {
      expect(const Pdds(fecha: '2026-12-01', nivel: 3, nota: '  ').toMap()['nota'],
          isNull);
      expect(
          const Pdds(fecha: '2026-12-01', nivel: 3, nota: ' peor ')
              .toMap()['nota'],
          'peor');
    });
  });

  group('persistencia', () {
    test('guardar, leer y reemplazar por fecha', () async {
      final db = await nuevaDb();
      await db.guardarPdds(const Pdds(fecha: '2026-12-01', nivel: 2));
      expect((await db.pddsDe('2026-12-01'))!.nivel, 2);

      // Mismo día: reemplaza.
      await db.guardarPdds(const Pdds(fecha: '2026-12-01', nivel: 4));
      expect((await db.pddsDe('2026-12-01'))!.nivel, 4);
      expect((await db.listaPdds()).length, 1);
      await db.cerrar();
    });

    test('lista por fecha descendente; rango ascendente', () async {
      final db = await nuevaDb();
      await db.guardarPdds(const Pdds(fecha: '2026-11-01', nivel: 1));
      await db.guardarPdds(const Pdds(fecha: '2026-12-01', nivel: 3));
      expect((await db.listaPdds()).first.fecha, '2026-12-01');
      final rango = await db.pddsEntre('2026-11-01', '2026-11-30');
      expect(rango.length, 1);
      expect(rango.single.nivel, 1);
      await db.cerrar();
    });

    test('eliminar', () async {
      final db = await nuevaDb();
      await db.guardarPdds(const Pdds(fecha: '2026-12-01', nivel: 2));
      await db.eliminarPdds('2026-12-01');
      expect(await db.pddsDe('2026-12-01'), isNull);
      await db.cerrar();
    });

    test('entra en la copia de seguridad', () async {
      final a = await nuevaDb();
      await a.guardarPdds(const Pdds(fecha: '2026-12-01', nivel: 5, nota: 'x'));
      final json = await exportarBackupJson(a);
      await a.cerrar();

      final b = await nuevaDb();
      await importarBackupJson(b, json);
      final p = await b.pddsDe('2026-12-01');
      expect(p!.nivel, 5);
      expect(p.nota, 'x');
      await b.cerrar();
    });

    test('borrarTodo también borra el PDDS', () async {
      final db = await nuevaDb();
      await db.guardarPdds(const Pdds(fecha: '2026-12-01', nivel: 2));
      await db.borrarTodo();
      expect(await db.pddsDe('2026-12-01'), isNull);
      await db.cerrar();
    });
  });

  group('ResumenPdds', () {
    test('toma el último registro del periodo', () {
      final r = ResumenPdds.construir(const [
        Pdds(fecha: '2026-11-05', nivel: 1),
        Pdds(fecha: '2026-11-25', nivel: 3),
      ]);
      expect(r.registros, 2);
      expect(r.ultimoNivel, 3);
      expect(r.ultimaEtiqueta, 'Dificultad para caminar');
      expect(r.ultimaFecha, '2026-11-25');
    });

    test('lista vacía', () {
      final r = ResumenPdds.construir(const []);
      expect(r.vacio, isTrue);
      expect(r.ultimoNivel, isNull);
    });
  });

  group('sección PDDS en el informe', () {
    DatosInforme ejemplo({List<Pdds> pdds = const []}) =>
        DatosInforme.construir(
          desde: '2026-11-01',
          hasta: '2026-11-30',
          diasPeriodo: 30,
          checkins: const [],
          sintomas: const [],
          brotes: const [],
          medicamentos: const [],
          diasTomadoPorMed: const {},
          pdds: pdds,
        );

    test('con PDDS el informe no está vacío', () {
      final d = ejemplo(pdds: const [Pdds(fecha: '2026-11-10', nivel: 3)]);
      expect(d.vacio, isFalse);
      expect(d.pdds.ultimoNivel, 3);
    });

    test('quitar el apartado PDDS reduce el PDF', () async {
      final d = ejemplo(pdds: const [Pdds(fecha: '2026-11-10', nivel: 3)]);
      final completo =
          await construirInformePdf(d, generado: DateTime(2026, 12, 5));
      final sinPdds = await construirInformePdf(
        d,
        generado: DateTime(2026, 12, 5),
        secciones: const SeccionesInforme(pdds: false),
      );
      expect(sinPdds.length, lessThan(completo.length));
    });
  });
}

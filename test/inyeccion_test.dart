import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:diario_em/data/backup.dart';
import 'package:diario_em/data/db.dart';
import 'package:diario_em/data/inyeccion.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  Future<AppDb> nuevaDb() =>
      AppDb.abrirCon(databaseFactoryFfi, inMemoryDatabasePath);

  group('siguienteSitio', () {
    test('sin historial sugiere la primera zona', () {
      expect(siguienteSitio(const []), sitiosInyeccion.first);
    });

    test('tras usar una zona sugiere otra sin usar (por orden)', () {
      final s = siguienteSitio([
        Inyeccion(fecha: '2026-12-01', sitio: sitiosInyeccion.first),
      ]);
      expect(s, sitiosInyeccion[1]);
    });

    test('prioriza una zona nunca usada', () {
      final s = siguienteSitio(const [
        Inyeccion(fecha: '2026-12-03', sitio: 'A'),
        Inyeccion(fecha: '2026-12-02', sitio: 'B'),
      ], ['A', 'B', 'C']);
      expect(s, 'C');
    });

    test('con todas usadas, sugiere la de uso más antiguo', () {
      final s = siguienteSitio(const [
        Inyeccion(fecha: '2026-12-03', sitio: 'A'),
        Inyeccion(fecha: '2026-12-01', sitio: 'B'), // la más antigua
        Inyeccion(fecha: '2026-12-02', sitio: 'C'),
      ], ['A', 'B', 'C']);
      expect(s, 'B');
    });

    test('usa el último uso de cada zona, no el primero', () {
      final s = siguienteSitio(const [
        Inyeccion(fecha: '2026-12-01', sitio: 'A'),
        Inyeccion(fecha: '2026-12-05', sitio: 'A'), // A reciente
        Inyeccion(fecha: '2026-12-02', sitio: 'B'), // B es la más antigua
      ], ['A', 'B']);
      expect(s, 'B');
    });
  });

  group('DB inyecciones', () {
    test('guardar, listar descendente y eliminar', () async {
      final db = await nuevaDb();
      await db.guardarInyeccion(
          const Inyeccion(fecha: '2026-12-01', sitio: 'Muslo izquierdo'));
      final id = await db.guardarInyeccion(
          const Inyeccion(fecha: '2026-12-03', sitio: 'Abdomen derecho'));
      await db.guardarInyeccion(
          const Inyeccion(fecha: '2026-12-02', sitio: 'Brazo izquierdo'));

      final lista = await db.inyecciones();
      expect(lista.map((i) => i.fecha).toList(),
          ['2026-12-03', '2026-12-02', '2026-12-01']);

      await db.eliminarInyeccion(id);
      expect((await db.inyecciones()).length, 2);
      await db.cerrar();
    });

    test('actualizar conserva el id', () async {
      final db = await nuevaDb();
      final id = await db.guardarInyeccion(
          const Inyeccion(fecha: '2026-12-01', sitio: 'Muslo izquierdo'));
      await db.guardarInyeccion(Inyeccion(
          id: id, fecha: '2026-12-01', sitio: 'Muslo derecho', nota: 'ok'));
      final lista = await db.inyecciones();
      expect(lista.length, 1);
      expect(lista.single.sitio, 'Muslo derecho');
      expect(lista.single.nota, 'ok');
      await db.cerrar();
    });

    test('las inyecciones entran en la copia de seguridad', () async {
      final a = await nuevaDb();
      await a.guardarInyeccion(
          const Inyeccion(fecha: '2026-12-01', sitio: 'Abdomen izquierdo'));
      final json = await exportarBackupJson(a);
      await a.cerrar();

      final b = await nuevaDb();
      await importarBackupJson(b, json);
      expect((await b.inyecciones()).single.sitio, 'Abdomen izquierdo');
      await b.cerrar();
    });

    test('borrarTodo también borra las inyecciones', () async {
      final db = await nuevaDb();
      await db.guardarInyeccion(
          const Inyeccion(fecha: '2026-12-01', sitio: 'Muslo izquierdo'));
      await db.borrarTodo();
      expect(await db.inyecciones(), isEmpty);
      await db.cerrar();
    });
  });
}

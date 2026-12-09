import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:diario_em/data/backup.dart';
import 'package:diario_em/data/db.dart';
import 'package:diario_em/data/mfis5.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  Future<AppDb> nuevaDb() =>
      AppDb.abrirCon(databaseFactoryFfi, inMemoryDatabasePath);

  test('el total es la suma de los 5 ítems (0..20)', () {
    expect(const Mfis5(fecha: '2026-12-01', valores: [1, 0, 2, 1, 0]).total, 4);
    expect(
        const Mfis5(fecha: '2026-12-01', valores: [4, 4, 4, 4, 4]).total, 20);
    expect(const Mfis5(fecha: '2026-12-01', valores: [0, 0, 0, 0, 0]).total, 0);
  });

  test('tiene 5 ítems y 5 respuestas definidas', () {
    expect(mfis5Items.length, 5);
    expect(mfis5Respuestas.length, 5);
  });

  test('guardar, leer, listar descendente y eliminar', () async {
    final db = await nuevaDb();
    await db.guardarMfis(
        const Mfis5(fecha: '2026-12-01', valores: [1, 1, 1, 1, 1]));
    await db.guardarMfis(
        const Mfis5(fecha: '2026-12-10', valores: [2, 2, 2, 2, 2]));

    final uno = await db.mfisDe('2026-12-01');
    expect(uno?.total, 5);

    final lista = await db.listaMfis();
    expect(lista.map((m) => m.fecha).toList(), ['2026-12-10', '2026-12-01']);

    await db.eliminarMfis('2026-12-01');
    expect((await db.listaMfis()).length, 1);
    await db.cerrar();
  });

  test('guardar reemplaza el del mismo día', () async {
    final db = await nuevaDb();
    await db.guardarMfis(
        const Mfis5(fecha: '2026-12-01', valores: [0, 0, 0, 0, 0]));
    await db.guardarMfis(
        const Mfis5(fecha: '2026-12-01', valores: [3, 3, 3, 3, 3]));
    final lista = await db.listaMfis();
    expect(lista.length, 1);
    expect(lista.single.total, 15);
    await db.cerrar();
  });

  test('mfisEntre filtra por rango, de antiguo a reciente', () async {
    final db = await nuevaDb();
    await db.guardarMfis(
        const Mfis5(fecha: '2026-10-01', valores: [1, 1, 1, 1, 1]));
    await db.guardarMfis(
        const Mfis5(fecha: '2026-11-15', valores: [2, 2, 2, 2, 2]));
    await db.guardarMfis(
        const Mfis5(fecha: '2026-12-20', valores: [3, 3, 3, 3, 3]));
    final enRango = await db.mfisEntre('2026-11-01', '2026-11-30');
    expect(enRango.map((m) => m.fecha).toList(), ['2026-11-15']);
    await db.cerrar();
  });

  test('el MFIS-5 entra en la copia de seguridad', () async {
    final a = await nuevaDb();
    await a.guardarMfis(
        const Mfis5(fecha: '2026-12-01', valores: [2, 1, 3, 2, 1]));
    final json = await exportarBackupJson(a);
    await a.cerrar();

    final b = await nuevaDb();
    await importarBackupJson(b, json);
    final m = await b.mfisDe('2026-12-01');
    expect(m?.valores, [2, 1, 3, 2, 1]);
    expect(m?.total, 9);
    await b.cerrar();
  });

  test('borrarTodo también borra el MFIS-5', () async {
    final db = await nuevaDb();
    await db.guardarMfis(
        const Mfis5(fecha: '2026-12-01', valores: [1, 1, 1, 1, 1]));
    await db.borrarTodo();
    expect(await db.listaMfis(), isEmpty);
    await db.cerrar();
  });
}

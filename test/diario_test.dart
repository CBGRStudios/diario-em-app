import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:diario_em/data/backup.dart';
import 'package:diario_em/data/db.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  Future<AppDb> nuevaDb() =>
      AppDb.abrirCon(databaseFactoryFfi, inMemoryDatabasePath);

  test('guardar, leer y listar entradas por fecha descendente', () async {
    final db = await nuevaDb();
    await db.guardarEntradaDiario('2026-12-01', 'Primer día');
    await db.guardarEntradaDiario('2026-12-03', 'Tercer día');
    await db.guardarEntradaDiario('2026-12-02', 'Segundo día');

    final hoy = await db.entradaDiarioDe('2026-12-02');
    expect(hoy?.texto, 'Segundo día');

    final todas = await db.entradasDiario();
    expect(todas.map((e) => e.fecha).toList(),
        ['2026-12-03', '2026-12-02', '2026-12-01']);
    await db.cerrar();
  });

  test('guardar reemplaza la entrada del mismo día', () async {
    final db = await nuevaDb();
    await db.guardarEntradaDiario('2026-12-01', 'Versión 1');
    await db.guardarEntradaDiario('2026-12-01', 'Versión 2');
    final todas = await db.entradasDiario();
    expect(todas.length, 1);
    expect(todas.single.texto, 'Versión 2');
    await db.cerrar();
  });

  test('el texto se recorta y uno vacío no se guarda / borra el existente',
      () async {
    final db = await nuevaDb();
    await db.guardarEntradaDiario('2026-12-01', '   con espacios   ');
    expect((await db.entradaDiarioDe('2026-12-01'))?.texto, 'con espacios');

    // Guardar en blanco borra la entrada (no guardamos notas vacías).
    await db.guardarEntradaDiario('2026-12-01', '   ');
    expect(await db.entradaDiarioDe('2026-12-01'), isNull);

    // Y un día sin nada no crea fila.
    await db.guardarEntradaDiario('2026-12-02', '');
    expect(await db.entradasDiario(), isEmpty);
    await db.cerrar();
  });

  test('eliminar una entrada', () async {
    final db = await nuevaDb();
    await db.guardarEntradaDiario('2026-12-01', 'algo');
    await db.eliminarEntradaDiario('2026-12-01');
    expect(await db.entradasDiario(), isEmpty);
    await db.cerrar();
  });

  test('las entradas del diario entran en la copia de seguridad', () async {
    final a = await nuevaDb();
    await a.guardarEntradaDiario('2026-12-01', 'Día tranquilo');
    final json = await exportarBackupJson(a);
    await a.cerrar();

    final b = await nuevaDb();
    await importarBackupJson(b, json);
    expect((await b.entradaDiarioDe('2026-12-01'))?.texto, 'Día tranquilo');
    await b.cerrar();
  });

  test('borrarTodo también borra el diario', () async {
    final db = await nuevaDb();
    await db.guardarEntradaDiario('2026-12-01', 'algo');
    await db.borrarTodo();
    expect(await db.entradasDiario(), isEmpty);
    await db.cerrar();
  });
}

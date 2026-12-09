import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:diario_em/data/backup.dart';
import 'package:diario_em/data/cita.dart';
import 'package:diario_em/data/db.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  Future<AppDb> nuevaDb() =>
      AppDb.abrirCon(databaseFactoryFfi, inMemoryDatabasePath);

  test('isoDe formatea la fecha-hora local a minutos', () {
    expect(
      Cita.isoDe(DateTime(2026, 3, 5, 9, 7)),
      '2026-03-05T09:07',
    );
  });

  test('guardar, listar ordenado y leer por id', () async {
    final db = await nuevaDb();
    await db.guardarCita(Cita(cuando: '2026-12-20T10:30', titulo: 'Neurología'));
    final idRehab = await db.guardarCita(
      Cita(cuando: '2026-12-05T08:00', titulo: 'Rehabilitación', lugar: 'Hospital'),
    );
    await db.guardarCita(Cita(cuando: '2026-12-31T12:00', titulo: 'Analítica'));

    final citas = await db.citas();
    expect(citas.map((c) => c.titulo).toList(),
        ['Rehabilitación', 'Neurología', 'Analítica']);

    final rehab = await db.citaPorId(idRehab);
    expect(rehab?.titulo, 'Rehabilitación');
    expect(rehab?.lugar, 'Hospital');
    expect(rehab?.sincronizada, isFalse);
    await db.cerrar();
  });

  test('actualizar una cita conserva su id', () async {
    final db = await nuevaDb();
    final id = await db.guardarCita(Cita(cuando: '2026-12-10T09:00', titulo: 'Cita'));
    final guardada = (await db.citaPorId(id))!;
    await db.guardarCita(guardada.copiarCon(
      titulo: 'Cita cambiada',
      eventoId: 'ev1',
      calendarioId: 'cal1',
    ));
    final citas = await db.citas();
    expect(citas.length, 1);
    expect(citas.first.titulo, 'Cita cambiada');
    expect(citas.first.sincronizada, isTrue);
    expect(citas.first.calendarioId, 'cal1');
    await db.cerrar();
  });

  test('eliminar una cita', () async {
    final db = await nuevaDb();
    final id = await db.guardarCita(Cita(cuando: '2026-12-10T09:00', titulo: 'X'));
    await db.eliminarCita(id);
    expect(await db.citas(), isEmpty);
    await db.cerrar();
  });

  test('las citas entran en la copia de seguridad', () async {
    final a = await nuevaDb();
    await a.guardarCita(
      Cita(cuando: '2026-12-20T10:30', titulo: 'Neurología', nota: 'informes'),
    );
    final json = await exportarBackupJson(a);
    await a.cerrar();

    final b = await nuevaDb();
    await importarBackupJson(b, json);
    final citas = await b.citas();
    expect(citas.length, 1);
    expect(citas.first.titulo, 'Neurología');
    expect(citas.first.nota, 'informes');
    await b.cerrar();
  });

  test('borrarTodo también borra las citas', () async {
    final db = await nuevaDb();
    await db.guardarCita(Cita(cuando: '2026-12-20T10:30', titulo: 'Neurología'));
    await db.borrarTodo();
    expect(await db.citas(), isEmpty);
    await db.cerrar();
  });
}

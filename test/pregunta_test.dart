import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:diario_em/data/backup.dart';
import 'package:diario_em/data/db.dart';
import 'package:diario_em/data/pregunta.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  Future<AppDb> nuevaDb() =>
      AppDb.abrirCon(databaseFactoryFfi, inMemoryDatabasePath);

  test('guardar y listar: las pendientes van antes que las resueltas', () async {
    final db = await nuevaDb();
    final id1 = await db.guardarPregunta(
      const Pregunta(texto: 'Vieja pendiente', creada: '2026-11-01'),
    );
    final idResuelta = await db.guardarPregunta(
      const Pregunta(texto: 'Resuelta', creada: '2026-12-01'),
    );
    await db.guardarPregunta(
      const Pregunta(texto: 'Nueva pendiente', creada: '2026-12-02'),
    );
    await db.marcarPreguntaResuelta(idResuelta, true, fecha: '2026-12-02');

    final todas = await db.preguntas();
    // Pendientes primero (más reciente arriba), luego las resueltas.
    expect(todas.map((p) => p.texto).toList(),
        ['Nueva pendiente', 'Vieja pendiente', 'Resuelta']);
    expect(todas.last.resuelta, isTrue);
    expect(todas.last.resueltaEn, '2026-12-02');

    final pend = await db.preguntasPendientes();
    expect(pend.map((p) => p.id).toList(), [
      todas.firstWhere((p) => p.texto == 'Nueva pendiente').id,
      id1,
    ]);
    await db.cerrar();
  });

  test('desmarcar una pregunta borra la fecha de resuelta', () async {
    final db = await nuevaDb();
    final id = await db.guardarPregunta(
      const Pregunta(texto: 'Duda', creada: '2026-12-01'),
    );
    await db.marcarPreguntaResuelta(id, true, fecha: '2026-12-02');
    await db.marcarPreguntaResuelta(id, false);
    final p = (await db.preguntas()).single;
    expect(p.resuelta, isFalse);
    expect(p.resueltaEn, isNull);
    await db.cerrar();
  });

  test('editar el texto conserva id y estado', () async {
    final db = await nuevaDb();
    final id = await db.guardarPregunta(
      const Pregunta(texto: 'Original', creada: '2026-12-01'),
    );
    await db.marcarPreguntaResuelta(id, true, fecha: '2026-12-02');
    final guardada = (await db.preguntas()).single;
    await db.guardarPregunta(guardada.copiarCon(texto: 'Editada'));
    final p = (await db.preguntas()).single;
    expect(p.id, id);
    expect(p.texto, 'Editada');
    expect(p.resuelta, isTrue);
    expect(p.resueltaEn, '2026-12-02');
    await db.cerrar();
  });

  test('copiarCon a pendiente limpia la fecha de resuelta', () {
    const p = Pregunta(
      texto: 'x',
      creada: '2026-12-01',
      resuelta: true,
      resueltaEn: '2026-12-02',
    );
    final sinResolver = p.copiarCon(resuelta: false);
    expect(sinResolver.resueltaEn, isNull);
  });

  test('eliminar una pregunta', () async {
    final db = await nuevaDb();
    final id = await db.guardarPregunta(
      const Pregunta(texto: 'x', creada: '2026-12-01'),
    );
    await db.eliminarPregunta(id);
    expect(await db.preguntas(), isEmpty);
    await db.cerrar();
  });

  test('las preguntas entran en la copia de seguridad', () async {
    final a = await nuevaDb();
    final id = await a.guardarPregunta(
      const Pregunta(texto: '¿Cambio de tratamiento?', creada: '2026-12-01'),
    );
    await a.marcarPreguntaResuelta(id, true, fecha: '2026-12-02');
    final json = await exportarBackupJson(a);
    await a.cerrar();

    final b = await nuevaDb();
    await importarBackupJson(b, json);
    final p = (await b.preguntas()).single;
    expect(p.texto, '¿Cambio de tratamiento?');
    expect(p.resuelta, isTrue);
    expect(p.resueltaEn, '2026-12-02');
    await b.cerrar();
  });

  test('borrarTodo también borra las preguntas', () async {
    final db = await nuevaDb();
    await db.guardarPregunta(const Pregunta(texto: 'x', creada: '2026-12-01'));
    await db.borrarTodo();
    expect(await db.preguntas(), isEmpty);
    await db.cerrar();
  });
}

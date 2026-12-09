import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:diario_em/data/backup.dart';
import 'package:diario_em/data/checkin.dart';
import 'package:diario_em/data/contacto.dart';
import 'package:diario_em/data/db.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  Future<AppDb> nuevaDb() =>
      AppDb.abrirCon(databaseFactoryFfi, inMemoryDatabasePath);

  test('exportar y restaurar conserva los datos', () async {
    final a = await nuevaDb();
    await a.guardarCheckin(
      const Checkin(fecha: '2026-12-01', animo: 2, fatiga: 1, nota: 'hola'),
    );
    await a.guardarSintomas('2026-12-01', {'calor': 2, 'temblor': 1});
    await a.guardarContacto(const Contacto(nombre: 'Dra. X', telefono: '600'));
    await a.guardarAjuste('tema', 'oscuro');

    final json = await exportarBackupJson(a);
    await a.cerrar();

    // Restaurar en una base nueva y comprobar que todo está.
    final b = await nuevaDb();
    await importarBackupJson(b, json);

    final checkin = await b.checkinDe('2026-12-01');
    expect(checkin?.animo, 2);
    expect(checkin?.nota, 'hola');
    final sintomas = await b.sintomasDe('2026-12-01');
    expect(sintomas['calor'], 2);
    expect(sintomas['temblor'], 1);
    final contactos = await b.contactos();
    expect(contactos.length, 1);
    expect(contactos.first.nombre, 'Dra. X');
    expect(await b.leerAjuste('tema'), 'oscuro');
    await b.cerrar();
  });

  test('restaurar reemplaza los datos anteriores', () async {
    final a = await nuevaDb();
    await a.guardarCheckin(
      const Checkin(fecha: '2026-11-01', animo: 0, fatiga: 0),
    );
    final jsonVacioDeNov = await exportarBackupJson(a);
    await a.cerrar();

    final b = await nuevaDb();
    await b.guardarCheckin(
      const Checkin(fecha: '2026-10-10', animo: 1, fatiga: 1),
    );
    await importarBackupJson(b, jsonVacioDeNov);
    // El check-in de octubre ya no está; el de noviembre sí.
    expect(await b.checkinDe('2026-10-10'), isNull);
    expect((await b.checkinDe('2026-11-01'))?.animo, 0);
    await b.cerrar();
  });

  test('rechaza un archivo que no es una copia de Diario EM', () async {
    final b = await nuevaDb();
    expect(
      () => importarBackupJson(b, '{"app":"otra_cosa","datos":{}}'),
      throwsA(isA<BackupInvalido>()),
    );
    expect(
      () => importarBackupJson(b, 'esto no es json'),
      throwsA(isA<BackupInvalido>()),
    );
    await b.cerrar();
  });

  test('el nombre del archivo lleva la fecha', () {
    expect(nombreArchivoBackup(DateTime(2026, 3, 5)), 'diario-em-20260305.json');
  });
}

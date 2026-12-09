import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:diario_em/data/brote.dart';
import 'package:diario_em/data/checkin.dart';
import 'package:diario_em/data/contacto.dart';
import 'package:diario_em/data/db.dart';
import 'package:diario_em/data/medicamento.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  late AppDb db;

  setUp(() async {
    // Base nueva en memoria para cada prueba.
    db = await AppDb.abrirCon(databaseFactoryFfi, inMemoryDatabasePath);
  });

  tearDown(() => db.cerrar());

  test('guardar y recuperar un check-in por fecha', () async {
    const c = Checkin(fecha: '2026-12-02', animo: 2, fatiga: 1, nota: 'ok');
    await db.guardarCheckin(c);

    final r = await db.checkinDe('2026-12-02');
    expect(r, isNotNull);
    expect(r!.animo, 2);
    expect(r.fatiga, 1);
    expect(r.nota, 'ok');
  });

  test('checkinDe devuelve null si ese día no existe', () async {
    expect(await db.checkinDe('2020-01-01'), isNull);
  });

  test('guardar el mismo día reemplaza, no duplica', () async {
    await db.guardarCheckin(
      const Checkin(fecha: '2026-12-02', animo: 0, fatiga: 3),
    );
    await db.guardarCheckin(
      const Checkin(fecha: '2026-12-02', animo: 2, fatiga: 0, nota: 'mejor'),
    );

    final todos = await db.ultimos(10);
    expect(todos.length, 1);
    expect(todos.first.animo, 2);
    expect(todos.first.nota, 'mejor');
  });

  test('ultimos ordena del más reciente al más antiguo', () async {
    await db.guardarCheckin(const Checkin(fecha: '2026-12-01', animo: 1, fatiga: 1));
    await db.guardarCheckin(const Checkin(fecha: '2026-12-03', animo: 1, fatiga: 1));
    await db.guardarCheckin(const Checkin(fecha: '2026-12-02', animo: 1, fatiga: 1));

    final r = await db.ultimos(2);
    expect(r.map((c) => c.fecha).toList(), ['2026-12-03', '2026-12-02']);
  });

  test('guardar y recuperar síntomas de un día', () async {
    await db.guardarSintomas('2026-12-02', {'hormigueo': 2, 'niebla': 1});
    final r = await db.sintomasDe('2026-12-02');
    expect(r, {'hormigueo': 2, 'niebla': 1});
  });

  test('intensidad 0 no se guarda y borra la previa', () async {
    await db.guardarSintomas('2026-12-02', {'dolor': 3, 'calor': 2});
    await db.guardarSintomas('2026-12-02', {'dolor': 0, 'calor': 2});
    final r = await db.sintomasDe('2026-12-02');
    expect(r.containsKey('dolor'), isFalse);
    expect(r['calor'], 2);
  });

  test('los síntomas de un día no afectan a otro', () async {
    await db.guardarSintomas('2026-12-01', {'equilibrio': 1});
    await db.guardarSintomas('2026-12-02', {'vision_borrosa': 3});
    expect(await db.sintomasDe('2026-12-01'), {'equilibrio': 1});
    expect(await db.sintomasDe('2026-12-02'), {'vision_borrosa': 3});
  });

  test('conteoSintomasPorDia agrupa por fecha', () async {
    await db.guardarSintomas('2026-12-01', {'equilibrio': 1, 'dolor': 2});
    await db.guardarSintomas('2026-12-02', {'niebla': 3});
    final conteo = await db.conteoSintomasPorDia();
    expect(conteo['2026-12-01'], 2);
    expect(conteo['2026-12-02'], 1);
  });

  test('un día sin síntomas no aparece en el conteo', () async {
    await db.guardarSintomas('2026-12-02', {'dolor': 0});
    final conteo = await db.conteoSintomasPorDia();
    expect(conteo.containsKey('2026-12-02'), isFalse);
  });

  test('guardar un brote le asigna id y se recupera', () async {
    final id = await db.guardarBrote(const Brote(
      fecha: '2026-12-02',
      desencadenante: false,
      mayor24h: true,
      sintomaNuevo: true,
      categoria: CategoriaBrote.brote,
    ));
    expect(id, greaterThan(0));

    final r = await db.brotesRecientes(10);
    expect(r.length, 1);
    expect(r.first.categoria, CategoriaBrote.brote);
    expect(r.first.mayor24h, isTrue);
  });

  test('brotesRecientes ordena del más reciente al más antiguo', () async {
    await db.guardarBrote(const Brote(
      fecha: '2026-12-01',
      desencadenante: true,
      mayor24h: false,
      sintomaNuevo: false,
      categoria: CategoriaBrote.pseudobrote,
    ));
    await db.guardarBrote(const Brote(
      fecha: '2026-12-03',
      desencadenante: false,
      mayor24h: true,
      sintomaNuevo: true,
      categoria: CategoriaBrote.brote,
    ));
    final r = await db.brotesRecientes(2);
    expect(r.map((b) => b.fecha).toList(), ['2026-12-03', '2026-12-01']);
  });

  test('guardar medicamento, listarlo y editarlo', () async {
    final id = await db.guardarMedicamento(
      const Medicamento(nombre: 'Ocrelizumab', tipo: TipoMedicamento.tme),
    );
    expect(id, greaterThan(0));

    var meds = await db.medicamentosActivos();
    expect(meds.length, 1);
    expect(meds.first.nombre, 'Ocrelizumab');

    await db.guardarMedicamento(Medicamento(
      id: id,
      nombre: 'Ocrelizumab',
      tipo: TipoMedicamento.tme,
      dosis: '300 mg',
    ));
    meds = await db.medicamentosActivos();
    expect(meds.length, 1); // sigue siendo uno, actualizado
    expect(meds.first.dosis, '300 mg');
  });

  test('desactivar oculta el medicamento de la lista', () async {
    final id = await db.guardarMedicamento(
      const Medicamento(nombre: 'Baclofeno', tipo: TipoMedicamento.sintomatico),
    );
    await db.desactivarMedicamento(id);
    expect(await db.medicamentosActivos(), isEmpty);
  });

  test('marcar y desmarcar la toma de un día', () async {
    final id = await db.guardarMedicamento(
      const Medicamento(nombre: 'Esteroide', tipo: TipoMedicamento.esteroide),
    );
    await db.marcarToma('2026-12-02', id, true);
    expect(await db.tomasDe('2026-12-02'), {id});

    await db.marcarToma('2026-12-02', id, false);
    expect(await db.tomasDe('2026-12-02'), isEmpty);
  });

  test('datosInforme agrega el periodo y respeta el rango', () async {
    // Dentro del rango 2026-11-01..2026-11-30
    await db.guardarCheckin(const Checkin(fecha: '2026-11-10', animo: 2, fatiga: 1));
    await db.guardarCheckin(const Checkin(fecha: '2026-11-11', animo: 0, fatiga: 3));
    await db.guardarSintomas('2026-11-10', {'calor': 3});
    await db.guardarSintomas('2026-11-11', {'calor': 2});
    await db.guardarBrote(const Brote(
      fecha: '2026-11-20',
      desencadenante: false,
      mayor24h: true,
      sintomaNuevo: true,
      categoria: CategoriaBrote.brote,
    ));
    final med = await db.guardarMedicamento(
      const Medicamento(nombre: 'Ocrelizumab', tipo: TipoMedicamento.tme),
    );
    await db.marcarToma('2026-11-10', med, true);
    await db.marcarToma('2026-11-11', med, true);

    // Fuera del rango: no debe contar.
    await db.guardarCheckin(const Checkin(fecha: '2026-12-15', animo: 2, fatiga: 0));
    await db.guardarSintomas('2026-12-15', {'dolor': 3});
    await db.marcarToma('2026-12-15', med, true);

    final d = await db.datosInforme(
      DateTime(2026, 11, 1),
      DateTime(2026, 11, 30),
    );

    expect(d.diasPeriodo, 30);
    expect(d.diasConCheckin, 2);
    expect(d.mediaAnimo, 1.0);
    expect(d.sintomas.single.clave, 'calor');
    expect(d.sintomas.single.dias, 2);
    expect(d.sintomas.single.mediaIntensidad, 2.5);
    expect(d.brotes.length, 1);
    expect(d.adherencia.single.diasTomado, 2); // la toma de diciembre no cuenta
  });

  test('patronesRecientes detecta calor↔fatiga en días recientes', () async {
    final ciclo = [for (var k = 0; k < 6; k++) ...[0, 1, 2, 3]]; // 24 días
    for (var i = 0; i < ciclo.length; i++) {
      final fecha = Checkin.hoyIso(DateTime.now().subtract(Duration(days: i)));
      await db.guardarCheckin(Checkin(fecha: fecha, animo: 1, fatiga: ciclo[i]));
      await db.guardarSintomas(fecha, {'calor': ciclo[i]});
    }
    final r = await db.patronesRecientes();
    expect(r.suficientesDatos, isTrue);
    expect(r.diasConCheckin, 24);
    expect(r.patrones, isNotEmpty);
    expect(r.patrones.first.frase.toLowerCase(), contains('calor'));
  });

  test('guardar contacto, listarlo, editarlo y eliminarlo', () async {
    final id = await db.guardarContacto(
      const Contacto(nombre: 'Dra. Ruiz', rol: 'Neuróloga', telefono: '600112233'),
    );
    expect(id, greaterThan(0));

    var cs = await db.contactos();
    expect(cs.single.nombre, 'Dra. Ruiz');

    await db.guardarContacto(
      Contacto(id: id, nombre: 'Dra. Ruiz', rol: 'Neuróloga', telefono: '699887766'),
    );
    cs = await db.contactos();
    expect(cs.length, 1);
    expect(cs.single.telefono, '699887766');

    await db.eliminarContacto(id);
    expect(await db.contactos(), isEmpty);
  });

  test('ajuste: guardar, leer y reemplazar', () async {
    expect(await db.leerAjuste('recordatorio_hora'), isNull);
    await db.guardarAjuste('recordatorio_hora', '09:00');
    expect(await db.leerAjuste('recordatorio_hora'), '09:00');
    await db.guardarAjuste('recordatorio_hora', '21:30');
    expect(await db.leerAjuste('recordatorio_hora'), '21:30');
  });

  test('migración 4→6 añade contactos y ajustes, conservando lo previo', () async {
    final dir = await Directory.systemTemp.createTemp('diarioem_mig');
    final ruta = '${dir.path}/m.db';
    try {
      // Una base real en versión 4 (todas las tablas hasta medicación).
      final v4 = await databaseFactoryFfi.openDatabase(
        ruta,
        options: OpenDatabaseOptions(
          version: 4,
          onCreate: (db, v) async {
            await db.execute(
                'CREATE TABLE checkin_diario(fecha TEXT PRIMARY KEY, animo INTEGER NOT NULL, fatiga INTEGER NOT NULL, nota TEXT)');
            await db.execute(
                'CREATE TABLE sintoma(fecha TEXT NOT NULL, clave TEXT NOT NULL, intensidad INTEGER NOT NULL, PRIMARY KEY(fecha,clave))');
            await db.execute(
                'CREATE TABLE brote(id INTEGER PRIMARY KEY AUTOINCREMENT, fecha TEXT NOT NULL, fiebre INTEGER NOT NULL, mayor24h INTEGER NOT NULL, sintoma_nuevo INTEGER NOT NULL, nota TEXT, categoria TEXT NOT NULL)');
            await db.execute(
                'CREATE TABLE medicamento(id INTEGER PRIMARY KEY AUTOINCREMENT, nombre TEXT NOT NULL, tipo TEXT NOT NULL, dosis TEXT, pauta TEXT, activo INTEGER NOT NULL DEFAULT 1)');
            await db.execute(
                'CREATE TABLE toma(fecha TEXT NOT NULL, medicamento_id INTEGER NOT NULL, PRIMARY KEY(fecha,medicamento_id))');
          },
        ),
      );
      await v4.insert('checkin_diario',
          {'fecha': '2026-12-02', 'animo': 2, 'fatiga': 1, 'nota': null});
      await v4.close();

      // Reabrir con AppDb (versión 5) dispara _onUpgrade(4,5).
      final db2 = await AppDb.abrirCon(databaseFactoryFfi, ruta);
      expect((await db2.ultimos(10)).length, 1); // el check-in sigue ahí
      await db2.guardarContacto(const Contacto(nombre: 'Hospital'));
      expect((await db2.contactos()).length, 1); // tabla v5
      await db2.guardarAjuste('x', '1');
      expect(await db2.leerAjuste('x'), '1'); // tabla v6
      await db2.cerrar();
    } finally {
      await dir.delete(recursive: true);
    }
  });

  test('borrarTodo deja todas las tablas vacías', () async {
    await db.guardarCheckin(const Checkin(fecha: '2026-12-02', animo: 2, fatiga: 1));
    await db.guardarSintomas('2026-12-02', {'calor': 2});
    await db.guardarBrote(const Brote(
      fecha: '2026-12-02',
      desencadenante: false,
      mayor24h: true,
      sintomaNuevo: true,
      categoria: CategoriaBrote.brote,
    ));
    final med = await db.guardarMedicamento(
      const Medicamento(nombre: 'X', tipo: TipoMedicamento.tme),
    );
    await db.marcarToma('2026-12-02', med, true);
    await db.guardarContacto(const Contacto(nombre: 'Hospital'));
    await db.guardarAjuste('recordatorio_hora', '09:00');

    await db.borrarTodo();

    expect(await db.ultimos(10), isEmpty);
    expect(await db.sintomasDe('2026-12-02'), isEmpty);
    expect(await db.brotesRecientes(10), isEmpty);
    expect(await db.medicamentosActivos(), isEmpty);
    expect(await db.tomasDe('2026-12-02'), isEmpty);
    expect(await db.contactos(), isEmpty);
    // Los ajustes (preferencias) NO se borran con los datos de EM.
    expect(await db.leerAjuste('recordatorio_hora'), '09:00');
  });
}

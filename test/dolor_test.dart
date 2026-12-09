import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:diario_em/data/backup.dart';
import 'package:diario_em/data/db.dart';
import 'package:diario_em/data/dolor_mapa.dart';
import 'package:diario_em/data/informe.dart';
import 'package:diario_em/pdf/informe_pdf.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  Future<AppDb> nuevaDb() =>
      AppDb.abrirCon(databaseFactoryFfi, inMemoryDatabasePath);

  group('mapa de zonas', () {
    test('todas las claves son únicas', () {
      final claves = zonasCuerpo.map((z) => z.clave).toSet();
      expect(claves.length, zonasCuerpo.length);
    });

    test('hay zonas en ambas vistas y etiquetaZona resuelve', () {
      expect(zonasDe(VistaCuerpo.frente), isNotEmpty);
      expect(zonasDe(VistaCuerpo.espalda), isNotEmpty);
      expect(etiquetaZona('lumbar'), 'Zona lumbar');
      expect(etiquetaZona('desconocida'), 'desconocida');
    });
  });

  group('persistencia', () {
    test('guardar zonas, releer, y 0 borra', () async {
      final db = await nuevaDb();
      await db.guardarDolor('2026-12-06', {'lumbar': 2, 'mano_izq': 1});
      var m = await db.dolorDe('2026-12-06');
      expect(m['lumbar'], 2);
      expect(m['mano_izq'], 1);

      // Poner a 0 borra esa zona; otra sube.
      await db.guardarDolor('2026-12-06', {'mano_izq': 0, 'lumbar': 3});
      m = await db.dolorDe('2026-12-06');
      expect(m.containsKey('mano_izq'), isFalse);
      expect(m['lumbar'], 3);
      await db.cerrar();
    });

    test('conteo por día', () async {
      final db = await nuevaDb();
      await db.guardarDolor('2026-12-06', {'lumbar': 2, 'cabeza': 1});
      await db.guardarDolor('2026-12-01', {'pie_izq': 3});
      final conteo = await db.conteoDolorPorDia();
      expect(conteo['2026-12-06'], 2);
      expect(conteo['2026-12-01'], 1);
      await db.cerrar();
    });

    test('entra en la copia de seguridad', () async {
      final a = await nuevaDb();
      await a.guardarDolor('2026-12-06', {'lumbar': 2});
      final json = await exportarBackupJson(a);
      await a.cerrar();

      final b = await nuevaDb();
      await importarBackupJson(b, json);
      expect((await b.dolorDe('2026-12-06'))['lumbar'], 2);
      await b.cerrar();
    });

    test('borrarTodo también borra el mapa del dolor', () async {
      final db = await nuevaDb();
      await db.guardarDolor('2026-12-06', {'lumbar': 2});
      await db.borrarTodo();
      expect(await db.dolorDe('2026-12-06'), isEmpty);
      await db.cerrar();
    });
  });

  group('ResumenDolor', () {
    test('agrupa por zona, ordena por días y promedia', () {
      final r = ResumenDolor.construir(const [
        RegistroDolor(fecha: '2026-11-10', zona: 'lumbar', intensidad: 2),
        RegistroDolor(fecha: '2026-11-11', zona: 'lumbar', intensidad: 3),
        RegistroDolor(fecha: '2026-11-10', zona: 'mano_izq', intensidad: 1),
      ]);
      expect(r.dias, 2);
      expect(r.zonas.first.clave, 'lumbar'); // 2 días → primero
      expect(r.zonas.first.dias, 2);
      expect(r.zonas.first.mediaIntensidad, 2.5);
      expect(r.zonas.first.etiqueta, 'Zona lumbar');
    });

    test('lista vacía', () {
      final r = ResumenDolor.construir(const []);
      expect(r.vacio, isTrue);
      expect(r.dias, 0);
    });
  });

  group('sección Mapa del dolor en el informe', () {
    DatosInforme ejemplo({List<RegistroDolor> dolor = const []}) =>
        DatosInforme.construir(
          desde: '2026-11-01',
          hasta: '2026-11-30',
          diasPeriodo: 30,
          checkins: const [],
          sintomas: const [],
          brotes: const [],
          medicamentos: const [],
          diasTomadoPorMed: const {},
          dolor: dolor,
        );

    test('con dolor el informe no está vacío', () {
      final d = ejemplo(dolor: const [
        RegistroDolor(fecha: '2026-11-10', zona: 'lumbar', intensidad: 2),
      ]);
      expect(d.vacio, isFalse);
      expect(d.dolor.dias, 1);
    });

    test('quitar el apartado Mapa del dolor reduce el PDF', () async {
      final d = ejemplo(dolor: const [
        RegistroDolor(fecha: '2026-11-10', zona: 'lumbar', intensidad: 2),
      ]);
      final completo =
          await construirInformePdf(d, generado: DateTime(2026, 12, 6));
      final sinDolor = await construirInformePdf(
        d,
        generado: DateTime(2026, 12, 6),
        secciones: const SeccionesInforme(dolor: false),
      );
      expect(sinDolor.length, lessThan(completo.length));
    });
  });
}

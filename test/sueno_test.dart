import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:diario_em/data/backup.dart';
import 'package:diario_em/data/db.dart';
import 'package:diario_em/data/sueno.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  Future<AppDb> nuevaDb() =>
      AppDb.abrirCon(databaseFactoryFfi, inMemoryDatabasePath);

  group('Sueno (puro)', () {
    test('nocheDe: antes del mediodía es la noche de ayer', () {
      expect(Sueno.nocheDe(DateTime(2026, 12, 5, 7, 30)), '2026-12-04');
      expect(Sueno.nocheDe(DateTime(2026, 12, 4, 23, 0)), '2026-12-04');
      expect(Sueno.nocheDe(DateTime(2026, 12, 4, 12, 0)), '2026-12-04');
      expect(Sueno.nocheDe(DateTime(2026, 12, 4, 11, 59)), '2026-12-03');
    });

    test('isoDateTime a minutos', () {
      expect(Sueno.isoDateTime(DateTime(2026, 12, 4, 23, 5)),
          '2026-12-04T23:05');
    });

    test('duración cruza la medianoche', () {
      const s = Sueno(
        fecha: '2026-12-04',
        acostado: '2026-12-04T23:00',
        levantado: '2026-12-05T07:00',
      );
      expect(s.duracion, const Duration(hours: 8));
      expect(s.completa, isTrue);
    });

    test('duración null si falta una hora o el orden no cuadra', () {
      const sinLevantar = Sueno(fecha: '2026-12-04', acostado: '2026-12-04T23:00');
      expect(sinLevantar.duracion, isNull);
      const alReves = Sueno(
        fecha: '2026-12-04',
        acostado: '2026-12-04T23:00',
        levantado: '2026-12-04T22:00',
      );
      expect(alReves.duracion, isNull);
    });
  });

  group('valorarSueno', () {
    test('sin duración no se valora', () {
      expect(valorarSueno(null, 0), isNull);
    });

    test('óptimo: 8 h y pocos despertares es buen descanso', () {
      expect(valorarSueno(480, 0), CalidadSueno.bueno);
      expect(valorarSueno(480, 2), CalidadSueno.bueno); // 3 + 2 = 5
    });

    test('8 h con muchos despertares baja a aceptable', () {
      expect(valorarSueno(480, 3), CalidadSueno.aceptable); // 3 + 1 = 4
      expect(valorarSueno(480, 5), CalidadSueno.aceptable); // 3 + 0 = 3
    });

    test('pocas horas: justo o malo según despertares', () {
      expect(valorarSueno(330, 3), CalidadSueno.justo); // 5,5 h: 1 + 1 = 2
      expect(valorarSueno(300, 4), CalidadSueno.malo); // 5 h: 1 + 0 = 1
      expect(valorarSueno(240, 4), CalidadSueno.malo); // 4 h: 0 + 0 = 0
    });

    test('la noche completa se autovalora; sin horas, no', () {
      const completa = Sueno(
        fecha: '2026-12-04',
        acostado: '2026-12-04T23:00',
        levantado: '2026-12-05T07:00', // 8 h
        despertares: 1,
      );
      expect(completa.calidad, CalidadSueno.bueno);
      const sinHoras = Sueno(fecha: '2026-12-04', despertares: 1);
      expect(sinHoras.calidad, isNull);
    });
  });

  group('serieMinutosSueno', () {
    // Noches como las da la base: de más reciente a más antigua.
    const descendentes = [
      Sueno(
        fecha: '2026-12-05',
        acostado: '2026-12-05T23:00',
        levantado: '2026-12-06T07:00', // 480
      ),
      Sueno(
        fecha: '2026-12-04',
        acostado: '2026-12-04T23:00',
        levantado: '2026-12-05T06:00', // 420
      ),
      Sueno(fecha: '2026-12-03'), // sin horas → fuera
      Sueno(
        fecha: '2026-12-02',
        acostado: '2026-12-02T22:00',
        levantado: '2026-12-03T06:00', // 480
      ),
    ];

    test('descarta noches sin duración y ordena de antigua a reciente', () {
      expect(serieMinutosSueno(descendentes), [480, 420, 480]);
    });

    test('se queda con las últimas N noches', () {
      expect(serieMinutosSueno(descendentes, maximoNoches: 2), [420, 480]);
    });

    test('lista vacía da serie vacía', () {
      expect(serieMinutosSueno(const []), isEmpty);
    });
  });

  group('DB sueño', () {
    test('los botones fijan horas sin pisar lo demás', () async {
      final db = await nuevaDb();
      const f = '2026-12-04';
      await db.fijarAcostado(f, DateTime(2026, 12, 4, 23, 0));
      await db.ajustarDespertares(f, 1);
      await db.ajustarDespertares(f, 1);
      await db.fijarLevantado(f, DateTime(2026, 12, 5, 7, 0));

      final s = await db.suenoDe(f);
      expect(s!.horaAcostado, DateTime(2026, 12, 4, 23, 0));
      expect(s.horaLevantado, DateTime(2026, 12, 5, 7, 0));
      expect(s.despertares, 2);
      expect(s.duracion, const Duration(hours: 8));
      await db.cerrar();
    });

    test('los despertares no bajan de 0', () async {
      final db = await nuevaDb();
      const f = '2026-12-04';
      await db.ajustarDespertares(f, -1);
      expect((await db.suenoDe(f))!.despertares, 0);
      await db.cerrar();
    });

    test('lista por fecha descendente', () async {
      final db = await nuevaDb();
      await db.guardarSueno(const Sueno(fecha: '2026-12-01'));
      await db.guardarSueno(const Sueno(fecha: '2026-12-03'));
      await db.guardarSueno(const Sueno(fecha: '2026-12-02'));
      final noches = await db.suenos();
      expect(noches.map((s) => s.fecha).toList(),
          ['2026-12-03', '2026-12-02', '2026-12-01']);
      await db.cerrar();
    });

    test('eliminar una noche', () async {
      final db = await nuevaDb();
      await db.guardarSueno(const Sueno(fecha: '2026-12-01'));
      await db.eliminarSueno('2026-12-01');
      expect(await db.suenos(), isEmpty);
      await db.cerrar();
    });

    test('el sueño entra en la copia de seguridad', () async {
      final a = await nuevaDb();
      await a.guardarSueno(const Sueno(
        fecha: '2026-12-04',
        acostado: '2026-12-04T23:00',
        levantado: '2026-12-05T07:00',
        despertares: 2,
      ));
      final json = await exportarBackupJson(a);
      await a.cerrar();

      final b = await nuevaDb();
      await importarBackupJson(b, json);
      final s = await b.suenoDe('2026-12-04');
      expect(s!.despertares, 2);
      expect(s.duracion, const Duration(hours: 8));
      await b.cerrar();
    });

    test('borrarTodo también borra el sueño', () async {
      final db = await nuevaDb();
      await db.guardarSueno(const Sueno(fecha: '2026-12-04'));
      await db.borrarTodo();
      expect(await db.suenos(), isEmpty);
      await db.cerrar();
    });
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:diario_em/data/db.dart';
import 'package:diario_em/ui/apariencia.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  Future<AppDb> nuevaDb() =>
      AppDb.abrirCon(databaseFactoryFfi, inMemoryDatabasePath);

  test('el modo de tema va y vuelve de su ajuste', () {
    for (final m in ThemeMode.values) {
      expect(modoDesdeAjuste(ajusteDesdeModo(m)), m);
    }
    expect(modoDesdeAjuste(null), ThemeMode.system);
    expect(modoDesdeAjuste('otra cosa'), ThemeMode.system);
  });

  test('la escala se lee y se acota', () {
    expect(escalaDesdeAjuste(null), 1.0);
    expect(escalaDesdeAjuste('1.15'), 1.15);
    expect(escalaDesdeAjuste('9'), 1.3); // por arriba
    expect(escalaDesdeAjuste('0.1'), 1.0); // por abajo
    expect(escalaDesdeAjuste('no-numero'), 1.0);
  });

  test('etiqueta de escala', () {
    expect(etiquetaEscala(1.0), 'Normal');
    expect(etiquetaEscala(1.15), 'Grande');
    expect(etiquetaEscala(1.3), 'Muy grande');
  });

  test('el controlador carga por defecto y persiste los cambios', () async {
    final db = await nuevaDb();
    final c = ControladorApariencia();
    await c.cargar(db);
    expect(c.value.modo, ThemeMode.system);
    expect(c.value.escala, 1.0);

    await c.cambiarModo(db, ThemeMode.dark);
    await c.cambiarEscala(db, 1.15);
    expect(c.value.modo, ThemeMode.dark);
    expect(c.value.escala, 1.15);

    // Una carga nueva desde la misma base recuerda lo elegido.
    final otro = ControladorApariencia();
    await otro.cargar(db);
    expect(otro.value.modo, ThemeMode.dark);
    expect(otro.value.escala, 1.15);
    await db.cerrar();
  });

  test('la apariencia sobrevive a «borrar mis datos» (es preferencia)',
      () async {
    final db = await nuevaDb();
    final c = ControladorApariencia();
    await c.cambiarModo(db, ThemeMode.dark);
    await db.borrarTodo();
    final otro = ControladorApariencia();
    await otro.cargar(db);
    expect(otro.value.modo, ThemeMode.dark);
    await db.cerrar();
  });
}

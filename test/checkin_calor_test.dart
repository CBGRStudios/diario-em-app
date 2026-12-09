// El check-in de «Hoy» debe guardar el calor como el síntoma `calor`, que es
// el que el motor de correlación cruza con el ánimo y la fatiga (Uhthoff).
// Usa base en memoria. Los toques van fuera de runAsync (si no, no se
// entregan); runAsync solo deja avanzar a la base real (isolate de ffi).

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:diario_em/data/checkin.dart';
import 'package:diario_em/data/db.dart';
import 'package:diario_em/main.dart';
import 'package:diario_em/ui/apariencia.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  testWidgets(
    'elegir calor en el check-in lo guarda como síntoma calor',
    (WidgetTester tester) async {
      late AppDb db;
      await tester.runAsync(() async {
        db = await AppDb.abrirCon(databaseFactoryFfi, inMemoryDatabasePath);
        // Fuerza español: el test afirma textos en español y el locale por
        // defecto del entorno de test es inglés.
        apariencia.value = const Apariencia(idioma: Locale('es'));
        await tester.pumpWidget(DiarioEmApp(db: db));
        await Future<void>.delayed(const Duration(milliseconds: 600));
      });
      await tester.pump();

      // Abrir la hoja de check-in.
      await tester.tap(find.text('Hacer el check-in'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500)); // animación del sheet

      // Elegir «Bastante» calor (intensidad 2).
      await tester.ensureVisible(find.text('Bastante'));
      await tester.tap(find.text('Bastante'));
      await tester.pump();

      // Guardar: dispara el pop y el guardado asíncrono.
      await tester.ensureVisible(find.text('Guardar'));
      await tester.tap(find.text('Guardar'));
      await tester.pump();

      // Sondea la base hasta que confirme las escrituras (check-in + síntoma
      // calor), para no depender de una espera fija: la base real corre en un
      // isolate y, con la máquina cargada, puede tardar.
      Checkin? checkin;
      Map<String, int> sintomas = const {};
      for (var i = 0; i < 80 && sintomas['calor'] == null; i++) {
        await tester.runAsync(() async {
          await Future<void>.delayed(const Duration(milliseconds: 100));
          checkin = await db.checkinDeHoy();
          sintomas = await db.sintomasDe(Checkin.hoyIso());
        });
        await tester.pump();
      }
      expect(checkin, isNotNull, reason: 'el check-in debió guardarse');
      expect(sintomas['calor'], 2, reason: 'el calor debió guardarse como síntoma');

      await tester.runAsync(() => db.cerrar());
    },
    timeout: const Timeout(Duration(seconds: 60)),
  );
}

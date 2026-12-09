// Prueba de humo: la pantalla «Hoy» arranca con el botón de check-in y la
// banda de patrones, usando una base en memoria.
//
// Se usa runAsync porque sqflite_common_ffi corre la base en un isolate real:
// el tiempo simulado de testWidgets no lo haría avanzar. Y se evita
// pumpAndSettle, que nunca terminaría con el indicador de carga animándose.

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:diario_em/data/db.dart';
import 'package:diario_em/main.dart';
import 'package:diario_em/ui/apariencia.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  testWidgets(
    'La pantalla Hoy muestra el check-in y la banda de patrones',
    (WidgetTester tester) async {
      late AppDb db;
      await tester.runAsync(() async {
        db = await AppDb.abrirCon(databaseFactoryFfi, inMemoryDatabasePath);
        // Fuerza español: el test afirma textos en español y el locale por
        // defecto del entorno de test es inglés.
        apariencia.value = const Apariencia(idioma: Locale('es'));
        await tester.pumpWidget(DiarioEmApp(db: db));
        // Deja que _cargar() (initState) resuelva contra la base real.
        await Future<void>.delayed(const Duration(milliseconds: 300));
      });
      await tester.pump(); // aplica el setState de _cargar

      expect(find.text('Diario EM'), findsOneWidget);
      expect(find.text('¿Cómo estás hoy?'), findsOneWidget);

      // La banda de patrones queda bajo el pliegue; se desplaza para verla.
      await tester.drag(find.byType(ListView), const Offset(0, -500));
      await tester.pump();
      expect(find.text('Tus patrones'), findsOneWidget);

      await tester.runAsync(() => db.cerrar());
    },
    timeout: const Timeout(Duration(seconds: 30)),
  );
}

import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:diario_em/data/backup.dart';
import 'package:diario_em/data/db.dart';
import 'package:diario_em/data/medicamento.dart';
import 'package:diario_em/data/urgencias.dart';
import 'package:diario_em/pdf/tarjeta_urgencias_pdf.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  Future<AppDb> nuevaDb() =>
      AppDb.abrirCon(databaseFactoryFfi, inMemoryDatabasePath);

  group('DatosUrgencias', () {
    test('vacío cuando no hay ningún campo', () {
      expect(const DatosUrgencias().vacio, isTrue);
      expect(const DatosUrgencias(tipoEm: '  ').vacio, isTrue);
      expect(const DatosUrgencias(alergias: 'penicilina').vacio, isFalse);
    });

    test('tieneContacto con nombre o teléfono', () {
      expect(const DatosUrgencias(contactoNombre: 'Ana').tieneContacto, isTrue);
      expect(
          const DatosUrgencias(contactoTelefono: '600').tieneContacto, isTrue);
      expect(const DatosUrgencias(tipoEm: 'EM').tieneContacto, isFalse);
    });

    test('normalizado recorta y convierte vacíos en null', () {
      final n = const DatosUrgencias(tipoEm: '  EM-RR  ', alergias: '   ')
          .normalizado();
      expect(n.tipoEm, 'EM-RR');
      expect(n.alergias, isNull);
    });
  });

  group('persistencia', () {
    test('leer sin datos da un registro vacío', () async {
      final db = await nuevaDb();
      expect((await db.leerUrgencias()).vacio, isTrue);
      await db.cerrar();
    });

    test('guardar y leer (único registro, se reemplaza)', () async {
      final db = await nuevaDb();
      await db.guardarUrgencias(const DatosUrgencias(
        tipoEm: 'EM remitente-recurrente',
        grupoSanguineo: 'A+',
        alergias: 'ninguna conocida',
        avisos: 'tratamiento inmunosupresor',
        contactoNombre: 'Ana',
        contactoTelefono: '600111222',
      ));
      var d = await db.leerUrgencias();
      expect(d.tipoEm, 'EM remitente-recurrente');
      expect(d.grupoSanguineo, 'A+');

      await db.guardarUrgencias(const DatosUrgencias(tipoEm: 'EM primaria'));
      d = await db.leerUrgencias();
      expect(d.tipoEm, 'EM primaria');
      expect(d.grupoSanguineo, isNull); // reemplazado entero
      await db.cerrar();
    });

    test('guardar vacío borra la fila', () async {
      final db = await nuevaDb();
      await db.guardarUrgencias(const DatosUrgencias(tipoEm: 'EM'));
      await db.guardarUrgencias(const DatosUrgencias());
      expect((await db.leerUrgencias()).vacio, isTrue);
      await db.cerrar();
    });

    test('entra en la copia de seguridad', () async {
      final a = await nuevaDb();
      await a.guardarUrgencias(
          const DatosUrgencias(tipoEm: 'EM-RR', alergias: 'látex'));
      final json = await exportarBackupJson(a);
      await a.cerrar();

      final b = await nuevaDb();
      await importarBackupJson(b, json);
      final d = await b.leerUrgencias();
      expect(d.tipoEm, 'EM-RR');
      expect(d.alergias, 'látex');
      await b.cerrar();
    });

    test('borrarTodo también borra la tarjeta', () async {
      final db = await nuevaDb();
      await db.guardarUrgencias(const DatosUrgencias(tipoEm: 'EM'));
      await db.borrarTodo();
      expect((await db.leerUrgencias()).vacio, isTrue);
      await db.cerrar();
    });
  });

  group('construirTarjetaUrgenciasPdf', () {
    test('produce un PDF no vacío con el autor correcto', () async {
      final bytes = await construirTarjetaUrgenciasPdf(
        const DatosUrgencias(tipoEm: 'EM-RR', avisos: 'inmunosupresión'),
        medicamentos: const [
          Medicamento(id: 1, nombre: 'Ocrelizumab', tipo: TipoMedicamento.tme),
        ],
        generado: DateTime(2026, 12, 5),
      );
      expect(bytes.length, greaterThan(1000));
      final texto = String.fromCharCodes(bytes);
      expect(texto.startsWith('%PDF'), isTrue);
      expect(texto.contains('Borja Ahijado Ventura'), isTrue);
    });

    test('con medicación el PDF es más grande que sin ella', () async {
      const datos = DatosUrgencias(tipoEm: 'EM-RR');
      final sin = await construirTarjetaUrgenciasPdf(datos,
          medicamentos: const [], generado: DateTime(2026, 12, 5));
      final con = await construirTarjetaUrgenciasPdf(
        datos,
        medicamentos: const [
          Medicamento(id: 1, nombre: 'Ocrelizumab', tipo: TipoMedicamento.tme),
        ],
        generado: DateTime(2026, 12, 5),
      );
      expect(con.length, greaterThan(sin.length));
    });
  });
}

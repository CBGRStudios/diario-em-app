import 'dart:convert';

import 'db.dart';

/// Copia de seguridad local: serializa todos los datos del usuario a JSON y los
/// restaura. No sale nada del dispositivo salvo que la persona comparta el
/// archivo. El formato es un sobre con marca y versión para validarlo.
const String _marca = 'diario_em';
const int versionBackup = 1;

/// Error legible al restaurar una copia que no es válida.
class BackupInvalido implements Exception {
  BackupInvalido(this.motivo);
  final String motivo;
  @override
  String toString() => motivo;
}

/// Genera el JSON de la copia (con sangría, para que sea legible).
Future<String> exportarBackupJson(AppDb db) async {
  final datos = await db.exportarTablas();
  return const JsonEncoder.withIndent('  ').convert({
    'app': _marca,
    'version': versionBackup,
    'exportado': DateTime.now().toIso8601String(),
    'datos': datos,
  });
}

/// Nombre sugerido para el archivo de copia.
String nombreArchivoBackup([DateTime? ahora]) {
  final d = ahora ?? DateTime.now();
  String dos(int n) => n.toString().padLeft(2, '0');
  return 'diario-em-${d.year}${dos(d.month)}${dos(d.day)}.json';
}

/// Restaura una copia desde su texto JSON. Valida la marca y la forma antes de
/// tocar la base. Lanza [BackupInvalido] si no es una copia de Diario EM.
Future<void> importarBackupJson(AppDb db, String texto) async {
  final Object? raiz;
  try {
    raiz = jsonDecode(texto);
  } catch (_) {
    throw BackupInvalido('El archivo no es una copia válida.');
  }
  if (raiz is! Map || raiz['app'] != _marca) {
    throw BackupInvalido('Este archivo no es una copia de Diario EM.');
  }
  final datos = raiz['datos'];
  if (datos is! Map) {
    throw BackupInvalido('La copia está incompleta o dañada.');
  }
  final conv = <String, List<Map<String, Object?>>>{};
  datos.forEach((clave, valor) {
    if (valor is List) {
      conv[clave as String] = [
        for (final fila in valor) Map<String, Object?>.from(fila as Map),
      ];
    }
  });
  await db.importarTablas(conv);
}

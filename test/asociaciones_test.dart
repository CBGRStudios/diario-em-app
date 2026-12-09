import 'package:flutter_test/flutter_test.dart';
import 'package:diario_em/data/asociaciones.dart';

void main() {
  test('hay una lista de asociaciones de España', () {
    expect(asociacionesEs.length, greaterThan(50));
  });

  test('todas tienen nombre y lugar', () {
    for (final a in asociacionesEs) {
      expect(a.nombre.trim(), isNotEmpty, reason: a.nombre);
      expect(a.lugar.trim(), isNotEmpty, reason: a.nombre);
    }
  });

  test('las webs son http(s) absolutas', () {
    for (final a in asociacionesEs) {
      if (a.web != null) {
        expect(a.web, matches(RegExp(r'^https?://')), reason: a.nombre);
      }
    }
  });

  test('telUri deja solo dígitos y +', () {
    for (final a in asociacionesEs) {
      final t = a.telUri;
      if (t != null) {
        expect(t, matches(RegExp(r'^\+?\d+$')), reason: a.nombre);
      }
    }
    // Caso concreto: quita los espacios del teléfono mostrado.
    final aedem = asociacionesEs.first;
    expect(aedem.telefono, contains(' '));
    expect(aedem.telUri, equals('+34914481305'));
  });

  test('no hay nombres duplicados', () {
    final nombres = asociacionesEs.map((a) => a.nombre).toList();
    expect(nombres.toSet().length, nombres.length);
  });
}

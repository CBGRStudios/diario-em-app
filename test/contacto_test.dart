import 'package:flutter_test/flutter_test.dart';
import 'package:diario_em/data/contacto.dart';

void main() {
  test('toMap/fromMap conservan los datos', () {
    const c = Contacto(
      id: 7,
      nombre: 'Dra. Ruiz',
      rol: 'Neuróloga',
      telefono: '600112233',
      nota: 'Hospital La Paz',
    );
    final r = Contacto.fromMap(c.toMap());
    expect(r.id, 7);
    expect(r.nombre, 'Dra. Ruiz');
    expect(r.rol, 'Neuróloga');
    expect(r.telefono, '600112233');
    expect(r.nota, 'Hospital La Paz');
  });

  test('un contacto nuevo no lleva id', () {
    const c = Contacto(nombre: 'Hospital');
    final mapa = c.toMap();
    expect(mapa.containsKey('id'), isFalse);
    expect(mapa['rol'], isNull);
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:diario_em/data/medicamento.dart';

void main() {
  test('toMap/fromMap conservan los datos', () {
    const m = Medicamento(
      id: 3,
      nombre: 'Interferón',
      tipo: TipoMedicamento.tme,
      dosis: '44 mcg',
      pauta: '3 por semana',
    );
    final r = Medicamento.fromMap(m.toMap());
    expect(r.id, 3);
    expect(r.nombre, 'Interferón');
    expect(r.tipo, TipoMedicamento.tme);
    expect(r.dosis, '44 mcg');
    expect(r.pauta, '3 por semana');
    expect(r.activo, isTrue);
  });

  test('un medicamento nuevo no lleva id y es activo', () {
    const m = Medicamento(nombre: 'Baclofeno', tipo: TipoMedicamento.sintomatico);
    final mapa = m.toMap();
    expect(mapa.containsKey('id'), isFalse);
    expect(mapa['activo'], 1);
    expect(mapa['dosis'], isNull);
  });
}

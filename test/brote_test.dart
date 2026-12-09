import 'package:flutter_test/flutter_test.dart';
import 'package:diario_em/data/brote.dart';

void main() {
  test('con desencadenante (fiebre, calor…) → pseudobrote, aunque dure y sea nuevo', () {
    final r = evaluarBrote(desencadenante: true, mayor24h: true, sintomaNuevo: true);
    expect(r.categoria, CategoriaBrote.pseudobrote);
  });

  test('sin desencadenante, nuevo y >24h → brote', () {
    final r = evaluarBrote(desencadenante: false, mayor24h: true, sintomaNuevo: true);
    expect(r.categoria, CategoriaBrote.brote);
  });

  test('sin desencadenante pero aún no llega a 24h → vigilar', () {
    final r = evaluarBrote(desencadenante: false, mayor24h: false, sintomaNuevo: true);
    expect(r.categoria, CategoriaBrote.vigilar);
  });

  test('sin desencadenante, dura pero no es nuevo → vigilar', () {
    final r = evaluarBrote(desencadenante: false, mayor24h: true, sintomaNuevo: false);
    expect(r.categoria, CategoriaBrote.vigilar);
  });

  test('toMap/fromMap conservan los datos (columna fiebre = desencadenante)', () {
    const b = Brote(
      id: 1,
      fecha: '2026-12-02',
      desencadenante: true,
      mayor24h: false,
      sintomaNuevo: true,
      nota: 'brazo derecho',
      categoria: CategoriaBrote.pseudobrote,
    );
    final mapa = b.toMap();
    expect(mapa['fiebre'], 1); // se guarda en la columna 'fiebre'
    final r = Brote.fromMap(mapa);
    expect(r.desencadenante, isTrue);
    expect(r.mayor24h, isFalse);
    expect(r.sintomaNuevo, isTrue);
    expect(r.nota, 'brazo derecho');
    expect(r.categoria, CategoriaBrote.pseudobrote);
  });
}

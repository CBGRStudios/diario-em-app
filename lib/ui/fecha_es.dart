/// Fecha en español sin depender de `intl`: nombres de día y mes propios.
/// Ej.: «miércoles, 3 de diciembre».
library;

const List<String> _dias = [
  'lunes', 'martes', 'miércoles', 'jueves', 'viernes', 'sábado', 'domingo',
];

const List<String> _meses = [
  'enero', 'febrero', 'marzo', 'abril', 'mayo', 'junio', 'julio', 'agosto',
  'septiembre', 'octubre', 'noviembre', 'diciembre',
];

String fechaLargaEs(DateTime d) {
  final dia = _dias[d.weekday - 1];
  final mes = _meses[d.month - 1];
  final diaMayus = dia[0].toUpperCase() + dia.substring(1);
  return '$diaMayus, ${d.day} de $mes';
}

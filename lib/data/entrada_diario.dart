/// Una entrada del diario libre: una nota de texto por día, aparte del
/// check-in, para contar cómo fue el día o lo que no cabe en los campos del
/// check-in. Todo se guarda en el dispositivo. Un día tiene como mucho una
/// entrada (clave por fecha).
library;

class EntradaDiario {
  /// Fecha de la entrada (ISO `YYYY-MM-DD`).
  final String fecha;
  final String texto;

  const EntradaDiario({required this.fecha, required this.texto});

  Map<String, Object?> toMap() => {'fecha': fecha, 'texto': texto};

  factory EntradaDiario.fromMap(Map<String, Object?> m) => EntradaDiario(
        fecha: m['fecha'] as String,
        texto: m['texto'] as String,
      );
}

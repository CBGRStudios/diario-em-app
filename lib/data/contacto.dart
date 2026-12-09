/// Un contacto del equipo de atención en EM (SPEC §5): el neurólogo, la
/// enfermería de EM, el hospital, etc. Todo se guarda en el dispositivo.
library;

class Contacto {
  final int? id;
  final String nombre;
  final String? rol;
  final String? telefono;
  final String? nota;

  const Contacto({
    this.id,
    required this.nombre,
    this.rol,
    this.telefono,
    this.nota,
  });

  Map<String, Object?> toMap() => {
        if (id != null) 'id': id,
        'nombre': nombre,
        'rol': rol,
        'telefono': telefono,
        'nota': nota,
      };

  factory Contacto.fromMap(Map<String, Object?> m) => Contacto(
        id: m['id'] as int?,
        nombre: m['nombre'] as String,
        rol: m['rol'] as String?,
        telefono: m['telefono'] as String?,
        nota: m['nota'] as String?,
      );
}

/// Registro de un posible brote y el triaje orientativo que lo acompaña
/// (SPEC §5, pantalla 5). El triaje NO diagnostica: solo orienta sobre si el
/// patrón se parece a un brote, a un pseudobrote (por un desencadenante) o si
/// aún es pronto, y qué hacer.
///
/// Validado contra fuente clínica el 2026-12-03 (ver `VALIDACION-TRIAJE.md`):
/// - Brote (recaída) = síntoma nuevo o que empeora, **≥ 24 h**, **sin fiebre
///   ni infección** (Cleveland Clinic; Weill Cornell dice «24–48 h»).
/// - Pseudobrote = empeoramiento temporal por un **desencadenante** (infección
///   —a menudo de orina—, fiebre, **calor/ejercicio, fenómeno de Uhthoff**,
///   estrés, agotamiento); no hay daño nuevo y mejora al corregir la causa.
/// - Un desencadenante **no descarta** un brote concomitante (Cleveland
///   Clinic), por eso el consejo del pseudobrote invita a llamar si persiste.
library;

/// Un brote registrado, con las respuestas del triaje y la categoría que
/// resultó. La categoría se guarda tal cual se calculó al registrarlo.
/// [desencadenante] = había un desencadenante de pseudobrote (fiebre,
/// infección, calor, ejercicio, estrés…). Se guarda en la columna `fiebre`
/// de la base por compatibilidad con los registros anteriores.
class Brote {
  final int? id;
  final String fecha;
  final bool desencadenante;
  final bool mayor24h;
  final bool sintomaNuevo;
  final String? nota;
  final String categoria;

  const Brote({
    this.id,
    required this.fecha,
    required this.desencadenante,
    required this.mayor24h,
    required this.sintomaNuevo,
    required this.categoria,
    this.nota,
  });

  Map<String, Object?> toMap() => {
        if (id != null) 'id': id,
        'fecha': fecha,
        'fiebre': desencadenante ? 1 : 0,
        'mayor24h': mayor24h ? 1 : 0,
        'sintoma_nuevo': sintomaNuevo ? 1 : 0,
        'nota': nota,
        'categoria': categoria,
      };

  factory Brote.fromMap(Map<String, Object?> m) => Brote(
        id: m['id'] as int?,
        fecha: m['fecha'] as String,
        desencadenante: (m['fiebre'] as int) == 1,
        mayor24h: (m['mayor24h'] as int) == 1,
        sintomaNuevo: (m['sintoma_nuevo'] as int) == 1,
        nota: m['nota'] as String?,
        categoria: m['categoria'] as String,
      );
}

/// Categorías posibles del triaje.
class CategoriaBrote {
  static const String brote = 'brote';
  static const String pseudobrote = 'pseudobrote';
  static const String vigilar = 'vigilar';

  static const Map<String, String> etiquetas = {
    brote: 'Posible brote',
    pseudobrote: 'Posible pseudobrote',
    vigilar: 'En observación',
  };

  static String etiqueta(String c) => etiquetas[c] ?? c;
}

/// El resultado del triaje: categoría, título y consejo.
class ResultadoBrote {
  final String categoria;
  final String titulo;
  final String consejo;
  const ResultadoBrote(this.categoria, this.titulo, this.consejo);
}

/// Aviso que acompaña a cualquier resultado: esto no es un diagnóstico.
/// Señales de alarma tomadas de la guía clínica (Weill Cornell MS Center):
/// cambios de visión, dificultad para caminar, debilidad importante o
/// problemas de equilibrio; y ante un cambio neurológico muy brusco o grave,
/// urgencias.
const String avisoBrote =
    'Esto es orientación, no un diagnóstico. Ante señales graves o de aparición '
    'muy brusca (pérdida de visión, debilidad intensa, dificultad para hablar, '
    'tragar o caminar, problemas de equilibrio), busca atención médica urgente.';

/// Triaje orientativo de un posible brote. Reglas, de más a menos prioritaria:
/// 1) Con un desencadenante (fiebre/infección, calor/ejercicio, estrés…), el
///    empeoramiento puede ser un pseudobrote, sin daño nuevo.
/// 2) Sin desencadenante, un síntoma nuevo o que empeora y que dura más de
///    24 h encaja con el patrón de un brote.
/// 3) En los demás casos aún es pronto: observar.
ResultadoBrote evaluarBrote({
  required bool desencadenante,
  required bool mayor24h,
  required bool sintomaNuevo,
}) {
  if (desencadenante) {
    return const ResultadoBrote(
      CategoriaBrote.pseudobrote,
      'Podría ser un pseudobrote',
      'Un desencadenante como la fiebre, una infección (muy a menudo de orina), '
          'el calor o el ejercicio (fenómeno de Uhthoff) puede empeorar tus '
          'síntomas sin que haya daño nuevo. Corrige la causa: trata la '
          'infección, refréscate, hidrátate y descansa. Importante: tener un '
          'desencadenante no descarta un brote real; si el síntoma es intenso, '
          'nuevo o no mejora al corregir la causa, llama a tu equipo de EM.',
    );
  }
  if (mayor24h && sintomaNuevo) {
    return const ResultadoBrote(
      CategoriaBrote.brote,
      'Encaja con un brote',
      'Un síntoma nuevo o que empeora, de más de 24 horas y sin un '
          'desencadenante claro (fiebre, infección, calor…), encaja con el '
          'patrón de un brote. Contacta pronto con tu neurólogo o la '
          'enfermería de EM.',
    );
  }
  return const ResultadoBrote(
    CategoriaBrote.vigilar,
    'Aún es pronto para saberlo',
    'Anota cómo evoluciona. Si un síntoma nuevo o que empeora dura más de 24 '
        'horas sin un desencadenante claro, trátalo como un posible brote y '
        'llama a tu neurólogo. Si aparece de forma muy brusca o es grave, no '
        'esperes.',
  );
}

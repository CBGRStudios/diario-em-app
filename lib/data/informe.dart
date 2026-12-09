/// Datos resumidos de un periodo para el informe que la persona lleva a su
/// neurólogo (SPEC §5/§8). Todo el cálculo es puro y aquí, separado de la
/// base y del PDF, para poder probarlo sin ninguno de los dos.
library;

import 'brote.dart';
import 'caida.dart';
import 'checkin.dart';
import 'dolor_mapa.dart';
import 'medicamento.dart';
import 'mfis5.dart';
import 'pdds.dart';
import 'sintoma_vb.dart';
import 'sueno.dart';

/// Un síntoma resumido en el periodo: en cuántos días apareció y con qué
/// intensidad media (1..3).
class ResumenSintoma {
  final String clave;
  final String etiqueta;
  final int dias;
  final double mediaIntensidad;

  const ResumenSintoma({
    required this.clave,
    required this.etiqueta,
    required this.dias,
    required this.mediaIntensidad,
  });
}

/// La adherencia a un medicamento en el periodo: días con toma registrada
/// sobre los días del periodo.
class ResumenAdherencia {
  final String nombre;

  /// Etiqueta del tipo en español (compatibilidad). Para localizar, usar
  /// [claveTipo] con `tipoMedL10n`.
  final String tipo;

  /// Clave estable del tipo (`TipoMedicamento`: tme/esteroide/sintomatico).
  final String claveTipo;
  final int diasTomado;
  final int diasPeriodo;

  const ResumenAdherencia({
    required this.nombre,
    required this.tipo,
    this.claveTipo = '',
    required this.diasTomado,
    required this.diasPeriodo,
  });

  /// Porcentaje 0..100, redondeado. 0 si el periodo no tiene días.
  int get pct => diasPeriodo <= 0 ? 0 : ((diasTomado / diasPeriodo) * 100).round();
}

/// Resumen del sueño del periodo: cuántas noches hay registradas, la duración
/// media (minutos) de las que tienen las dos horas, y los despertares medios.
class ResumenSueno {
  final int noches;
  final double? mediaMinutos;
  final double? mediaDespertares;

  const ResumenSueno({
    required this.noches,
    this.mediaMinutos,
    this.mediaDespertares,
  });

  bool get vacio => noches == 0;

  /// Puro: agrega una lista de noches. La media de duración solo cuenta las
  /// noches con las dos horas; la de despertares, todas las noches.
  factory ResumenSueno.construir(List<Sueno> suenos) {
    final conDur = suenos.where((s) => s.duracion != null).toList();
    final mediaMin = conDur.isEmpty
        ? null
        : conDur.map((s) => s.duracion!.inMinutes).reduce((a, b) => a + b) /
            conDur.length;
    final mediaDesp = suenos.isEmpty
        ? null
        : suenos.map((s) => s.despertares).reduce((a, b) => a + b) /
            suenos.length;
    return ResumenSueno(
      noches: suenos.length,
      mediaMinutos: mediaMin,
      mediaDespertares: mediaDesp,
    );
  }
}

/// Minutos a texto legible: «7 h 30 min», «8 h», «45 min».
String formatearMinutos(num minutos) {
  final total = minutos.round();
  final h = total ~/ 60;
  final m = total % 60;
  if (h > 0 && m > 0) return '$h h $m min';
  if (h > 0) return '$h h';
  return '$m min';
}

/// Resumen de la fatiga (MFIS-5) del periodo: cuántos cuestionarios hay y el
/// último resultado (0..20) con su fecha.
class ResumenFatiga {
  final int cuestionarios;
  final int? ultimoTotal;
  final String? ultimaFecha;

  const ResumenFatiga({
    required this.cuestionarios,
    this.ultimoTotal,
    this.ultimaFecha,
  });

  bool get vacio => cuestionarios == 0;

  /// [mfis] del periodo, de antiguo a reciente.
  factory ResumenFatiga.construir(List<Mfis5> mfis) {
    if (mfis.isEmpty) return const ResumenFatiga(cuestionarios: 0);
    final ultimo = mfis.last;
    return ResumenFatiga(
      cuestionarios: mfis.length,
      ultimoTotal: ultimo.total,
      ultimaFecha: ultimo.fecha,
    );
  }
}

/// Resumen de vejiga e intestino del periodo: cuántos días hay registrados y,
/// para cada uno, en cuántos días hubo molestia (intensidad > 0) y su
/// intensidad media (1..3) en esos días.
class ResumenVb {
  final int dias;
  final int diasVejiga;
  final double? mediaVejiga;
  final int diasIntestino;
  final double? mediaIntestino;

  const ResumenVb({
    required this.dias,
    this.diasVejiga = 0,
    this.mediaVejiga,
    this.diasIntestino = 0,
    this.mediaIntestino,
  });

  bool get vacio => dias == 0;

  /// Puro: agrega una lista de días. Las medias solo cuentan los días con
  /// molestia (> 0), para que no las diluyan los días sin nada.
  factory ResumenVb.construir(List<SintomaVb> registros) {
    final vejiga = registros.where((r) => r.vejiga > 0).toList();
    final intestino = registros.where((r) => r.intestino > 0).toList();
    return ResumenVb(
      dias: registros.length,
      diasVejiga: vejiga.length,
      mediaVejiga: promedio(vejiga.map((r) => r.vejiga)),
      diasIntestino: intestino.length,
      mediaIntestino: promedio(intestino.map((r) => r.intestino)),
    );
  }
}

/// Resumen de la discapacidad (PDDS) del periodo: cuántos registros hay y el
/// último nivel (0..8) con su etiqueta y su fecha.
class ResumenPdds {
  final int registros;
  final int? ultimoNivel;
  final String? ultimaEtiqueta;
  final String? ultimaFecha;

  const ResumenPdds({
    required this.registros,
    this.ultimoNivel,
    this.ultimaEtiqueta,
    this.ultimaFecha,
  });

  bool get vacio => registros == 0;

  /// [pdds] del periodo, de antiguo a reciente.
  factory ResumenPdds.construir(List<Pdds> pdds) {
    if (pdds.isEmpty) return const ResumenPdds(registros: 0);
    final ultimo = pdds.last;
    return ResumenPdds(
      registros: pdds.length,
      ultimoNivel: ultimo.nivel,
      ultimaEtiqueta: ultimo.etiqueta,
      ultimaFecha: ultimo.fecha,
    );
  }
}

/// Resumen de caídas del periodo: cuántas hubo, en cuántos días distintos y
/// cuántas provocaron lesión.
class ResumenCaidas {
  final int total;
  final int dias;
  final int conLesion;

  const ResumenCaidas({
    required this.total,
    this.dias = 0,
    this.conLesion = 0,
  });

  bool get vacio => total == 0;

  /// Puro: agrega una lista de caídas.
  factory ResumenCaidas.construir(List<Caida> caidas) {
    return ResumenCaidas(
      total: caidas.length,
      dias: caidas.map((c) => c.fecha).toSet().length,
      conLesion: caidas.where((c) => c.lesion).length,
    );
  }
}

/// Una zona del mapa del dolor resumida: en cuántos días apareció y con qué
/// intensidad media (1..3) en esos días.
class ResumenZonaDolor {
  final String clave;
  final String etiqueta;
  final int dias;
  final double mediaIntensidad;

  const ResumenZonaDolor({
    required this.clave,
    required this.etiqueta,
    required this.dias,
    required this.mediaIntensidad,
  });
}

/// Resumen del mapa del dolor del periodo: en cuántos días hubo alguna zona
/// con dolor y las zonas, de la más frecuente a la menos.
class ResumenDolor {
  final int dias;
  final List<ResumenZonaDolor> zonas;

  const ResumenDolor({required this.dias, this.zonas = const []});

  bool get vacio => zonas.isEmpty;

  /// Puro: agrega las filas crudas del periodo. Las medias solo cuentan los
  /// días en que la zona tuvo dolor.
  factory ResumenDolor.construir(List<RegistroDolor> registros) {
    final porZona = <String, List<int>>{};
    final fechas = <String>{};
    for (final r in registros) {
      fechas.add(r.fecha);
      (porZona[r.zona] ??= []).add(r.intensidad);
    }
    final zonas = [
      for (final e in porZona.entries)
        ResumenZonaDolor(
          clave: e.key,
          etiqueta: etiquetaZona(e.key),
          dias: e.value.length,
          mediaIntensidad: e.value.reduce((a, b) => a + b) / e.value.length,
        ),
    ]..sort((a, b) {
        final c = b.dias.compareTo(a.dias);
        return c != 0 ? c : a.etiqueta.compareTo(b.etiqueta);
      });
    return ResumenDolor(dias: fechas.length, zonas: zonas);
  }
}

/// Todo lo que necesita el informe de un periodo [desde]..[hasta] (ISO,
/// ambos inclusive).
class DatosInforme {
  final String desde;
  final String hasta;
  final int diasPeriodo;
  final int diasConCheckin;
  final double? mediaAnimo; // 0..2, null si no hubo check-ins
  final double? mediaFatiga; // 0..3, null si no hubo check-ins
  final List<ResumenSintoma> sintomas;
  final List<Brote> brotes;
  final List<ResumenAdherencia> adherencia;
  final ResumenSueno sueno;
  final ResumenFatiga fatiga;
  final ResumenVb vb;
  final ResumenPdds pdds;
  final ResumenCaidas caidas;
  final ResumenDolor dolor;

  const DatosInforme({
    required this.desde,
    required this.hasta,
    required this.diasPeriodo,
    required this.diasConCheckin,
    required this.mediaAnimo,
    required this.mediaFatiga,
    required this.sintomas,
    required this.brotes,
    required this.adherencia,
    this.sueno = const ResumenSueno(noches: 0),
    this.fatiga = const ResumenFatiga(cuestionarios: 0),
    this.vb = const ResumenVb(dias: 0),
    this.pdds = const ResumenPdds(registros: 0),
    this.caidas = const ResumenCaidas(total: 0),
    this.dolor = const ResumenDolor(dias: 0),
  });

  /// No hay nada registrado que contar en el periodo.
  bool get vacio =>
      diasConCheckin == 0 &&
      sintomas.isEmpty &&
      brotes.isEmpty &&
      adherencia.every((a) => a.diasTomado == 0) &&
      sueno.vacio &&
      fatiga.vacio &&
      vb.vacio &&
      pdds.vacio &&
      caidas.vacio &&
      dolor.vacio;

  /// Arma el resumen a partir de las filas crudas del periodo. Puro: no toca
  /// la base ni el reloj.
  factory DatosInforme.construir({
    required String desde,
    required String hasta,
    required int diasPeriodo,
    required List<Checkin> checkins,
    required List<ResumenSintoma> sintomas,
    required List<Brote> brotes,
    required List<Medicamento> medicamentos,
    required Map<int, int> diasTomadoPorMed,
    List<Sueno> suenos = const [],
    List<Mfis5> mfis = const [],
    List<SintomaVb> vb = const [],
    List<Pdds> pdds = const [],
    List<Caida> caidas = const [],
    List<RegistroDolor> dolor = const [],
  }) {
    final adherencia = [
      for (final m in medicamentos)
        ResumenAdherencia(
          nombre: m.nombre,
          tipo: TipoMedicamento.etiqueta(m.tipo),
          claveTipo: m.tipo,
          diasTomado: diasTomadoPorMed[m.id] ?? 0,
          diasPeriodo: diasPeriodo,
        ),
    ];
    return DatosInforme(
      desde: desde,
      hasta: hasta,
      diasPeriodo: diasPeriodo,
      diasConCheckin: checkins.length,
      mediaAnimo: promedio(checkins.map((c) => c.animo)),
      mediaFatiga: promedio(checkins.map((c) => c.fatiga)),
      sintomas: sintomas,
      brotes: brotes,
      adherencia: adherencia,
      sueno: ResumenSueno.construir(suenos),
      fatiga: ResumenFatiga.construir(mfis),
      vb: ResumenVb.construir(vb),
      pdds: ResumenPdds.construir(pdds),
      caidas: ResumenCaidas.construir(caidas),
      dolor: ResumenDolor.construir(dolor),
    );
  }
}

/// Media de una serie, o null si está vacía.
double? promedio(Iterable<num> valores) {
  var suma = 0.0;
  var n = 0;
  for (final v in valores) {
    suma += v;
    n++;
  }
  return n == 0 ? null : suma / n;
}

/// Días entre dos fechas ISO, ambos inclusive (p. ej. 2026-11-01..2026-11-30
/// son 30). Si el orden está invertido, devuelve 0.
int diasInclusive(String desde, String hasta) {
  final d = DateTime.parse(desde);
  final h = DateTime.parse(hasta);
  final n = h.difference(d).inDays + 1;
  return n < 0 ? 0 : n;
}

// Resolutores de etiquetas de datos indexadas (ánimo, fatiga, calor) al idioma
// activo. La capa de datos (data/*.dart) guarda enteros estables; estas
// funciones los traducen en la UI. El informe PDF sigue usando las constantes
// en español de la capa de datos (se localizará aparte, al pasarle el locale).
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../data/sueno.dart';
import 'app_localizations.dart';

/// Fecha larga localizada y capitalizada (p. ej. «Lunes, 7 de diciembre»)
/// según el locale activo. La comparten las pantallas con historial por fecha.
String fechaLargaL10n(BuildContext context, DateTime fecha) {
  final s = DateFormat.MMMMEEEEd(Localizations.localeOf(context).toString())
      .format(fecha);
  return s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);
}

/// Ánimo 0..2 (mal / regular / bien).
String animoL10n(AppLocalizations l, int i) => switch (i) {
      0 => l.animoMal,
      1 => l.animoRegular,
      _ => l.animoBien,
    };

/// Fatiga 0..3 (nada / poca / media / mucha).
String fatigaL10n(AppLocalizations l, int i) => switch (i) {
      0 => l.fatigaNada,
      1 => l.fatigaPoca,
      2 => l.fatigaMedia,
      _ => l.fatigaMucha,
    };

/// Calor 0..3 (nada / algo / bastante / mucho).
String calorL10n(AppLocalizations l, int i) => switch (i) {
      0 => l.calorNada,
      1 => l.calorAlgo,
      2 => l.calorBastante,
      _ => l.calorMucho,
    };

/// Rango de fechas por nº de días (null = «Todo»). Lo comparten Historial e
/// Informe (ver [RangoDias] en `selector_rango.dart`).
String rangoL10n(AppLocalizations l, int? dias) => switch (dias) {
      30 => l.rango30,
      90 => l.rango90,
      180 => l.rango6meses,
      365 => l.rango1ano,
      _ => l.rangoTodo,
    };

/// Intensidad 0..3 de un síntoma (no / leve / moderado / intenso).
String intensidadL10n(AppLocalizations l, int i) => switch (i) {
      0 => l.intensidadNo,
      1 => l.intensidadLeve,
      2 => l.intensidadMod,
      _ => l.intensidadInt,
    };

/// Etiqueta de un síntoma por su clave estable del catálogo
/// (`data/sintomas_catalogo.dart`). Clave desconocida → la propia clave.
String sintomaL10n(AppLocalizations l, String clave) => switch (clave) {
      'hormigueo' => l.sintHormigueo,
      'espasticidad' => l.sintEspasticidad,
      'debilidad' => l.sintDebilidad,
      'temblor' => l.sintTemblor,
      'coordinacion' => l.sintCoordinacion,
      'equilibrio' => l.sintEquilibrio,
      'vertigo' => l.sintVertigo,
      'dolor' => l.sintDolor,
      'abrazo' => l.sintAbrazo,
      'vision_borrosa' => l.sintVisionBorrosa,
      'vision_doble' => l.sintVisionDoble,
      'neuritis' => l.sintNeuritis,
      'niebla' => l.sintNiebla,
      'habla' => l.sintHabla,
      'tragar' => l.sintTragar,
      'vejiga' => l.sintVejiga,
      'intestino' => l.sintIntestino,
      'sexual' => l.sintSexual,
      'sueno' => l.sintSueno,
      'calor' => l.sintCalor,
      _ => clave,
    };

/// Título de una categoría del catálogo de síntomas, por su título en español
/// (clave estable del catálogo). Desconocido → el propio texto.
String categoriaSintomasL10n(AppLocalizations l, String titulo) =>
    switch (titulo) {
      'Neurológico y motor' => l.catNeuroMotor,
      'Visión' => l.catVision,
      'Cognición' => l.catCognicion,
      'Habla y deglución' => l.catHabla,
      'Vejiga, intestino e intimidad' => l.catVejigaIntimidad,
      'Energía y calor' => l.catEnergiaCalor,
      _ => titulo,
    };

/// Etiqueta de la categoría de un brote por su clave estable
/// (`CategoriaBrote`: brote / pseudobrote / vigilar). Desconocida → la clave.
String categoriaBroteL10n(AppLocalizations l, String categoria) =>
    switch (categoria) {
      'brote' => l.broteCatBrote,
      'pseudobrote' => l.broteCatPseudobrote,
      'vigilar' => l.broteCatVigilar,
      _ => categoria,
    };

/// Título del triaje de un brote por su clave estable de categoría.
String broteTituloL10n(AppLocalizations l, String categoria) =>
    switch (categoria) {
      'brote' => l.broteTituloBrote,
      'pseudobrote' => l.broteTituloPseudobrote,
      _ => l.broteTituloVigilar,
    };

/// Consejo del triaje de un brote por su clave estable de categoría.
String broteConsejoL10n(AppLocalizations l, String categoria) =>
    switch (categoria) {
      'brote' => l.broteConsejoBrote,
      'pseudobrote' => l.broteConsejoPseudobrote,
      _ => l.broteConsejoVigilar,
    };

/// Etiqueta corta del nivel PDDS 0..8 (índice estable de `data/pdds.dart`).
String pddsEtiquetaL10n(AppLocalizations l, int n) => switch (n.clamp(0, 8)) {
      0 => l.pddsNivel0,
      1 => l.pddsNivel1,
      2 => l.pddsNivel2,
      3 => l.pddsNivel3,
      4 => l.pddsNivel4,
      5 => l.pddsNivel5,
      6 => l.pddsNivel6,
      7 => l.pddsNivel7,
      _ => l.pddsNivel8,
    };

/// Descripción funcional del nivel PDDS 0..8.
String pddsDescripcionL10n(AppLocalizations l, int n) => switch (n.clamp(0, 8)) {
      0 => l.pddsDesc0,
      1 => l.pddsDesc1,
      2 => l.pddsDesc2,
      3 => l.pddsDesc3,
      4 => l.pddsDesc4,
      5 => l.pddsDesc5,
      6 => l.pddsDesc6,
      7 => l.pddsDesc7,
      _ => l.pddsDesc8,
    };

/// Enunciado del ítem MFIS-5 0..4 (orden estable de `data/mfis5.dart`).
String mfisItemL10n(AppLocalizations l, int i) => switch (i) {
      0 => l.mfisItem0,
      1 => l.mfisItem1,
      2 => l.mfisItem2,
      3 => l.mfisItem3,
      _ => l.mfisItem4,
    };

/// Etiqueta de respuesta MFIS-5 0..4 (nunca … casi siempre).
String mfisRespuestaL10n(AppLocalizations l, int i) => switch (i) {
      0 => l.mfisResp0,
      1 => l.mfisResp1,
      2 => l.mfisResp2,
      3 => l.mfisResp3,
      _ => l.mfisResp4,
    };

/// Circunstancia de una caída por su clave estable (`data/caida.dart`), o
/// «Sin especificar» si es null. Clave desconocida → la propia clave.
String circunstanciaCaidaL10n(AppLocalizations l, String? clave) =>
    switch (clave) {
      null => l.caidasSinEspecificar,
      'equilibrio' => l.caidaEquilibrio,
      'pierna' => l.caidaPierna,
      'tropiezo' => l.caidaTropiezo,
      'mareo' => l.caidaMareo,
      'fatiga' => l.caidaFatiga,
      'otro' => l.caidaOtro,
      _ => clave,
    };

/// Etiqueta de la escala de vejiga/intestino 0..3 (sin molestias … marcado).
String escalaVbL10n(AppLocalizations l, int i) => switch (i) {
      0 => l.vbEscala0,
      1 => l.vbEscala1,
      2 => l.vbEscala2,
      _ => l.vbEscala3,
    };

/// Tipo de medicamento por su clave estable (`TipoMedicamento`:
/// tme / esteroide / sintomatico). Clave desconocida → la propia clave.
String tipoMedL10n(AppLocalizations l, String tipo) => switch (tipo) {
      'tme' => l.medTipoTme,
      'esteroide' => l.medTipoEsteroide,
      'sintomatico' => l.medTipoSintomatico,
      _ => tipo,
    };

/// Valoración orientativa del sueño (`CalidadSueno`) al idioma activo.
String calidadSuenoL10n(AppLocalizations l, CalidadSueno c) => switch (c) {
      CalidadSueno.bueno => l.calBueno,
      CalidadSueno.aceptable => l.calAceptable,
      CalidadSueno.justo => l.calJusto,
      CalidadSueno.malo => l.calMalo,
    };

/// Zona de inyección por su valor estable en español (`sitiosInyeccion` de
/// `data/inyeccion.dart`). Texto libre o desconocido → el propio valor.
String sitioInyeccionL10n(AppLocalizations l, String sitio) => switch (sitio) {
      'Muslo izquierdo' => l.inyMusloIzq,
      'Muslo derecho' => l.inyMusloDer,
      'Abdomen izquierdo' => l.inyAbdomenIzq,
      'Abdomen derecho' => l.inyAbdomenDer,
      'Brazo izquierdo' => l.inyBrazoIzq,
      'Brazo derecho' => l.inyBrazoDer,
      'Glúteo izquierdo' => l.inyGluteoIzq,
      'Glúteo derecho' => l.inyGluteoDer,
      _ => sitio,
    };

/// «hoy», «ayer», «hace N días» o «nunca» a partir de una fecha ISO, al idioma
/// activo. Reemplaza al `desdeTexto` en español de la pantalla de inyección.
String desdeTextoL10n(AppLocalizations l, String? fechaIso, [DateTime? ahora]) {
  if (fechaIso == null) return l.inyNunca;
  final hoy = ahora ?? DateTime.now();
  final d = DateTime.parse(fechaIso);
  final dias = DateTime(hoy.year, hoy.month, hoy.day)
      .difference(DateTime(d.year, d.month, d.day))
      .inDays;
  if (dias <= 0) return l.inyHoy;
  if (dias == 1) return l.inyAyer;
  return l.inyHaceDias(dias);
}

/// Intensidad del dolor 0..3 (sin dolor … intenso).
String escalaDolorL10n(AppLocalizations l, int i) => switch (i) {
      0 => l.escDolor0,
      1 => l.escDolor1,
      2 => l.escDolor2,
      _ => l.escDolor3,
    };

/// Etiqueta de una zona del mapa del dolor por su clave estable
/// (`zonasCuerpo` de `data/dolor_mapa.dart`). Desconocida → la propia clave.
String zonaDolorL10n(AppLocalizations l, String clave) => switch (clave) {
      'cabeza' => l.zdCabeza,
      'cuello' => l.zdCuello,
      'hombro_izq' => l.zdHombroIzq,
      'hombro_der' => l.zdHombroDer,
      'pecho' => l.zdPecho,
      'brazo_izq' => l.zdBrazoIzq,
      'brazo_der' => l.zdBrazoDer,
      'abdomen' => l.zdAbdomen,
      'mano_izq' => l.zdManoIzq,
      'mano_der' => l.zdManoDer,
      'muslo_izq' => l.zdMusloIzq,
      'muslo_der' => l.zdMusloDer,
      'rodilla_izq' => l.zdRodillaIzq,
      'rodilla_der' => l.zdRodillaDer,
      'pierna_izq' => l.zdPiernaIzq,
      'pierna_der' => l.zdPiernaDer,
      'pie_izq' => l.zdPieIzq,
      'pie_der' => l.zdPieDer,
      'nuca' => l.zdNuca,
      'espalda_alta' => l.zdEspaldaAlta,
      'espalda_media' => l.zdEspaldaMedia,
      'lumbar' => l.zdLumbar,
      'gluteo_izq' => l.zdGluteoIzq,
      'gluteo_der' => l.zdGluteoDer,
      'gemelo_izq' => l.zdGemeloIzq,
      'gemelo_der' => l.zdGemeloDer,
      _ => clave,
    };

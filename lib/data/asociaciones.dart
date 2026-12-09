/// Asociaciones de esclerosis múltiple en España, para la pantalla
/// «Asociaciones». Fuente: Esclerosis Múltiple España (conlaem.es/asociaciones)
/// y AEDEM-COCEMFE. Datos de contacto públicos; solo España de momento.
/// Lista estática: no se envía nada a internet salvo abrir el enlace o llamar
/// cuando la persona lo pulsa.
library;

/// Una asociación: [nombre], [lugar] (ciudad/provincia), [telefono] para
/// llamar (null si no hay) y [web] para abrir (null si no hay).
class Asociacion {
  final String nombre;
  final String lugar;
  final String? telefono;
  final String? web;

  const Asociacion({
    required this.nombre,
    required this.lugar,
    this.telefono,
    this.web,
  });

  /// El teléfono en crudo para un `tel:` (solo dígitos y «+»).
  String? get telUri {
    final t = telefono;
    if (t == null) return null;
    return t.replaceAll(RegExp(r'[^0-9+]'), '');
  }
}

/// Todas las asociaciones, ordenadas por nombre. Para filtrar por texto en la
/// pantalla.
const List<Asociacion> asociacionesEs = [
  Asociacion(
    nombre: 'Asociación Española de Esclerosis Múltiple (AEDEM-COCEMFE)',
    lugar: 'Madrid',
    telefono: '+34 914481305',
    web: 'https://aedem.org/',
  ),
  Asociacion(
    nombre: 'Esclerosis Múltiple España (EME)',
    lugar: 'Madrid',
    telefono: '+34 914410159',
    web: 'https://esclerosismultiple.com/',
  ),
  Asociacion(
    nombre: 'Fundación Madrid contra la Esclerosis Múltiple (FEMM)',
    lugar: 'Madrid',
    telefono: '+34 913993245',
    web: 'https://www.femmadrid.org/',
  ),
  Asociacion(
    nombre: 'Asociación Asturiana de Esclerosis Múltiple (AADEM)',
    lugar: 'Oviedo, Asturias',
    telefono: '+34 985288039',
    web: 'https://www.teaming.net/asociacionasturianadeesclerosismultiple',
  ),
  Asociacion(
    nombre: 'Asociación Balear de Esclerosis Múltiple (ABDEM)',
    lugar: 'Palma, Islas Baleares',
    telefono: '+34 971229388',
    web: 'https://www.abdem.es/',
  ),
  Asociacion(
    nombre: 'Asociación Burgalesa de Esclerosis Múltiple (ASBEM)',
    lugar: 'Miranda de Ebro, Burgos',
    telefono: '+34 947310322',
    web: 'https://www.asbemmiranda.org/',
  ),
  Asociacion(
    nombre: 'Asociación Cántabra de Esclerosis Múltiple (ACDEM)',
    lugar: 'Santander, Cantabria',
    telefono: '+34 942338622',
    web: 'https://esclerosismultiplecantabria.org/',
  ),
  Asociacion(
    nombre: 'Asociación Catalana de Esclerosis Múltiple J. M. Charcot',
    lugar: 'Barcelona',
    telefono: '+34 932289699',
  ),
  Asociacion(
    nombre: 'Asociación Compostelana de Esclerosis Múltiple (ACEM)',
    lugar: 'Santiago de Compostela, A Coruña',
    telefono: '+34 981575240',
    web: 'http://www.acemsantiago.org/',
  ),
  Asociacion(
    nombre: 'Asociación Cordobesa de Esclerosis Múltiple (ACODEM)',
    lugar: 'Córdoba',
    telefono: '+34 957468183',
    web: 'https://acodem.es/',
  ),
  Asociacion(
    nombre: 'Asociación Coruñesa de Esclerosis Múltiple (ACEM)',
    lugar: 'A Coruña',
    telefono: '+34 981240985',
    web: 'https://acemesclerosis.org/',
  ),
  Asociacion(
    nombre: 'Asociación de Afectados de EM de la Vega Baja (AADEM)',
    lugar: 'Benejúzar, Alicante',
    telefono: '+34 605270332',
    web: 'http://www.aademvegabaja.org/',
  ),
  Asociacion(
    nombre: 'Asociación de Afectados y Familiares de EM de Burgos (AFAEM)',
    lugar: 'Burgos',
    telefono: '+34 947207946',
    web: 'https://www.esclerosismultipleburgos.org/',
  ),
  Asociacion(
    nombre: 'Asociación de Enfermos de EM de Elche y Crevillente (AEMEC)',
    lugar: 'Elche, Alicante',
    telefono: '+34 647453345',
    web: 'http://www.aemec.es/',
  ),
  Asociacion(
    nombre: 'Asociación de Enfermos y Familiares de EM del Corredor de Henares',
    lugar: 'Alcalá de Henares, Madrid',
    telefono: '+34 677513692',
    web: 'https://www.aefemhenares.com/',
  ),
  Asociacion(
    nombre: 'Asociación de Esclerosis Múltiple Abulense',
    lugar: 'Ávila',
    telefono: '+34 920220217',
    web: 'http://www.ademavila.com/',
  ),
  Asociacion(
    nombre: 'Asociación de Esclerosis Múltiple Campo de Gibraltar (ADEMCG)',
    lugar: 'La Línea de la Concepción, Cádiz',
    telefono: '+34 956176428',
    web: 'https://www.ademcg.org/',
  ),
  Asociacion(
    nombre: 'Asociación de Esclerosis Múltiple de Albacete (ADEM-AB)',
    lugar: 'Albacete',
    telefono: '+34 967500425',
    web: 'https://emalbacete.es/',
  ),
  Asociacion(
    nombre: 'Asociación de Esclerosis Múltiple Onubense (ADEMO)',
    lugar: 'Huelva',
    telefono: '+34 959233704',
    web: 'http://www.esclerosismultiplehuelva.org/',
  ),
  Asociacion(
    nombre: 'Asociación de EM Virgen de los Desamparados',
    lugar: 'Valencia',
    telefono: '+34 963800962',
    web: 'http://ademva.es/',
  ),
  Asociacion(
    nombre: 'Asociación de Getafe de Esclerosis Múltiple (AGEDEM)',
    lugar: 'Getafe, Madrid',
    telefono: '+34 916966792',
    web: 'https://agedem.wordpress.com/',
  ),
  Asociacion(
    nombre: 'Asociación de la Comunidad Valenciana de EM (ACVEM)',
    lugar: 'Valencia',
    telefono: '+34 963562820',
    web: 'https://www.acvem.org/',
  ),
  Asociacion(
    nombre: 'Asociación de Xàtiva contra la Esclerosis Múltiple (AXEM)',
    lugar: 'Xàtiva, Valencia',
    telefono: '+34 962047556',
    web: 'https://axem13.org/',
  ),
  Asociacion(
    nombre: "Asociación d'Esclerosi Múltiple de Castelló (AEMC)",
    lugar: 'Castelló de la Plana',
    telefono: '+34 964246168',
    web: 'https://aemc.org.es/',
  ),
  Asociacion(
    nombre: 'Asociación Esclerosis Múltiple Área III (AEMA III)',
    lugar: 'Lorca, Murcia',
    telefono: '+34 689333202',
    web: 'https://aema3.org/',
  ),
  Asociacion(
    nombre: 'Asociación Granadina de Esclerosis Múltiple (AGDEM)',
    lugar: 'Armilla, Granada',
    telefono: '+34 958572448',
    web: 'http://www.agdem.es/',
  ),
  Asociacion(
    nombre: 'Asociación Jiennense de Esclerosis Múltiple "Virgen del Carmen"',
    lugar: 'Jaén',
    telefono: '+34 675250989',
    web: 'https://www.ajdem.org/',
  ),
  Asociacion(
    nombre: 'Asociación Leonesa de Esclerosis Múltiple (ALDEM)',
    lugar: 'León',
    telefono: '+34 987226699',
    web: 'https://esclerosismultipleleon.es/',
  ),
  Asociacion(
    nombre: 'Asociación Marbella-San Pedro Esclerosis Múltiple',
    lugar: 'Marbella, Málaga',
    telefono: '+34 952859672',
    web: 'https://www.asociacionesclerosismultiplenuevoamanecer.com/',
  ),
  Asociacion(
    nombre: 'Asociación Mostoleña de Esclerosis Múltiple (AMDEM)',
    lugar: 'Móstoles, Madrid',
    telefono: '+34 916643880',
    web: 'http://www.amdem.org/',
  ),
  Asociacion(
    nombre: 'Asociación Murciana de Esclerosis Múltiple',
    lugar: 'Murcia',
    telefono: '+34 968240411',
    web: 'https://www.amdem.es/',
  ),
  Asociacion(
    nombre: 'Asociación Navarra de Esclerosis Múltiple (ADEMNA) – Pamplona',
    lugar: 'Ansoáin, Navarra',
    telefono: '+34 948384396',
    web: 'https://esclerosismultiplenavarra.com/',
  ),
  Asociacion(
    nombre: 'Asociación Orensana de Esclerosis Múltiple (AODEMPER)',
    lugar: 'Ourense',
    telefono: '+34 988252251',
    web: 'https://aodemper.com/',
  ),
  Asociacion(
    nombre: 'Asociación Oscense de Esclerosis Múltiple (AODEM)',
    lugar: 'Huesca',
    telefono: '+34 974245660',
    web: 'http://aodem.org/',
  ),
  Asociacion(
    nombre: 'Asociación Palentina de Esclerosis Múltiple (APEM)',
    lugar: 'Palencia',
    telefono: '+34 979100150',
    web: 'https://esclerosismultiplepalencia.com/',
  ),
  Asociacion(
    nombre: 'Asociación Provincial de EM de Las Palmas (APEM)',
    lugar: 'Las Palmas de Gran Canaria',
    telefono: '+34 928241516',
    web: 'https://www.apemlaspalmas.org/',
  ),
  Asociacion(
    nombre: 'Asociación Riojana de Esclerosis Múltiple (ARDEM)',
    lugar: 'Logroño, La Rioja',
    telefono: '+34 941214658',
    web: 'https://www.ardem.es/',
  ),
  Asociacion(
    nombre: 'Asociación Salmantina de Esclerosis Múltiple (ASDEM)',
    lugar: 'Salamanca',
    telefono: '+34 923240101',
    web: 'https://www.asdem.org/',
  ),
  Asociacion(
    nombre: 'Asociación Segoviana de Esclerosis Múltiple (ASGEM)',
    lugar: 'Segovia',
    telefono: '+34 620607860',
    web: 'https://www.segoviaesclerosis.org/',
  ),
  Asociacion(
    nombre: 'Asociación Sevillana de Esclerosis Múltiple (ASEM)',
    lugar: 'Sevilla',
    telefono: '+34 954513999',
    web: 'https://www.emsevilla.es/',
  ),
  Asociacion(
    nombre: 'Asociación Talaverana de Esclerosis Múltiple (ATAEM)',
    lugar: 'Talavera de la Reina, Toledo',
    telefono: '+34 925808724',
    web: 'https://www.ataem.es/',
  ),
  Asociacion(
    nombre: 'Asociación Tinerfeña de Esclerosis Múltiple (ATEM)',
    lugar: 'Tenerife',
    telefono: '+34 922201699',
    web: 'http://atemtenerife.org/',
  ),
  Asociacion(
    nombre: 'Asociación Turolense de Esclerosis Múltiple (ATUEM)',
    lugar: 'Teruel',
    telefono: '+34 625166391',
    web: 'https://atuem.es/',
  ),
  Asociacion(
    nombre: 'Asociación Vallisoletana de Esclerosis Múltiple (AVEM)',
    lugar: 'Valladolid',
    telefono: '+34 983260458',
    web: 'https://www.emvalladolid.es/',
  ),
  Asociacion(
    nombre: 'Asociación Viguesa de Esclerosis Múltiple (AVEMPO)',
    lugar: 'Vigo, Pontevedra',
    telefono: '+34 986298865',
    web: 'https://avempo.org/',
  ),
  Asociacion(
    nombre: 'Asociación Zamorana de Esclerosis Múltiple (AZDEM)',
    lugar: 'Zamora',
    telefono: '+34 980671204',
    web: 'https://azdemzamora.es/',
  ),
  Asociacion(
    nombre: 'Asociación Gaditana de Esclerosis Múltiple (AGDEM)',
    lugar: 'Jerez de la Frontera, Cádiz',
    telefono: '+34 956335978',
    web: 'https://ademcadiz.org/',
  ),
  Asociacion(
    nombre: "Associació Catalana La Llar de l'Afectat d'Esclerosi Múltiple",
    lugar: 'Barcelona',
    telefono: '+34 934249567',
    web: 'http://www.lallar.org/',
  ),
  Asociacion(
    nombre: 'Esclerosis Múltiple Euskadi',
    lugar: 'Bilbao, Bizkaia',
    telefono: '+34 944765138',
    web: 'https://www.esclerosismultipleeuskadi.org/',
  ),
  Asociacion(
    nombre: 'Esclerosis Múltiple Navarra – Tudela',
    lugar: 'Tudela, Navarra',
    telefono: '+34 948384396',
    web: 'https://esclerosismultiplenavarra.com/',
  ),
  Asociacion(
    nombre: 'Esclerosis Múltiple – Asociación de Girona (FEM)',
    lugar: 'Salt, Girona',
    telefono: '+34 972186911',
    web: 'https://www.fem.es/es/donde-estamos/girona/',
  ),
  Asociacion(
    nombre: 'Esclerosis Múltiple – Asociación de Lleida (FEM)',
    lugar: 'Lleida',
    telefono: '+34 973701227',
    web: 'https://www.fem.es/on-som/lleida/',
  ),
  Asociacion(
    nombre: 'Esclerosis Múltiple – Asociación de Tarragona (FEM)',
    lugar: 'Reus, Tarragona',
    telefono: '+34 977128024',
    web: 'http://www.fem.es/tarragona',
  ),
  Asociacion(
    nombre: 'Federación de Asociaciones de EM de Andalucía (FEDEMA)',
    lugar: 'Sevilla',
    telefono: '+34 954523811',
    web: 'https://fedema.es/',
  ),
  Asociacion(
    nombre: 'Federación de Asociaciones de EM de Madrid (FADEMM)',
    lugar: 'Madrid',
    telefono: '+34 911444969',
    web: 'http://fademm.org/',
  ),
  Asociacion(
    nombre: 'Federación Gallega de Esclerosis Múltiple (FEGADEM)',
    lugar: 'Santiago de Compostela, A Coruña',
    telefono: '+34 604050773',
    web: 'https://esclerosismultiplegalicia.org/',
  ),
  Asociacion(
    nombre: 'Fundación CEMCAT',
    lugar: 'Barcelona',
    telefono: '+34 931751555',
    web: 'https://www.fcemcat.com/',
  ),
  Asociacion(
    nombre: 'Fundación Esclerosis Múltiple (FEM)',
    lugar: 'Barcelona',
    telefono: '+34 932289699',
    web: 'https://www.fem.es/',
  ),
  Asociacion(
    nombre: 'Fundación Esclerosis Múltiple Aragón (FADEMA)',
    lugar: 'Zaragoza',
    telefono: '+34 976742767',
    web: 'http://www.fadema.org/',
  ),
  Asociacion(
    nombre: 'Fundación GAEM',
    lugar: 'Barcelona',
    telefono: '+34 935190300',
    web: 'https://fundaciongaem.org/',
  ),
  Asociacion(
    nombre: 'Fundación Vasca de EM Eugenia Epalza',
    lugar: 'Bilbao, Bizkaia',
    telefono: '+34 944765138',
    web: 'https://www.esclerosismultipleeuskadi.org/',
  ),
];

# Validación del triaje de brotes contra fuente clínica

> SPEC §13/§14, regla 2 (verificar antes de afirmar; no deducir de memoria).
> Fecha: 2026-12-03. Autor: Borja Ahijado Ventura. **No es asesoramiento
> médico:** este documento justifica, con fuentes, la lógica *orientativa* de la
> app; el triaje nunca diagnostica.

## Fuentes leídas

1. **Cleveland Clinic (Mellen Center)** — «Relapse Management in Multiple
   Sclerosis», página para clínicos.
   <https://my.clevelandclinic.org/departments/neurological/depts/multiple-sclerosis/ms-approaches/relapse-management-ms>
2. **Weill Cornell Medicine MS Center** — «Understanding MS Relapse Versus
   Pseudo-Relapse – and When to Call Your MS Care Team» (Dra. U. Kaunzner,
   16/03/2026).
   <https://mscenter.weillcornell.org/node/1957>
3. **MS Association of America (MSAA)** — «What is a "pseudoexacerbation"?»
   (MS Relapse Toolkit, act. 26/02/2025).
   <https://mymsaa.org/publications/ms-relapse-toolkit/pseudoexacerbation/>

Apoyo adicional (búsqueda): VA MS Centers of Excellence y Novartis/NMSS
coinciden en los mismos criterios.

## Qué dicen (consenso)

- **Brote (recaída):** síntoma **nuevo o que empeora**, de duración **≥ 24 h**,
  **en ausencia de fiebre o infección**, por inflamación nueva del SNC.
  Cleveland Clinic: «*at least 24 hours in the absence of fever or infection*».
  Weill Cornell matiza «**24–48 h**, sin otra explicación como infección o
  fiebre». (El criterio de «≥ 30 días desde el brote anterior» aparece en otras
  fuentes, no en estas dos.)
- **Pseudobrote (pseudoexacerbación):** empeoramiento **temporal** de síntomas
  **existentes** por un **desencadenante**, sin daño nuevo; mejora al corregir la
  causa. Desencadenantes nombrados: **infección (muy a menudo de orina/UTI),
  fiebre, calor (fenómeno de Uhthoff), ejercicio, estrés, agotamiento, mal
  sueño**. MSAA: «*even a minor infection and slight increase in temperature can
  cause symptoms*». Suele remitir en ~24 h al quitar el desencadenante.
- **Un desencadenante no descarta un brote.** Cleveland Clinic: «*An infection or
  other derangement does not exclude a concomitant relapse, but identification
  and correction of the possible trigger should be managed before the relapse is
  treated*».
- **Cuándo llamar (Weill Cornell):** ante síntomas nuevos o claramente peores
  **> 24 h**, sobre todo **sin desencadenante** evidente; o de **aparición
  brusca** (horas/de un día para otro), graves o que limitan la vida diaria
  (**visión, caminar, debilidad importante, equilibrio**). «*Even when a
  pseudo-relapse is suspected, it is always reasonable to call.*» Cambio
  neurológico muy brusco o grave → urgencias.

## Nuestro triaje antes vs. después

`evaluarBrote` tiene tres salidas por tres preguntas. La validación confirmó
lo correcto y destapó un hueco:

| Qué | Antes | Tras validar |
|---|---|---|
| Umbral de 24 h | ✔ correcto | igual |
| «Sin fiebre + nuevo + >24 h → brote» | ✔ correcto | «sin **desencadenante**» (más preciso) |
| «<24 h → vigilar» | ✔ correcto | igual, + «si es muy brusco o grave, no esperes» |
| **Desencadenante de pseudobrote** | ❌ solo preguntaba **fiebre** | ahora **fiebre, infección o calor/ejercicio (Uhthoff)** |
| Fiebre descarta brote | ❌ implícito (siempre pseudobrote) | el consejo avisa: **no lo descarta**; llamar si intenso/persiste |
| Señales de alarma | ✔ tenía (visión, debilidad, habla, tragar) | + **caminar, equilibrio** y **aparición brusca** |

**El hueco clave:** un empeoramiento por **calor sin fiebre** (Uhthoff) se
clasificaba como «brote», cuando clínicamente es el pseudobrote más típico — y
justo lo que la SPEC marca como «variable de primera clase». Corregido:
la primera pregunta ahora cubre los desencadenantes de pseudobrote, no solo la
fiebre. (Cambio en `lib/data/brote.dart`; la columna de BD sigue llamándose
`fiebre` por compatibilidad, pero representa «había un desencadenante».)

## Límites (honestos)

- El triaje **no es un dispositivo médico** ni un protocolo clínico; orienta.
- No implementa la regla de «≥ 30 días desde el brote anterior» (se registran
  fechas, pero no se usa para clasificar).
- Un único booleano agrupa todos los desencadenantes (fiebre/infección/calor…);
  el detalle lo escribe la persona en la nota.
- Las fuentes 1–3 son de calidad (hospital universitario, clínica de referencia,
  asociación de pacientes), pero **no** son una guía oficial (p. ej. NICE o un
  consenso ECTRIMS); para un uso más formal, contrastar con una de esas.

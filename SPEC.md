# Diario EM — Especificación v1

> Nombre **confirmado** (06/12/2026): **«Diario EM»** (dice lo que hace —un diario— sin prometer
> diagnóstico, como la lección de *Origen Visible* frente a *Made in Spain Verificado*).
> Carpeta: `CBGR-EM/`. Identificador de paquete propuesto: `com.cbgrstudios.diarioem`
> (definitivo tras publicar; el nombre visible se edita después en Play Console).
> Fecha: 2026-12-02. Autor: Borja Ahijado Ventura.

## 1. Objetivo

Diario de autoseguimiento para personas con **esclerosis múltiple**, que convierte el registro
diario en **correlaciones reproducibles** («tu espasticidad fue mayor los días de >28 °C») y en
un **PDF claro para el neurólogo**. Local, offline y honesto; sin modelo de tokens.

**En una frase:** gratis y sin límite, toda la app —registrar, leer tus datos, el informe
clínico y los extras—, sin cuenta ni servidor. Una donación opcional («invita a un café»)
ayuda a sostener el desarrollo pero no desbloquea nada. Nunca se bloquea el acceso a datos ya
registrados.

## 2. La app de referencia y qué invertimos

Base analizada: *Multiple Sclerosis Journey* (Health Journey Labs / Onrival LLC), 4,1★ con 65
opiniones y 500+ descargas en Google Play (la descripción presume de «200.000 usuarios» y «20
idiomas» — inflado). Es una **plantilla genérica reskineada por enfermedad** (el mismo estudio
publica Allergy/Glucose/Depression/Pregnancy Journey).

Sus tres fallos reales, según sus reseñas, y nuestra respuesta:

| Fallo de la app base (reseña real) | Nuestra decisión |
|---|---|
| «tokens muy limitados… hay que pagar para desbloquear… NO CARGA los planes de paga» | **Sin tokens.** Todo gratis y offline, sin desbloqueos; donación opcional que no da ventajas. |
| «siempre me pone cosas completamente distintas en el informe» (IA que alucina) | **Motor de correlación local y determinista**, no un LLM remoto: mismo dato → misma frase, verificable. |
| Plantilla genérica, no específica de EM | **Profundidad de EM real:** PDDS, rotación de zonas de inyección, pseudobrote por calor, seguimiento de RMN/TME. |

## 3. Usuario y contexto de diseño

La EM impone restricciones que mandan sobre todo el diseño:
- **Fatiga crónica** → el registro diario debe costar **1 toque**, no un formulario de 80 campos.
- **Temblor y debilidad de manos** → objetivos táctiles **≥ 48 dp**, entrada por voz, nada de
  gestos finos ni arrastres de precisión.
- **Niebla cognitiva** → una tarea por pantalla, lenguaje llano, sin jerga.
- **Sensibilidad al calor (fenómeno de Uhthoff)** → el calor es una **variable de primera
  clase**, no una casilla más.

## 4. Alcance

### v1 (MVP) — lo que se construye primero
Check-in diario de 1 toque · registro detallado opcional · medicación/TME con recordatorios ·
registro de brotes con triaje pseudobrote/brote · motor de correlación local · export PDF ·
historial y gráficas · todo **offline, local-first, sin cuenta de usuario**.

### Futuro (no en v1, anotado para no reinventarlo)
Integración meteorológica automática por ubicación · escala PDDS periódica · mapa corporal de
inyecciones con aviso de lipoatrofia · widget de pantalla de inicio y Quick Settings tile ·
backup/restore cifrado · recordatorios de infusión · más idiomas.

## 5. Pantallas (v1)

1. **Inicio / Hoy.** Lo primero al abrir. Un botón grande **«¿Cómo estás hoy?»** (check-in de
   1 toque: 😣😐🙂 + fatiga 0–3) y, debajo, la banda del motor de correlación con el *insight*
   del día. Accesos: Registrar, Medicación, Brote, Historial.
2. **Check-in rápido.** Estado general + fatiga + un «¿algo hoy?» opcional. Guarda y vuelve.
   Esto es lo que se usa a diario; todo lo demás es opcional.
3. **Registro detallado** (opcional, plegado por categorías): neurológico/motor (parestesia,
   espasticidad, equilibrio, debilidad), visión (borrosa, diplopía), cognición («niebla»),
   sueño, calor/temperatura, estrés/ánimo, hidratación, actividad suave. Cada categoría se
   despliega solo si el usuario quiere; por defecto cerrado.
4. **Medicación y TME.** Esquemas de Terapias Modificadoras de la Enfermedad, esteroides,
   sintomáticos; recordatorios; registro de adherencia. (Mapa de inyección → futuro.)
5. **Registro de brotes.** Documenta un pico neurológico con **triaje guiado**: ¿fiebre/infección?
   ¿>24 h? ¿síntoma nuevo? → distingue **pseudobrote por calor/infección** de **brote real** y
   muestra «qué hacer / cuándo llamar al neurólogo». Nunca diagnostica.
6. **Historial y gráficas.** Tendencias de síntomas, fatiga y calor en el tiempo; lista de
   brotes; filtro por rango de fechas.
7. **Informe para el neurólogo (PDF).** Resumen del periodo con gráficas y correlaciones, listo
   para compartir o imprimir. **Gratis, como toda la app.**
8. **Mi equipo de atención.** Contactos de neurólogo/fisio/especialista (solo almacenamiento
   local, un toque para llamar).
9. **Ajustes.** Idioma, tema (oscuro/alto contraste), recordatorios, **borrar mis datos**,
   backup/restore, texto legal, «no es un dispositivo médico».

## 6. Modelo de datos (local-first)

- **SQLite en el dispositivo** (Drift/`sqflite`), sin backend, sin cuenta de usuario — como se
  decidió en Origen Visible: coste cero, nada sale del móvil, resuelve el formulario «Datos de
  inicio de sesión» de Play.
- Tablas núcleo: `checkin_diario`, `sintoma` (tipo + intensidad 0–3 + fecha), `medicacion` y
  `toma`, `brote` (con resultado del triaje), `contacto_atencion`, `ajustes`.
- Migraciones versionadas desde la v1 (lección de Origen Visible: nunca borrar datos del
  usuario en una migración).
- **Backup/restore** = fichero cifrado que exporta/importa el usuario; él controla sus datos.

## 7. Motor de correlación (la «IA», hecha honesta)

- **Determinista y en el dispositivo**: correlación por rangos (Spearman) entre una variable de
  entorno/conducta (calor, sueño, estrés) y un síntoma, sobre una ventana temporal.
- Habla **siempre con el dato detrás**: «tu espasticidad fue mayor los días con >28 °C (7 de 9
  días que registraste)». Nunca una frase generada que cambia en cada informe.
- **Umbral mínimo de datos** antes de afirmar nada (p. ej. ≥ 10 días con registro); por debajo,
  «aún no hay datos suficientes». Nunca un porcentaje de certeza que se lea como sello médico
  (lección directa de Origen Visible).
- Coste cero por uso → **por eso no hay tokens**. Si en el futuro se añade un chat, va aparte y
  etiquetado como orientativo, nunca como fuente del informe clínico.

## 8. Monetización — sin tokens

- **Gratis para siempre y offline:** toda la app, el **informe PDF para el neurólogo incluido**.
  Registrar y **leer tus propios datos nunca se bloquea** (el error capital de la app base).
- **Sin Play Billing ni suscripción:** la app no tiene servidor ni costes recurrentes, así que
  no hay nada que cobrar. El único coste real es la cuenta de desarrollador de Google Play
  (25 $, pago único).
- **Donación opcional** («invita a un café», enlace de Ko-fi en Ajustes → Apoyar): abre un
  enlace externo y **no desbloquea nada**, por eso queda fuera de Play Billing y de su IVA.
  Constante `kKofiUrl` en `pantalla_ajustes.dart`, vacía hasta tener la cuenta.
- Decisión del 06/12 (ver `Projects/ESTADO.md`): se retiró el seam `Premium`/`esPro`.

## 9. Privacidad y legal

- Datos **100 % locales por defecto**; sin recopilación ni compartición con terceros (coincide
  con lo que la propia app base declara en Play, pero aquí es real por diseño).
- **Cero scripts de terceros** (regla 7 de la casa): sin SDKs de analítica/publicidad; si hay
  analítica, local y opt-in, como en CBGR-MMA.
- **Política de privacidad** en URL pública enlazada desde la app (Play la exige a todas).
  Hecho (06/12): `legal/privacidad.html`, hospedada en GitHub Pages (`legal.cbgrstudios.com`) y
  enlazada desde Ajustes. Falta solo el registro DNS (acción de Borja).
- Aviso visible **«No es un dispositivo médico»** y disclaimer en el triaje de brotes.
- Cumplir lo que promete la landing debe existir en el código, y al revés (regla 4).

## 10. Accesibilidad (requisito, no adorno)

Objetivos ≥ 48 dp · **entrada por voz/dictado** · TalkBack · tamaños de fuente escalables ·
modo oscuro y alto contraste · háptica suave de confirmación · reducir toques al mínimo · una
tarea por pantalla. Es la ventaja competitiva frente a la plantilla genérica.

## 11. Stack técnico

- **Flutter + Material 3** (consistente con AppMIS/WellMotor y con iOS gratis), Riverpod,
  go_router, Drift/`sqflite`, generación de PDF local.
- Permisos mínimos (como Origen Visible: nada que no se use). Ubicación/meteorología solo si se
  añade esa función en el futuro y con permiso explícito.
- R8 activado (obligatorio en Play desde feb 2027).

## 12. Criterio de éxito de la v1 (regla 3)

**«La v1 está terminada cuando»**, todo comprobable:
1. Un usuario registra el check-in diario en **≤ 2 toques** desde abrir la app.
2. Tras ≥ **21** días de datos (suelo elegido midiendo, §13), el motor emite **al menos una correlación** con su «N de
   X días» y **cero afirmaciones** por debajo del umbral.
3. El **PDF** se genera en el dispositivo, sin red, y abre bien en un visor estándar.
4. `flutter analyze` limpio, pruebas en verde (incluidas pruebas del motor contra SQLite real),
   APK compila con permisos mínimos.
5. Las propiedades del documento PDF llevan a **Borja Ahijado Ventura** como autor.

## 13. Medir antes de construir (regla 1)

Números de los que depende la viabilidad y que **nadie ha medido todavía**:
- **¿Es defendible la correlación de Spearman con los pocos datos que registra un usuario real
  al mes?** **MEDIDO (2026-12-03, `test/simulacion_motor_test.dart`):** con 8 pares candidatos y
  datos escasos, el suelo original (10 días, |rho| 0,5) inventaba un patrón **~44 % de las veces
  con puro ruido**. Subido a **21 días y |rho| 0,6** → falso positivo ~2-3 % en el suelo y <0,5 %
  con más datos, conservando potencia de sobra para efectos reales (Uhthoff). Es el corazón del producto.
- **[Triaje de brote: VALIDADO el 03/12 contra fuente clínica, ver `VALIDACION-TRIAJE.md`.]**
  Validar la **escala PDDS** (aún no construida) y el árbol de triaje de brote con una fuente clínica fiable (no de
  memoria), igual que se exigió con las denominaciones de Origen Visible.
- Monetización **decidida (06/12): gratis + donación opcional (Ko-fi)**, sin Play Billing; ya
  no hay comisión ni IVA que confirmar.

## 14. Decisiones abiertas / pendientes

- [x] **Nombre confirmado (06/12): «Diario EM»** — comprobado en TMview (OEPM/EUIPO): sin marca
      idéntica, y sin app homónima en Google Play. Descriptivo y de bajo riesgo. Clearance formal
      por un agente solo si se decide registrar la marca.
- [x] **Monetización decidida (06/12):** gratis + donación opcional (Ko-fi); sin Play Billing.
- [x] Medir la fiabilidad del motor de correlación con datos simulados realistas. **Hecho
      (03/12): falso positivo 44 % (10 días/|rho| 0,5) → ~2-3 %; suelo subido a 21 días / |rho| 0,6.**
- [~] Validar PDDS y triaje de brote contra fuente clínica citada. **Triaje: HECHO (03/12,
      `VALIDACION-TRIAJE.md`), corregido el hueco del calor. PDDS: pendiente (no construida).**
- [ ] Política de privacidad y aviso legal (reutilizar el patrón de CBGR).
- [ ] Decidir orden de publicación respecto al resto de apps de la cuenta de Play.

---
*Documento de diseño. Nada de esto está construido ni desplegado todavía (regla 5).*

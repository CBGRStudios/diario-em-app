# Envío a F-Droid

Receta lista: [`com.cbgrstudios.diario_em.yml`](com.cbgrstudios.diario_em.yml).
Es el fichero de metadatos que F-Droid usa para compilar y publicar la app.

## Cómo enviarla al catálogo de F-Droid

El catálogo vive en GitLab (no GitHub): <https://gitlab.com/fdroid/fdroiddata>.

1. Crea una cuenta en **gitlab.com** (si no tienes).
2. Haz **fork** de `fdroid/fdroiddata`.
3. Copia este fichero a `metadata/com.cbgrstudios.diario_em.yml` en tu fork.
4. (Recomendado) Prueba la compilación antes de enviar:
   `fdroid build -v -l com.cbgrstudios.diario_em` (requiere las herramientas de
   F-Droid; ver su documentación).
5. Abre una **merge request** a `fdroid/fdroiddata`.
6. El equipo de F-Droid la revisa. **Suele tardar semanas.**

## Avisos importantes

- **Versión de Flutter (`srclibs: flutter@3.50.1`)**: tiene que existir en los
  *srclibs* de F-Droid. Si esa versión exacta no está disponible, hay que pedir
  que la añadan o fijar la más cercana disponible y comprobar que compila. Es lo
  que más suele requerir ajuste en la revisión.
- **Firma distinta a la del APK de la web**: F-Droid **compila desde el código y
  firma con SU PROPIA clave**. Por eso la versión de F-Droid tendrá una firma
  distinta a la del APK que ofreces en `diario-em.cbgrstudios.com` (firmado con
  tu clave). Un usuario **no puede actualizar de una a otra sin reinstalar**.
  Decide un canal "oficial" por si acaso, o monta *reproducible builds* (avanzado)
  para que F-Droid reutilice tu firma.
- **Cada versión nueva**: crea un tag `vX.Y.Z`, añade una entrada nueva en
  `Builds:` y actualiza `CurrentVersion` / `CurrentVersionCode`.

## Alternativa: tu propio repositorio F-Droid

Si no quieres pasar por la revisión del catálogo oficial, puedes publicar tu
**propio repositorio F-Droid** (con `fdroid`) y que la gente lo añada por URL o QR.
Menos alcance, pero control total y sin esperas.

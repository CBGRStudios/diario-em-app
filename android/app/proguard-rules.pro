# Reglas R8/ProGuard para el build de release de Diario EM.
# Con isMinifyEnabled/isShrinkResources activados, estas reglas evitan que R8
# elimine u ofusque clases que se usan por reflexión.

# --- flutter_local_notifications ---
# El plugin serializa con Gson las notificaciones programadas; hay que conservarlo.
-keep class com.dexterous.** { *; }
-keep class com.dexterous.flutterlocalnotifications.models.** { *; }

# --- Gson (incluido por flutter_local_notifications) ---
-keepattributes Signature
-keepattributes *Annotation*
-keepattributes InnerClasses
-keepattributes EnclosingMethod
-keep class com.google.gson.** { *; }
-keep class * extends com.google.gson.TypeAdapter
-keep class * implements com.google.gson.TypeAdapterFactory
-keep class * implements com.google.gson.JsonSerializer
-keep class * implements com.google.gson.JsonDeserializer
-keepclassmembers,allowobfuscation class * {
    @com.google.gson.annotations.SerializedName <fields>;
}
# Mantener la firma genérica de TypeToken y sus subclases.
-keep,allowobfuscation,allowshrinking class com.google.gson.reflect.TypeToken
-keep,allowobfuscation,allowshrinking class * extends com.google.gson.reflect.TypeToken

# --- Play Core (lo referencia el embedding de Flutter aunque no se use) ---
# Evita errores de "missing class" de R8 cuando la app no incluye Play Core.
-dontwarn com.google.android.play.core.**
-keep class com.google.android.play.core.** { *; }

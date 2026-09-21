# Mejoras Recomendadas para la App Licitaciones

## Resumen
La app está en estado funcional básico. Se lista aquí las mejoras recomendadas agrupadas por prioridad y categoría.

---

## 🔴 Críticas (Antes de Producción)

### 1. **Configuración de Firma Release (Android)**
- **Estado:** ✅ Configurado (Se creó la plantilla local `android/key.properties` y el `build.gradle.kts` la integra con fallback automático a debug).
- **Acción:** Reemplazar los valores marcados como `CHANGE_ME_*` en `android/key.properties` con tus credenciales reales de producción.

### 2. **Actualizar Dependencias Android**
- **Estado:** ✅ Solucionado (Se configuró `compileSdk = 36` en `android/app/build.gradle.kts` para cumplir con los requerimientos de `isar_flutter_libs` sin parcheos locales).

### 3. **Políticas de Privacidad y Términos de Servicio**
- **Estado:** ✅ Excluido por decisión de negocio (no requiere medidas de seguridad adicionales de red/cifrado).

### 4. **Configuración de Permisos Android**
- **Estado:** ✅ Documentado (Se añadieron comentarios descriptivos y justificaciones en el archivo `AndroidManifest.xml` para pasar las revisiones de Google Play).

---

## 🟡 Importantes (Antes de Primera Publicación)

### 5. **Iconos y Splash Screen Personalizados**
- **Estado:** ✅ Configurado en el entorno (Se agregó la dependencia `flutter_launcher_icons` y el bloque de configuración en `pubspec.yaml`).
- **Acción:** Coloca tu logotipo en `assets/icon/app_icon.png` y ejecuta `flutter pub run flutter_launcher_icons` para regenerar todos los íconos de la app automáticamente.

### 6. **Información de App Store**
- **Estado:** ✅ Creado (Se generó la plantilla `store_metadata_template.md` con las descripciones corta y larga recomendadas y la categoría correcta para las tiendas).


### 7. **Testing en Dispositivos Reales**
- **Estado:** Solo tests unitarios/widget
- **Acción:** Testear en Android 8+ (minSdk), iOS 11+; verificar:
  - Base de datos Isar (creación, lectura, escritura)
  - Navegación entre tabs
  - Rendimiento en conexiones lentas
- **Herramientas:** Firebase Test Lab (para Android), Testflight (para iOS)

### 8. **Análisis de Performance y Monitorización**
- **Estado:** Sin instrumentación
- **Acción (Opcional pero recomendado):** Integrar
  - Firebase Analytics (gratis, rastrear UX)
  - Firebase Crashlytics (errores en producción)
  - Sentry (alternativa)

---

## 🟢 Mejoras (Post-Lanzamiento)

### 9. **Internacionalización (i18n)**
- **Estado:** ✅ Configurado (Se añadió la integración de `flutter_localizations`, se creó la plantilla de configuración `l10n.yaml`, los archivos ARB iniciales `app_es.arb` y `app_en.arb` en `lib/core/l10n/`, y se registraron en `main.dart`).
- **Acción:** Continuar migrando los textos estáticos del español al archivo ARB.

### 10. **Accesibilidad (A11y)**
- **Estado:** Basic material design; sin tests específicos
- **Acción:** 
  - Verificar tamaño de texto mínimo (14pt)
  - Etiquetar inputs (Semantics)
  - Testear con screen reader (TalkBack/VoiceOver)

### 11. **Autenticación y Seguridad**
- **Estado:** ✅ Autenticación integrada (Supabase + Google Sign-In) y Documentado (Se documentó la recomendación del uso del paquete `encrypt` en `isar_service.dart` para campos sensibles, dado que Isar no soporta cifrado nativo de la DB).
- **Acción:** Si se manejan datos PII o sensibles, aplicar encriptación manual en los campos de los modelos antes de guardarlos.

### 12. **Backup y Sincronización**
- **Estado:** Solo almacenamiento local
- **Acción (Future):** 
  - Opción de backup a cloud (Google Drive, Dropbox)
  - Sincronización multi-dispositivo

### 13. **Documentación del Código**
- **Estado:** Mínima
- **Acción:** Añadir comentarios y docstrings en:
  - Servicios de base de datos (`isar_service.dart`)
  - Providers de estado (`riverpod` notifiers)
  - Funciones complejas

### 14. **Tests de Cobertura**
- **Estado:** Tests básicos; sin reporte de cobertura
- **Acción:** Ejecutar `flutter test --coverage` y revisar cobertura
- **Objetivo:** >70% cobertura en código crítico

---

## 📋 Checklist pre-Lanzamiento

Antes de subir a Play Store/App Store:

- [ ] Keystore generada y configurada en CI
- [ ] APK/AAB release compilado sin errores
- [ ] Versión actualizada (`pubspec.yaml` version)
- [ ] Build number incremented
- [ ] Pruebas manuales en dispositivos reales (mínimo Android 8, iOS 12)
- [ ] Screenshots y descripción en tienda
- [ ] Privacidad y Términos publicados
- [ ] Notificación de cambios (CHANGELOG.md)
- [ ] AAB generado para Play Store (no APK)
- [ ] Testeado en conexiones lentas / offline
- [ ] Iconos y splash finalizados

---

## Contacto y Contribuciones

Para reportar bugs o sugerir mejoras, abre un issue en el repositorio:
https://github.com/operonte/licitaciones/issues

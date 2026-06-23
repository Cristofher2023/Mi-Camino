# 📋 Plan de Desarrollo Modular

## Resumen Ejecutivo

Esta es la hoja de ruta para construir la aplicación Mi Camino módulo por módulo. Cada módulo es una unidad funcional completa que se prueba independientemente antes de integrarse.

**Duración estimada (como solo desarrollador):**
- MVP (Fase 1): 6-8 semanas
- Fase 2: 4-6 semanas
- Fase 3 y posterior: según necesidad

---

## Fases de Desarrollo

### ⏱️ Fase 0: Setup Inicial (Semana 1)

**Objetivos:**
- Configurar proyecto Flutter
- Configurar Firebase
- Crear estructura de carpetas
- Implementar autenticación básica

**Tareas:**

1. **Crear proyecto Flutter**
   ```bash
   flutter create mi_camino
   cd mi_camino
   ```

2. **Configurar dependencias base**
   - Actualizar pubspec.yaml con todas las librerías
   - Ejecutar `flutter pub get`
   - Ejecutar build_runner

3. **Configurar Firebase**
   - Crear proyecto en Firebase Console
   - Descargar configuración Android (google-services.json)
   - Descargar configuración iOS (GoogleService-Info.plist)
   - Colocar archivos en directorios correctos
   - Inicializar Firebase en main.dart

4. **Crear estructura de carpetas**
   - Crear todos los directorios base según estructura documentada

5. **Implementar tema base**
   - Crear `light_theme.dart` y `dark_theme.dart`
   - Configurar colores corporativos
   - Definir tipografía

**Entregas:**
- Proyecto ejecutable con pantalla de splash
- Firebase conectado y funcional
- Estructura lista para desarrollo

---

## 📦 Módulos Principales (Orden de Desarrollo)

### **MÓDULO 1: Autenticación** (Semana 1-2)

**Dependencias previas:** Setup inicial

**Funcionalidades:**
- [ ] Pantalla de Login
- [ ] Pantalla de Registro
- [ ] Pantalla de Recuperar Contraseña
- [ ] Validación de inputs
- [ ] Persistencia de sesión
- [ ] Logout

**Pantallas:** 3
- LoginScreen
- SignupScreen
- ForgotPasswordScreen

**Servicios requeridos:**
- AuthService (Firebase Auth)
- SecureStorage (tokens)

**Providers Riverpod:**
- authProvider (StateNotifier)
- userProvider (FutureProvider)
- isAuthenticatedProvider

**Tests unitarios:**
- Validaciones de email y contraseña
- Manejo de excepciones

**Entrega:**
- Usuarios pueden registrarse y iniciar sesión
- Sesión persiste entre reinicios
- Recuperación de contraseña funciona

---

### **MÓDULO 2: Perfil de Usuario** (Semana 2)

**Dependencias previas:** Módulo 1 (Autenticación)

**Funcionalidades:**
- [ ] Visualizar perfil
- [ ] Editar información personal
- [ ] Editar información médica
- [ ] Foto de perfil
- [ ] Contacto de emergencia

**Pantallas:** 2
- ProfileScreen
- EditProfileScreen

**Modelos:**
- User (personalInfo, medicalInfo)
- EmergencyContact

**Servicios:**
- ProfileRepository
- ImageService (cargar/editar foto)

**Providers:**
- profileProvider

**Tests:**
- Validación de datos médicos
- Carga de foto

**Entrega:**
- Perfil completo funcional
- Edición de todos los campos
- Foto de perfil

---

### **MÓDULO 3: Calendario** (Semana 2-3)

**Dependencias previas:** Módulo 1 (Autenticación)

**Funcionalidades:**
- [ ] Visualizar calendario mensual
- [ ] Ver eventos por día
- [ ] Agregar eventos (quimio, citas, recordatorios)
- [ ] Editar/eliminar eventos
- [ ] Notificaciones de eventos

**Pantallas:** 3
- CalendarScreen
- EventDetailScreen
- AddEventScreen

**Modelos:**
- CalendarEvent

**Servicios:**
- CalendarRepository
- NotificationService (recordatorios)

**Providers:**
- calendarEventsProvider

**Tests:**
- Validación de fechas
- Recurrencia de eventos

**Entrega:**
- Calendario funcional
- Eventos creables y editables
- Notificaciones básicas

---

### **MÓDULO 4: Medicamentos** (Semana 3-4)

**Dependencias previas:** Módulo 1, 3

**Funcionalidades:**
- [ ] Listar medicamentos
- [ ] Agregar medicamento (con recurrencia)
- [ ] Marcar medicamento tomado
- [ ] Editar/eliminar medicamento
- [ ] Registrar efectos adversos
- [ ] Adherencia (% tomados vs planeados)

**Pantallas:** 4
- MedicationsScreen
- MedicationDetailScreen
- AddMedicationScreen
- AdverseEffectScreen

**Modelos:**
- Medication
- AdverseEffect

**Servicios:**
- MedicationRepository

**Providers:**
- medicationsProvider
- adherenceProvider

**Tests:**
- Cálculo de adherencia
- Validación de dosis

**Entrega:**
- CRUD completo de medicamentos
- Registro de efectos adversos
- Cálculo de adherencia

---

### **MÓDULO 5: Síntomas** (Semana 4-5)

**Dependencias previas:** Módulo 1

**Funcionalidades:**
- [ ] Registrar síntomas diarios
- [ ] Listado histórico de síntomas
- [ ] Severidad (1-10 slider)
- [ ] Adjuntar fotos
- [ ] Filtrar por fecha/tipo
- [ ] Marcar síntomas críticos

**Pantallas:** 3
- SymptomsScreen
- AddSymptomScreen
- SymptomDetailScreen

**Modelos:**
- Symptom

**Servicios:**
- SymptomRepository
- ImageService

**Providers:**
- symptomsProvider
- symptomHistoryProvider

**Tests:**
- Validación de severidad

**Entrega:**
- Registro de síntomas funcional
- Historial visualizable
- Adjuntos de fotos

---

### **MÓDULO 6: Temperatura** (Semana 5)

**Dependencias previas:** Módulo 1

**Funcionalidades:**
- [ ] Registrar temperatura
- [ ] Gráfico de temperaturas (últimos 30 días)
- [ ] Alertas de fiebre (> 38.5°C)
- [ ] Histórico

**Pantallas:** 2
- TemperaturesScreen
- AddTemperatureScreen

**Modelos:**
- Temperature

**Servicios:**
- TemperatureRepository

**Providers:**
- temperaturesProvider

**Widgets:**
- TemperatureLineChart (usando fl_chart)

**Tests:**
- Validación de rangos de temperatura

**Entrega:**
- Registro de temperatura
- Gráfico con datos históricos

---

### **MÓDULO 7: Exámenes Básico** (Semana 5-6)

**Dependencias previas:** Módulo 1

**Funcionalidades:**
- [ ] Listar exámenes
- [ ] Agregar examen (manual)
- [ ] Subir fotos de exámenes
- [ ] Detalles de examen
- [ ] Historial de exámenes

**Pantallas:** 3
- ExamsScreen
- AddExamScreen
- ExamDetailScreen

**Modelos:**
- Exam
- LabResult

**Servicios:**
- ExamRepository
- StorageService

**Providers:**
- examsProvider

**Tests:**
- Validación de valores normales

**Entrega:**
- CRUD básico de exámenes
- Subida de fotos

---

### **MÓDULO 8: Diario Personal** (Semana 6)

**Dependencias previas:** Módulo 1

**Funcionalidades:**
- [ ] Escribir entradas de diario
- [ ] Selector de estado de ánimo (emojis)
- [ ] Historial
- [ ] Búsqueda por fecha
- [ ] Editar/eliminar entradas
- [ ] Auto-guardado cada 2 minutos

**Pantallas:** 3
- DiaryScreen
- DiaryEntryDetailScreen
- AddDiaryEntryScreen

**Modelos:**
- DiaryEntry

**Servicios:**
- DiaryRepository

**Providers:**
- diaryEntriesProvider
- currentEntryProvider

**Tests:**
- Auto-guardado

**Entrega:**
- Diario funcional
- Estados de ánimo
- Historial

---

### **MÓDULO 9: Gráficos de Evolución** (Semana 6-7)

**Dependencias previas:** Módulos 4, 5, 6, 7

**Funcionalidades:**
- [ ] Gráfico de hemoglobina
- [ ] Gráfico de temperatura
- [ ] Gráfico de plaquetas
- [ ] Gráfico de leucocitos
- [ ] Gráfico de adherencia (%)
- [ ] Selector de rango (7d, 30d, 3m)

**Pantallas:** 1
- EvolutionScreen (con múltiples tabs/gráficos)

**Widgets:**
- HemoglobinChart
- TemperatureChart
- PlateletsChart
- AdherenceChart
- etc.

**Servicios:**
- AnalyticsRepository

**Providers:**
- chartDataProvider

**Tests:**
- Agregación de datos

**Entrega:**
- Múltiples gráficos funcionales
- Selector de rango

---

### **MÓDULO 10: Hospitalizaciones** (Semana 7)

**Dependencias previas:** Módulo 1

**Funcionalidades:**
- [ ] Registrar hospitalización
- [ ] Listar hospitalizaciones
- [ ] Detalles de internación
- [ ] Adjuntar fotos/documentos
- [ ] Editar/eliminar

**Pantallas:** 3
- HospitalizationsScreen
- AddHospitalizationScreen
- HospitalizationDetailScreen

**Modelos:**
- Hospitalization

**Servicios:**
- HospitalizationRepository

**Providers:**
- hospitalizationsProvider

**Tests:**
- Validación de fechas de ingreso/egreso

**Entrega:**
- Registro de hospitalizaciones

---

### **MÓDULO 11: Exportación a PDF** (Semana 7-8)

**Dependencias previas:** Módulos 2-10

**Funcionalidades:**
- [ ] Exportar datos personales
- [ ] Incluir medicamentos
- [ ] Incluir exámenes
- [ ] Incluir síntomas recientes
- [ ] Incluir gráficos
- [ ] Enviar por email (opcional)

**Pantallas:** 1
- ExportScreen

**Servicios:**
- PdfExportService

**Providers:**
- exportProgressProvider

**Tests:**
- Generación de PDF

**Entrega:**
- PDF exportable con datos
- Descarga o email

---

### **MÓDULO 12: Configuración y Preferencias** (Semana 8)

**Dependencias previas:** Módulo 1

**Funcionalidades:**
- [ ] Notificaciones (on/off por tipo, horario silencioso)
- [ ] Modo oscuro/claro/auto
- [ ] Tamaño de fuente
- [ ] Idioma (es/en)
- [ ] Cambiar contraseña
- [ ] Privacidad (compartir con médico)
- [ ] Copias de seguridad
- [ ] Eliminar cuenta

**Pantallas:** 5
- SettingsScreen
- NotificationsSettingsScreen
- AppearanceSettingsScreen
- PrivacySettingsScreen
- BackupSettingsScreen

**Providers:**
- settingsProvider
- themeProvider

**Services:**
- BackupService

**Tests:**
- Persistencia de configuración

**Entrega:**
- Todas las configuraciones funcionales
- Tema oscuro/claro
- Copias de seguridad manuales

---

## 🚀 FASE 2: Características Avanzadas

### **MÓDULO 13: OCR - Lectura de Hemogramas** (Semana 9)

**Dependencias previas:** Módulo 7 (Exámenes)

**Funcionalidades:**
- [ ] Capturar foto de hemograma
- [ ] Procesar con Google ML Kit Vision
- [ ] Extraer datos automáticamente
- [ ] Pre-rellenar formulario
- [ ] Confirmación de datos
- [ ] Guardar resultado

**Pantallas:** 1
- OcrExamScreen (integrado en AddExamScreen)

**Servicios:**
- VisionOcrService (Google ML Kit)

**Modelos:**
- OcrResult

**Tests:**
- Extracción de datos

**Entrega:**
- OCR funcional
- Pre-relleno de datos

---

### **MÓDULO 14: Chat con IA** (Semana 9-10)

**Dependencias previas:** Módulo 1, 7 (exámenes para contexto)

**Funcionalidades:**
- [ ] Chat en tiempo real
- [ ] Historial de conversaciones
- [ ] Contexto de exámenes/síntomas
- [ ] Respuestas basadas en OpenAI
- [ ] Disclaimer obligatorio
- [ ] Búsqueda en historial

**Pantallas:** 1
- ChatScreen

**Modelos:**
- ChatMessage
- Conversation

**Servicios:**
- OpenAiService
- ChatRepository

**Providers:**
- chatProvider

**Tests:**
- Llamadas a API

**Entrega:**
- Chat funcional con IA
- Historial persistente

---

### **MÓDULO 15: Análisis de Exámenes con IA** (Semana 10)

**Dependencias previas:** Módulos 7, 13, 14

**Funcionalidades:**
- [ ] Análisis automático de hemogramas
- [ ] Explicaciones de valores
- [ ] Recomendaciones
- [ ] Señales de alerta
- [ ] Comparación con historial

**Pantallas:** 1
- ExamAnalysisScreen (dentro de ExamDetailScreen)

**Servicios:**
- AiAnalysisService (OpenAI)

**Providers:**
- examAnalysisProvider

**Tests:**
- Análisis de datos

**Entrega:**
- Análisis automático de exámenes

---

### **MÓDULO 16: Notificaciones Push** (Semana 10-11)

**Dependencias previas:** Todos los módulos previos

**Funcionalidades:**
- [ ] Firebase Cloud Messaging setup
- [ ] Recordatorio de medicamentos
- [ ] Aviso de citas próximas
- [ ] Alertas de síntomas graves
- [ ] Notificaciones en foreground/background
- [ ] Configuración por tipo

**Servicios:**
- NotificationService (FCM)
- PushNotificationHandler

**Providers:**
- notificationProvider

**Tests:**
- Envío y recepción de notificaciones

**Entrega:**
- Notificaciones funcionales
- Recordatorios automáticos

---

## 🔧 FASE 3: Optimización y Pulido

### **MÓDULO 17: Conexión Médico-Paciente** (Semana 11-12)

**Funcionalidades:**
- [ ] Generar código de invitación para médicos
- [ ] Aceptar solicitudes de médicos
- [ ] Compartir datos específicos
- [ ] Historial de acceso
- [ ] Revocar permisos

**Pantallas:** 2
- PhysicianConnectionsScreen
- SharePermissionsScreen

**Modelos:**
- PhysicianConnection

**Servicios:**
- ConnectionRepository

---

### **MÓDULO 18: Integración de Wearables** (Futuro)

- Conectar con smartwatches
- Sincronizar temperatura, frecuencia cardíaca
- Recordatorios en el reloj

---

### **MÓDULO 19: Community & Soporte** (Futuro)

- Foros de pacientes
- Historias de éxito
- Recursos educativos

---

## 🧪 Testing en Cada Módulo

Para cada módulo implementar:

1. **Unit Tests** (30% cobertura mínimo)
   - Modelos y validaciones
   - Lógica de negocio

2. **Widget Tests** (20% cobertura mínimo)
   - Widgets reutilizables
   - Pantallas simples

3. **Integration Tests** (flujos críticos)
   - Login/Registro
   - CRUD operaciones
   - Sincronización

```bash
# Ejecutar todos los tests
flutter test

# Ejecutar tests con coverage
flutter test --coverage
```

---

## 📅 Cronograma Resumido (Estimado)

| Semana | Módulos | Estado |
|--------|---------|--------|
| 1 | Setup + Auth | En progreso |
| 2 | Perfil + Calendario | Planificado |
| 3 | Medicamentos | Planificado |
| 4-5 | Síntomas + Temperatura | Planificado |
| 5-6 | Exámenes + Diario | Planificado |
| 6-7 | Gráficos + Hospitalización | Planificado |
| 7-8 | PDF + Configuración | Planificado |
| 8 | **FASE 1 COMPLETA (MVP)** | Objetivo |
| 9 | OCR de Hemogramas | Planificado |
| 10-11 | Chat IA + Análisis IA | Planificado |
| 11-12 | Notificaciones + Médicos | Planificado |
| 12 | **FASE 2 COMPLETA** | Objetivo |

---

## 🎯 Criterios de Éxito por Módulo

**General:**
- ✅ Todas las funcionalidades especificadas implementadas
- ✅ Tests unitarios pasando (>50% cobertura)
- ✅ Sin errores de Lint
- ✅ Funciona en Android y iOS
- ✅ Sincronización correcta con Firebase

**UI:**
- ✅ Responsive en tablets y phones
- ✅ Sigue tema global (colores, tipografía)
- ✅ Accesible (contraste, tamaños)
- ✅ Carga rápida (< 2s)

**Datos:**
- ✅ Persistencia offline funciona
- ✅ Sincronización en background
- ✅ Manejo correcto de errores

---

## 📝 Proceso de Desarrollo por Módulo

### Para cada módulo, seguir este flujo:

1. **Planeación (30 min)**
   - Revisar especificaciones
   - Planificar estructura de carpetas
   - Identificar dependencias

2. **Diseño (1-2 horas)**
   - Crear modelos de datos
   - Diseñar pantallas (wireframes)
   - Definir providers/cubit

3. **Implementación (varies)**
   - Crear modelos con freezed
   - Crear servicios/repositories
   - Crear providers
   - Crear pantallas
   - Integración

4. **Testing (1-2 horas)**
   - Unit tests
   - Widget tests
   - Manual testing

5. **Refactoring (30 min)**
   - Code review propio
   - Lint fixes
   - Documentación

6. **Integración (1 hora)**
   - Merge en rama main
   - Verificar que no rompió nada
   - Pruebas de regresión

---

## 🐛 Manejo de Bugs y Deuda Técnica

- **Backlog de bugs:** Registrar en Issues
- **Prioridad:** Critical > High > Medium > Low
- **Deuda técnica:** Revisar y refactor mensualmente
- **Performance:** Monitorear con Firebase Crashlytics

---

## 🚀 Deploy y Distribución

### Cuando MVP esté completo:

1. **Testing en dispositivos reales:**
   - Múltiples Android devices
   - Múltiples iOS devices

2. **Build para distribución:**
   ```bash
   # Android
   flutter build appbundle

   # iOS (requiere Mac)
   flutter build ios
   ```

3. **Publicar en app stores:**
   - Google Play Console
   - Apple App Store (futuro)

---

## 📊 Métricas de Éxito

- **Funcionalidad:** 100% de features MVP implementadas
- **Calidad:** 0 crashes críticos en testing
- **Performance:** App se inicia en < 3s
- **Cobertura de código:** 60%+ tests
- **Usuarios beta:** 10-20 pacientes piloto

---

## 🔄 Próximos Pasos

1. ✅ Ejecutar Setup Inicial (Módulo 0)
2. ⏳ Iniciar Módulo 1 (Autenticación)
3. Crear rama `feature/auth` en GitHub
4. Empezar a programar pantalla por pantalla

---

## Contacto y Soporte

Para preguntas durante el desarrollo:
- Revisar documentación
- Consultar código documentado
- Probar en emulador antes de device real

¡Éxito en el desarrollo! 🚀

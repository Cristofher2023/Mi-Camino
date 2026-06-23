# 🏗️ Arquitectura Técnica

## 1. Vista General de Capas

```
┌─────────────────────────────────────────┐
│         CAPA DE PRESENTACIÓN            │
│  (UI - Widgets, Screens, Pages)         │
└─────────────────────────────────────────┘
                    ▲ │
                    │ ▼
┌─────────────────────────────────────────┐
│      CAPA DE LÓGICA DE NEGOCIO          │
│  (BLoC, Provider, Cubit)                │
│  (Validaciones, Reglas de negocio)      │
└─────────────────────────────────────────┘
                    ▲ │
                    │ ▼
┌─────────────────────────────────────────┐
│      CAPA DE DATOS / REPOSITORIOS       │
│  (Manejo de datos)                      │
│  (Cache local, sincronización)          │
└─────────────────────────────────────────┘
                    ▲ │
                    │ ▼
┌─────────────────────────────────────────┐
│      CAPA DE SERVICIOS EXTERNOS         │
│  (Firebase, OpenAI, Google Vision API)  │
│  (APIs, Storage)                        │
└─────────────────────────────────────────┘
```

## 2. Componentes Principales

### Capa de Presentación (UI)

**Estructura:**
- `lib/screens/` - Páginas principales
- `lib/widgets/` - Widgets reutilizables
- `lib/themes/` - Temas (colores, tipografía)
- `lib/routes/` - Navegación

**Responsabilidades:**
- Renderizar UI
- Capturar entrada del usuario
- Mostrar datos del estado
- Manejar interacciones simples (navegación)

### Capa de Lógica de Negocio

**Estructura:**
- `lib/bloc/` - BLoCs para estado global
- `lib/cubits/` - Cubits para estados simples
- `lib/providers/` - Provider (ChangeNotifier, StateNotifier)

**Responsabilidades:**
- Manejar estado de la aplicación
- Aplicar reglas de negocio
- Validaciones complejas
- Transformar datos
- Comunicarse con repositorios

### Capa de Datos

**Estructura:**
- `lib/repositories/` - Repositorios
- `lib/models/` - Modelos de datos (entidades)
- `lib/local_storage/` - Caché local (Hive, Isar)

**Responsabilidades:**
- Acceso a datos (local y remoto)
- Caché de datos
- Sincronización
- Mapeo entre modelos locales y remotos

### Capa de Servicios

**Estructura:**
- `lib/services/` - Servicios (Firebase, OpenAI, etc.)
- `lib/api/` - Llamadas API

**Responsabilidades:**
- Comunicación con Firebase
- Llamadas a OpenAI API
- Google Vision API (OCR)
- Gestión de fotos/Storage

---

## 3. Patrón de Estado: BLoC vs Provider vs Riverpod

### Recomendación: Provider (Riverpod)

**Razones:**
1. Más moderno y fácil de aprender que BLoC
2. Mejor manejo de dependencias
3. Código más limpio
4. Excelente documentación

**Uso recomendado:**
- Estados simples → `StateNotifierProvider`
- Estados globales → `StateNotifierProvider` o `ChangeNotifierProvider`
- Datos readonly → `FutureProvider`, `StreamProvider`

---

## 4. Flujo de Datos (Ejemplo: Cargar Medicamentos)

```
UI (Pantalla Medicamentos)
    │
    └─> Widget (.watch) Lee del Provider
        │
        ├─> medicationsProvider (StateNotifierProvider)
        │   │
        │   └─> MedicationNotifier
        │       │
        │       └─> medicationRepository.getMedications()
        │           │
        │           ├─> remoteDataSource (Firestore)
        │           ├─> localDataSource (Hive/Cache)
        │           └─> Retorna List<Medication>
        │
        └─> Estado => UI se redibuja
```

---

## 5. Autenticación

### Flujo
1. Usuario intenta login/registro
2. Firebase Auth valida credenciales
3. Si es válido:
   - Obtiene `idToken` y `uid`
   - Guarda tokens localmente (SecureStorage)
   - Crea/actualiza documento en Firestore
4. App obtiene usuario actual de `authProvider`
5. Si hay sesión válida → redirige a Dashboard
6. Si no → redirige a Login

### Seguridad
- Contraseñas: Mínimo 8 caracteres, validación en cliente
- Tokens: Almacenados en SecureStorage
- Refresh automático de tokens (Firebase maneja)
- Cerrar sesión: Borrar tokens locales

---

## 6. Sincronización de Datos

### Estrategia: Online-First con Offline Support

**Online:**
- Datos se cargan de Firestore
- Cambios se guardan en Firestore en tiempo real
- Se caché localmente

**Offline:**
- App funciona con datos en caché
- Cambios se guardan localmente (cola de sincronización)
- Al reconectar → sincroniza cambios pendientes

**Implementación:**
- Usar `Hive` o `Isar` para caché local
- Provider con `StreamProvider` para escuchar cambios en Firestore
- `FirebaseFirestore.instance.settings.persistenceEnabled = true`
- Cola de sincronización (local task queue)

---

## 7. Manejo de Errores

**Niveles de Error:**
1. **Validación:** Errores de entrada del usuario
2. **Red:** Fallos de conectividad
3. **Servidor:** Errores de Firebase/APIs
4. **Lógica:** Errores de negocio

**Estrategia:**
- Custom exception classes para cada tipo
- Try-catch en servicios
- Mostrar snackbars o diálogos al usuario
- Logging centralizado (Firebase Crashlytics)

---

## 8. Seguridad

### Datos Sensibles
- **Almacenamiento local:** `flutter_secure_storage`
- **Tokens:** Nunca en SharedPreferences
- **Contraseñas:** Nunca localmente (solo en Firebase Auth)

### API Keys
- Firebase config: Segura por defecto (restringida a app)
- OpenAI key: **En backend** (nunca en cliente) o usar proxy
- Google Vision: Segura por defecto

### Firestore Rules
- Usuario solo ve sus propios datos
- Médicos ver datos si hay conexión aprobada
- Datos públicos: ninguno

---

## 9. Notificaciones Push

### Implementación: Firebase Cloud Messaging (FCM)

**Flujo:**
1. App solicita permiso de notificaciones
2. Firebase genera FCM token para dispositivo
3. Guardar token en Firestore (users/{userId}/fcmTokens)
4. Backend/Cloud Functions envían notificaciones
5. App recibe y maneja:
   - Notificación en foreground
   - Notificación en background
   - Acción al tocar notificación

**Tipos:**
- Recordatorio de medicamento
- Aviso de cita próxima
- Alerta de síntoma grave
- Respuesta a cambios en exámenes

---

## 10. Búsqueda y Filtrado

**Donde aplica:**
- Medicamentos (por nombre, estado)
- Síntomas (por fecha, tipo)
- Exámenes (por fecha, tipo)
- Diario (por fecha, estado de ánimo)

**Implementación local (primera opción):**
- Filtrar datos en memoria usando `.where()`, `.filter()`
- Rápido para datasets < 10k registros

**Implementación remota (si necesario):**
- Índices en Firestore
- Búsqueda de texto: usar ElasticSearch o Algolia (futuro)

---

## 11. AI - Chat con OpenAI

### Flujo
1. Usuario envía pregunta
2. App envía a backend (Cloud Function o servidor Node)
3. Backend añade contexto:
   - Datos del usuario (exámenes, síntomas recientes)
   - Datos médicos generales
4. Llama OpenAI API (gpt-4 o gpt-3.5-turbo)
5. Recibe respuesta
6. Guarda conversación en Firestore
7. Muestra respuesta en UI con disclaimer

**Disclaimer obligatorio:**
"Esta es una respuesta de IA. No reemplaza la consulta médica. Consulta a tu médico para decisiones importantes."

---

## 12. OCR - Lectura de Hemogramas

### Flujo
1. Usuario toma foto de hemograma
2. Comprime imagen
3. Envía a Google ML Kit Vision API (o Google Cloud Vision)
4. API extrae texto (OCR)
5. Backend procesa texto:
   - Busca patrones (Hb: X.X, RBC: X.X, etc.)
   - Mapea a campos
6. Pre-rellena formulario
7. Usuario revisa y confirma
8. Se guarda en Firestore

---

## 13. Exportación a PDF

### Implementación
- Usar `pdf` package (Dart)
- Generar PDF con datos del usuario:
  - Medicamentos actuales
  - Últimos exámenes
  - Síntomas recientes
  - Gráficos de evolución
- Guardar en Storage del dispositivo
- O enviar por email (Flutter Mailer)

---

## 14. Temas y Modo Oscuro

### Implementación
- Definir dos `ThemeData` (light, dark)
- Provider que controle tema actual
- Persistir preferencia en Hive
- UI usa `Theme.of(context)` para colores

---

## 15. Performance

### Optimizaciones
1. **Lazy loading:** Cargar datos bajo demanda
2. **Paginación:** Exámenes, síntomas por páginas de 20
3. **Caché:** Mantener datos recientes en memoria
4. **Imágenes:** Comprimir antes de cargar, usar thumbnails
5. **Renderizado:** Evitar rebuilds innecesarios (`.watch` selectivo en Provider)
6. **Code splitting:** Lazy load módulos si es app muy grande

### Métricas
- Tiempo de inicio: < 3 segundos
- Cambio de pantalla: < 1 segundo
- Carga de lista: < 2 segundos
- Consulta de IA: < 5 segundos

---

## 16. Testing

### Niveles
1. **Unit tests:** Modelos, validaciones, lógica
2. **Widget tests:** Widgets individuales
3. **Integration tests:** Flujos completos

### Herramientas
- `flutter_test` (built-in)
- `mockito` (mocking)
- `integration_test` (end-to-end)

---

## 17. CI/CD Pipeline

**Herramienta recomendada:** GitHub Actions

**Etapas:**
1. Análisis de código (analyze)
2. Ejecutar tests
3. Build APK/IPA
4. Deploy a TestFlight o Google Play (futuro)

---

## 18. Diagrama de Componentes

```
┌─────────────────────────────────────────────────────┐
│                  Flutter App                        │
│                                                     │
│  ┌────────────────────────────────────────────────┐ │
│  │             Screens & Widgets                  │ │
│  └────────────────────────────────────────────────┘ │
│                     △ │                             │
│                     │ ▽                             │
│  ┌────────────────────────────────────────────────┐ │
│  │    Providers (State Management)                │ │
│  │  - MedicationProvider                          │ │
│  │  - SymptomProvider                             │ │
│  │  - ExamProvider                                │ │
│  │  - AuthProvider                                │ │
│  │  - SettingsProvider                            │ │
│  │  - ThemeProvider                               │ │
│  └────────────────────────────────────────────────┘ │
│                     △ │                             │
│                     │ ▽                             │
│  ┌────────────────────────────────────────────────┐ │
│  │         Repositories                           │ │
│  │  - MedicationRepository                        │ │
│  │  - SymptomRepository                           │ │
│  │  - ExamRepository                              │ │
│  │  - AuthRepository                              │ │
│  │  - StorageRepository                           │ │
│  └────────────────────────────────────────────────┘ │
│                     △ │                             │
│          ┌──────────┴┼┬──────────┐                   │
│          ▼           ▼           ▼                   │
│     ┌────────┐  ┌────────┐  ┌──────────┐            │
│     │ Hive   │  │ API    │  │ Firebase │            │
│     │(Local) │  │(Remote)│  │Storage   │            │
│     └────────┘  └────────┘  └──────────┘            │
└─────────────────────────────────────────────────────┘
                     △ │
        ┌────────────┼┼┬───────────┐
        ▼            ▼ ▼           ▼
   ┌──────────┐ ┌────────────┐ ┌──────────┐
   │Firebase  │ │Google ML   │ │OpenAI    │
   │Auth      │ │Kit Vision  │ │API       │
   │Firestore │ │(OCR)       │ │(Chat AI) │
   │Storage   │ └────────────┘ └──────────┘
   │FCM       │
   └──────────┘
```

---

## 19. Escalabilidad Futura

### Consideraciones
1. **Microservicios backend:** Cloud Functions para procesamiento pesado
2. **Base de datos escalable:** Firestore maneja bien millones de registros
3. **Caché distribuida:** Redis si es necesario (futuro)
4. **Analytics:** Firebase Analytics integrado
5. **A/B Testing:** Firebase Remote Config

### Limites actuales y plan
- **Usuarios activos:** 1000+ sin problemas
- **Datos por usuario:** Firestore soporta bien
- **Concurrencia:** Firebase auto-escala
- **Almacenamiento:** Cloud Storage sin límite práctico

---

## 20. Roadmap Técnico

**Fase 1 (MVP):**
- Autenticación básica
- CRUD medicamentos, síntomas, temperatura
- Calendario simple
- Sincronización básica

**Fase 2:**
- Exámenes con OCR
- Chat con IA
- Gráficos de evolución
- Exportación PDF

**Fase 3:**
- Conexión médico-paciente
- Notificaciones push
- Modo offline robusto
- Backups automáticos

**Fase 4 (Futuro):**
- Predicciones con ML
- Comunidad de pacientes
- Integración con wearables
- App para médicos

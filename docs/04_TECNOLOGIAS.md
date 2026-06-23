# 🛠️ Tecnologías y Librerías Recomendadas

## 1. Stack Tecnológico Principal

### Frontend
- **Framework:** Flutter 3.22+ (último stable)
- **Lenguaje:** Dart 3.4+
- **IDE:** VS Code + extensiones Flutter & Dart

### Backend
- **Base de datos:** Cloud Firestore (Firebase)
- **Autenticación:** Firebase Authentication
- **Storage:** Cloud Storage (Firebase)
- **Notificaciones:** Cloud Messaging (FCM)
- **Funciones serverless:** Cloud Functions (Node.js)

### AI & Servicios Externos
- **Chat IA:** OpenAI API (GPT-4 / GPT-3.5-turbo)
- **OCR:** Google ML Kit Vision / Google Cloud Vision API
- **Análisis de datos:** Python (backend) + pandas/numpy (futuro)

### DevOps
- **Control de versiones:** GitHub / Git
- **CI/CD:** GitHub Actions
- **Deploy:** Firebase Hosting (si necesita web) + Play Store/App Store

---

## 2. Dependencias Core del Proyecto Flutter

### Dependencias Principales (pubspec.yaml)

```yaml
dependencies:
  flutter:
    sdk: flutter

  # Estado y Navegación
  flutter_riverpod: ^2.4.0          # State management
  go_router: ^12.0.0                 # Routing moderno
  
  # Firebase
  firebase_core: ^2.24.0
  firebase_auth: ^4.15.0
  cloud_firestore: ^4.14.0
  firebase_storage: ^11.5.0
  firebase_messaging: ^14.7.0
  firebase_analytics: ^10.7.0
  
  # UI & Temas
  google_fonts: ^6.0.0               # Tipografía
  flutter_staggered_grid_view: ^0.7.0 # Grids complejos
  cached_network_image: ^3.3.0       # Caché de imágenes
  
  # Almacenamiento Local
  hive: ^2.2.3                       # Base de datos local
  hive_flutter: ^1.1.0
  
  # Seguridad
  flutter_secure_storage: ^9.0.0     # Almacenamiento seguro de tokens
  
  # APIs y HTTP
  http: ^1.1.0
  dio: ^5.3.0                        # HTTP client mejorado
  
  # JSON y Serialización
  json_serializable: ^6.7.0
  json_annotation: ^4.8.0
  
  # Validación y Conversión
  uuid: ^4.0.0
  intl: ^0.19.0                      # Internacionalización
  
  # Imágenes
  image_picker: ^1.0.0               # Seleccionar fotos
  image_cropper: ^7.1.0              # Crop de imágenes
  permission_handler: ^11.4.0        # Permisos del dispositivo
  
  # PDF y Exportación
  pdf: ^3.10.0                       # Generar PDFs
  printing: ^5.11.0                  # Print/PDF
  
  # Gráficos
  fl_chart: ^0.63.0                  # Gráficos modernos
  
  # Logging
  firebase_crashlytics: ^3.4.0        # Reportes de errores
  
  # Modelos y DateTime
  freezed_annotation: ^2.4.0
  
  # Mapas (opcional para ubicación)
  geolocator: ^9.0.0                 # GPS
  
  # Biométricos (opcional)
  local_auth: ^2.1.0                 # Face ID / Fingerprint

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^2.0.0
  
  # Generación de código
  build_runner: ^2.4.0
  hive_generator: ^2.0.0
  json_serializable: ^6.7.0
  freezed: ^2.4.0
  
  # Testing
  mockito: ^5.4.0
  integration_test:
    sdk: flutter

# Configuración de generación de código
flutter_gen:
  assets:
    - assets/images/
    - assets/icons/
  fonts:
    enabled: true
```

---

## 3. Librerías Detalladas por Función

### State Management
| Librería | Propósito | Por qué |
|----------|-----------|---------|
| **flutter_riverpod** | Gestión de estado | Más moderno que Provider, mejor DI, excelente docs |
| **go_router** | Routing | Declarativo, fácil de usar, manejo de deep links |

### Firebase
| Librería | Versión | Nota |
|----------|---------|------|
| **firebase_core** | 2.24.0 | Inicialización de Firebase |
| **firebase_auth** | 4.15.0 | Autenticación |
| **cloud_firestore** | 4.14.0 | Base de datos |
| **firebase_storage** | 11.5.0 | Almacenamiento de fotos |
| **firebase_messaging** | 14.7.0 | Notificaciones push |

### UI & Diseño
| Librería | Propósito |
|----------|-----------|
| **google_fonts** | Tipografía moderna y accesible |
| **flutter_staggered_grid_view** | Grids personalizados (dashboard) |
| **cached_network_image** | Caché automático de imágenes |

### Base de Datos Local
| Librería | Por qué Hive |
|----------|-------------|
| **hive** | Rápido, sin configuración, perfecto para caché |
| **isar** | (Alternativa) más moderno, pero Hive es más popular |

### Imágenes
| Librería | Función |
|----------|---------|
| **image_picker** | Seleccionar fotos de galería/cámara |
| **image_cropper** | Recortar y editar fotos |
| **permission_handler** | Solicitar permisos (cámara, fotos) |

### Exportación de Datos
| Librería | Función |
|----------|---------|
| **pdf** | Generar PDFs programáticamente |
| **printing** | Mostrar preview de PDF |

### Gráficos
| Librería | Por qué FL Chart |
|----------|------------------|
| **fl_chart** | Beautiful, performant, muchos tipos (line, bar, pie, etc) |

---

## 4. Estructura de Carpetas Recomendada

```
mi_camino/
│
├── android/                    # Código nativo Android
├── ios/                        # Código nativo iOS
├── web/                        # (Futuro) Web version
│
├── lib/
│   │
│   ├── main.dart              # Punto de entrada principal
│   │
│   ├── config/
│   │   ├── firebase_config.dart
│   │   ├── app_config.dart
│   │   └── constants.dart
│   │
│   ├── routes/
│   │   ├── app_router.dart     # Go Router config
│   │   └── route_names.dart    # Nombres de rutas
│   │
│   ├── theme/
│   │   ├── app_theme.dart      # Tema principal
│   │   ├── light_theme.dart    # Colores claros
│   │   ├── dark_theme.dart     # Colores oscuros
│   │   └── colors.dart
│   │
│   ├── screens/                # Pantallas principales
│   │   ├── splash/
│   │   ├── auth/
│   │   │   ├── login_screen.dart
│   │   │   ├── signup_screen.dart
│   │   │   └── forgot_password_screen.dart
│   │   ├── home/
│   │   │   └── home_screen.dart
│   │   ├── medications/
│   │   │   ├── medications_screen.dart
│   │   │   ├── medication_detail_screen.dart
│   │   │   ├── add_medication_screen.dart
│   │   │   └── adverse_effects_screen.dart
│   │   ├── symptoms/
│   │   │   ├── symptoms_screen.dart
│   │   │   ├── add_symptom_screen.dart
│   │   │   └── symptom_detail_screen.dart
│   │   ├── temperatures/
│   │   │   ├── temperatures_screen.dart
│   │   │   └── add_temperature_screen.dart
│   │   ├── exams/
│   │   │   ├── exams_screen.dart
│   │   │   ├── exam_detail_screen.dart
│   │   │   ├── add_exam_screen.dart
│   │   │   ├── ocr_exam_screen.dart
│   │   │   └── exam_analysis_screen.dart
│   │   ├── calendar/
│   │   │   ├── calendar_screen.dart
│   │   │   ├── event_detail_screen.dart
│   │   │   └── add_event_screen.dart
│   │   ├── diary/
│   │   │   ├── diary_screen.dart
│   │   │   ├── entry_detail_screen.dart
│   │   │   └── add_entry_screen.dart
│   │   ├── evolution/
│   │   │   ├── evolution_screen.dart
│   │   │   ├── charts_screen.dart
│   │   │   └── export_screen.dart
│   │   ├── hospitalizations/
│   │   │   ├── hospitalizations_screen.dart
│   │   │   ├── add_hospitalization_screen.dart
│   │   │   └── hospitalization_detail_screen.dart
│   │   ├── ai_chat/
│   │   │   ├── chat_screen.dart
│   │   │   └── chat_message_widget.dart
│   │   ├── profile/
│   │   │   ├── profile_screen.dart
│   │   │   └── edit_profile_screen.dart
│   │   ├── settings/
│   │   │   ├── settings_screen.dart
│   │   │   ├── notifications_settings_screen.dart
│   │   │   ├── privacy_settings_screen.dart
│   │   │   ├── appearance_settings_screen.dart
│   │   │   ├── backup_settings_screen.dart
│   │   │   └── about_screen.dart
│   │   └── notifications/
│   │       └── notifications_center_screen.dart
│   │
│   ├── widgets/                # Widgets reutilizables
│   │   ├── app_bar/
│   │   │   └── custom_app_bar.dart
│   │   ├── buttons/
│   │   │   ├── primary_button.dart
│   │   │   ├── secondary_button.dart
│   │   │   └── icon_button.dart
│   │   ├── cards/
│   │   │   ├── medication_card.dart
│   │   │   ├── symptom_card.dart
│   │   │   ├── exam_card.dart
│   │   │   ├── diary_card.dart
│   │   │   └── event_card.dart
│   │   ├── inputs/
│   │   │   ├── custom_text_field.dart
│   │   │   ├── custom_dropdown.dart
│   │   │   ├── date_picker_field.dart
│   │   │   ├── time_picker_field.dart
│   │   │   └── slider_field.dart
│   │   ├── dialogs/
│   │   │   ├── confirmation_dialog.dart
│   │   │   ├── error_dialog.dart
│   │   │   └── success_dialog.dart
│   │   ├── loaders/
│   │   │   ├── loading_spinner.dart
│   │   │   └── skeleton_loader.dart
│   │   ├── states/
│   │   │   ├── empty_state.dart
│   │   │   ├── error_state.dart
│   │   │   └── no_data_state.dart
│   │   └── navigation/
│   │       ├── bottom_nav_bar.dart
│   │       └── drawer.dart
│   │
│   ├── models/                 # Modelos de datos / Entidades
│   │   ├── user/
│   │   │   ├── user.dart
│   │   │   ├── medical_info.dart
│   │   │   └── emergency_contact.dart
│   │   ├── medication/
│   │   │   ├── medication.dart
│   │   │   └── adverse_effect.dart
│   │   ├── symptom/
│   │   │   └── symptom.dart
│   │   ├── temperature/
│   │   │   └── temperature.dart
│   │   ├── exam/
│   │   │   ├── exam.dart
│   │   │   ├── lab_result.dart
│   │   │   └── ocr_result.dart
│   │   ├── diary/
│   │   │   └── diary_entry.dart
│   │   ├── calendar/
│   │   │   └── calendar_event.dart
│   │   ├── hospitalization/
│   │   │   └── hospitalization.dart
│   │   ├── chat/
│   │   │   ├── chat_message.dart
│   │   │   └── conversation.dart
│   │   └── common/
│   │       └── error_response.dart
│   │
│   ├── providers/              # Riverpod Providers
│   │   ├── auth_provider.dart
│   │   ├── medication_provider.dart
│   │   ├── symptom_provider.dart
│   │   ├── temperature_provider.dart
│   │   ├── exam_provider.dart
│   │   ├── diary_provider.dart
│   │   ├── calendar_provider.dart
│   │   ├── hospitalization_provider.dart
│   │   ├── profile_provider.dart
│   │   ├── settings_provider.dart
│   │   ├── theme_provider.dart
│   │   ├── chat_provider.dart
│   │   └── connectivity_provider.dart
│   │
│   ├── repositories/           # Acceso a datos
│   │   ├── auth_repository.dart
│   │   ├── medication_repository.dart
│   │   ├── symptom_repository.dart
│   │   ├── temperature_repository.dart
│   │   ├── exam_repository.dart
│   │   ├── diary_repository.dart
│   │   ├── calendar_repository.dart
│   │   ├── hospitalization_repository.dart
│   │   ├── profile_repository.dart
│   │   ├── notification_repository.dart
│   │   └── backup_repository.dart
│   │
│   ├── services/               # Servicios externos
│   │   ├── firebase_service.dart
│   │   ├── storage_service.dart
│   │   ├── openai_service.dart
│   │   ├── vision_ocr_service.dart
│   │   ├── notification_service.dart
│   │   ├── backup_service.dart
│   │   ├── pdf_export_service.dart
│   │   ├── auth_service.dart
│   │   ├── image_service.dart
│   │   └── connectivity_service.dart
│   │
│   ├── local_storage/          # Almacenamiento local
│   │   ├── hive_boxes.dart
│   │   ├── hive_adapters.dart
│   │   └── local_cache.dart
│   │
│   ├── utils/                  # Utilidades
│   │   ├── validators.dart     # Validación de inputs
│   │   ├── formatters.dart     # Formato de datos
│   │   ├── date_utils.dart     # Manejo de fechas
│   │   ├── image_utils.dart    # Manejo de imágenes
│   │   ├── logger.dart         # Logging
│   │   ├── constants.dart      # Constantes globales
│   │   ├── enums.dart          # Enums
│   │   ├── exceptions.dart     # Excepciones custom
│   │   └── extensions.dart     # Extensiones de Dart
│   │
│   ├── l10n/                   # Internacionalización (futuro)
│   │   ├── app_es.arb
│   │   └── app_en.arb
│   │
│   └── app.dart                # Widget raíz de la app
│
├── assets/
│   ├── images/
│   │   ├── logo.png
│   │   ├── icons/
│   │   └── illustrations/
│   └── fonts/
│       └── (Google Fonts descargadas si es necesario)
│
├── pubspec.yaml                # Dependencias
├── pubspec.lock
├── analysis_options.yaml        # Reglas de análisis
├── .env                        # Variables de entorno (no en git)
├── .gitignore
├── .github/
│   └── workflows/
│       ├── build.yml
│       ├── test.yml
│       └── deploy.yml
│
├── docs/
│   ├── 01_PANTALLAS_Y_FLUJOS.md
│   ├── 02_BASE_DE_DATOS.md
│   ├── 03_ARQUITECTURA_TECNICA.md
│   ├── 04_TECNOLOGIAS.md
│   ├── 05_PLAN_DESARROLLO.md
│   └── SETUP.md                # Instrucciones de setup inicial
│
├── test/
│   ├── unit/
│   │   ├── models/
│   │   ├── providers/
│   │   └── services/
│   ├── widget/
│   │   ├── screens/
│   │   └── widgets/
│   └── integration/
│       └── app_flow_test.dart
│
├── README.md
├── CONTRIBUTING.md
└── LICENSE
```

---

## 5. Configuración de pubspec.yaml Mínima

```yaml
name: mi_camino
description: Aplicación de salud para pacientes con cáncer
publish_to: 'none'

version: 1.0.0+1

environment:
  sdk: '>=3.0.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter

  # Core
  flutter_riverpod: ^2.4.0
  go_router: ^12.0.0
  
  # Firebase
  firebase_core: ^2.24.0
  firebase_auth: ^4.15.0
  cloud_firestore: ^4.14.0
  firebase_storage: ^11.5.0
  firebase_messaging: ^14.7.0
  
  # Storage
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  flutter_secure_storage: ^9.0.0
  
  # HTTP & API
  http: ^1.1.0
  dio: ^5.3.0
  
  # Images
  image_picker: ^1.0.0
  image_cropper: ^7.1.0
  permission_handler: ^11.4.0
  cached_network_image: ^3.3.0
  
  # UI
  google_fonts: ^6.0.0
  flutter_staggered_grid_view: ^0.7.0
  fl_chart: ^0.63.0
  
  # PDF
  pdf: ^3.10.0
  printing: ^5.11.0
  
  # Others
  uuid: ^4.0.0
  intl: ^0.19.0
  json_annotation: ^4.8.0
  freezed_annotation: ^2.4.0

dev_dependencies:
  flutter_test:
    sdk: flutter

  flutter_lints: ^2.0.0
  build_runner: ^2.4.0
  hive_generator: ^2.0.0
  json_serializable: ^6.7.0
  freezed: ^2.4.0
  mockito: ^5.4.0

flutter:
  uses-material-design: true
  
  assets:
    - assets/images/
    - assets/icons/
```

---

## 6. Scripts Útiles en pubspec.yaml (Futuro)

```yaml
scripts:
  setup: "flutter pub get && dart run build_runner build --delete-conflicting-outputs"
  analyze: "flutter analyze"
  format: "dart format ."
  test: "flutter test"
  build_runner: "dart run build_runner build --delete-conflicting-outputs"
  build_watch: "dart run build_runner watch"
```

---

## 7. Instrucciones de Setup Inicial

```bash
# Clonar repo
git clone https://github.com/tu-usuario/mi-camino.git
cd mi-camino

# Instalar Flutter (si no está instalado)
# Descargar de https://flutter.dev/docs/get-started/install

# Obtener dependencias
flutter pub get

# Generar código (models, freezed, etc.)
flutter pub run build_runner build --delete-conflicting-outputs

# Configurar Firebase
# 1. Crear proyecto en Firebase Console
# 2. Descargar google-services.json (Android)
# 3. Descargar GoogleService-Info.plist (iOS)
# 4. Colocar en directorios correctos

# Ejecutar en emulador/dispositivo
flutter run

# Build APK
flutter build apk --split-per-abi

# Build AAB (para Play Store)
flutter build appbundle
```

---

## 8. Performance y Recomendaciones

- **Dart null safety:** Usar en todo el proyecto (ya es requerido)
- **Code style:** Seguir análisis_options.yaml
- **Linting:** flutter analyze antes de commits
- **Testing:** Mínimo 70% cobertura de código
- **Logging:** Usar Firebase Crashlytics para producción

---

## 9. Alternativas Consideradas y Por Qué se Rechazaron

| Librería | Razón de rechazo |
|----------|------------------|
| **BLoC** | Más verboso que Riverpod, curva de aprendizaje pronunciada |
| **GetX** | Mezcla demasiadas cosas, no recomendado para apps grandes |
| **Provider** | Riverpod es versión mejorada de Provider |
| **SQLite local** | Hive es más moderno y fácil para este caso |
| **Realm** | Overkill para nuestra escala, Hive es suficiente |
| **Moor/Floor** | Más complejo, Hive es más simple |

---

## 10. Links Útiles

- [Flutter Official](https://flutter.dev)
- [Dart Official](https://dart.dev)
- [Riverpod Docs](https://riverpod.dev)
- [Firebase for Flutter](https://firebase.google.com/docs/flutter/setup)
- [Go Router](https://pub.dev/packages/go_router)
- [FL Chart](https://pub.dev/packages/fl_chart)

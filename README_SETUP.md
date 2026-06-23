# 📱 Flutter Basics - Mi Camino

## Lo que se acaba de crear

```
lib/
├── main.dart                    ← Punto de entrada
├── config/
│   └── constants.dart          ← Constantes globales
├── routes/
│   └── app_router.dart         ← Navegación (Go Router + Riverpod)
├── theme/
│   ├── app_colors.dart         ← Colores (light + dark)
│   └── app_theme.dart          ← Temas completos
├── screens/
│   ├── splash/
│   │   └── splash_screen.dart  ← Pantalla inicial (3 segundos)
│   ├── auth/
│   │   └── login_screen.dart   ← Login con validación
│   └── home/
│       └── home_screen.dart    ← Dashboard
├── models/
│   ├── user_model.dart         ← Modelo de Usuario
│   └── auth_model.dart         ← Estados de auth
├── services/
│   ├── firebase_service.dart   ← Inicialización Firebase
│   └── firebase_options.dart   ← Config Firebase
├── utils/
│   ├── validators.dart         ← Validaciones
│   ├── logger.dart             ← Logging
│   ├── exceptions.dart         ← Excepciones custom
│   ├── extensions.dart         ← Extensiones útiles
│   └── formatters.dart         ← Formateo de datos
└── widgets/                    ← (Vacío, pronto)

pubspec.yaml                    ← 30+ dependencias
```

## 🚀 Próximos Pasos

### 1. Descargar Flutter (si no lo tienes)
```powershell
# Verificar si está instalado
flutter --version

# Si no está:
# Ve a https://flutter.dev/docs/get-started/install/windows
# Descarga, extrae en C:\flutter
# Añade C:\flutter\bin al PATH
# Reinicia PowerShell
```

### 2. Instalar dependencias
```powershell
cd c:\Users\crist\Documents\GitHub\Mi-Camino
flutter pub get
```

### 3. Ejecutar la app
```powershell
flutter run
```

Debería ver:
1. Pantalla de splash (3 segundos)
2. Pantalla de login
3. Si hace click en "Iniciar Sesión" → Dashboard

## 📚 Estructura Explicada

### main.dart
- Punto de entrada
- Usa `ProviderScope` (Riverpod)
- Configura temas claro/oscuro
- Integra `GoRouter` para navegación

### Screens
- **splash_screen.dart**: Animación de bienvenida
- **login_screen.dart**: Formulario con validación
- **home_screen.dart**: Dashboard con accesos rápidos

### Theme
- **app_colors.dart**: Paleta de colores (verde/azul/naranja)
- **app_theme.dart**: Estilos de componentes (AppBar, Button, TextField, etc.)

### Utilities
- **validators.dart**: Valida email, password, edad, etc.
- **logger.dart**: Logs estructurados
- **extensions.dart**: Métodos útiles (capitalize, isToday, etc.)
- **formatters.dart**: Formatea datos (temperatura, fecha, etc.)

## 🎨 Tema Actual

**Colores principales:**
- Verde (primario): #2E7D32
- Azul (secundario): #1976D2
- Naranja (acento): #FF6F00

**Soporta modo oscuro** (automático según settings del dispositivo)

## 🔧 Configuración Pendiente

### 1. Firebase Configuration
Edita `lib/services/firebase_options.dart`:
- Reemplaza `YOUR_PROJECT_ID` con tu ID de Firebase
- Reemplaza API keys
- O usa `flutterfire` CLI: `flutterfire configure`

### 2. Google Services
- **Android**: Necesita `google-services.json` en `android/app/`
- **iOS**: Necesita `GoogleService-Info.plist` en `ios/Runner/`

### 3. Pubspec.yaml
- Si falta algo, ejecuta `flutter pub get` nuevamente
- Si hay conflictos, ejecuta `flutter clean && flutter pub get`

## 🧪 Testing Manual

### Pantalla Splash
- Se muestra 3 segundos
- Luego va a login automáticamente

### Pantalla Login
- Email: Validación de formato
- Password: Mínimo 8 caracteres (TODO: Validación más estricta)
- Botón "Iniciar Sesión": Simula login 1 segundo, luego va a home

### Dashboard
- Muestra tarjeta de "Estado de hoy"
- Grid de accesos rápidos (6 items)
- Lista de recordatorios
- Bottom navigation bar funcional

## 🔗 Próximo Módulo: Autenticación Real

Siguiente tarea:
1. Integrar Firebase Auth
2. Crear AuthNotifier (Riverpod)
3. Guardar sesión en SecureStorage
4. Mostrar usuario logueado
5. Implementar logout

¿Quieres continuar? 👉 `flutter run`

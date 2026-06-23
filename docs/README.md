# 🏥 Mi Camino - Documentación Completa

## Bienvenida

Esta es la documentación completa para el desarrollo de **Mi Camino**, una aplicación móvil integral para pacientes con cáncer y enfermedades hematológicas.

---

## 📑 Documentación por Temas

### 1. [Pantallas y Flujos](./01_PANTALLAS_Y_FLUJOS.md)
- **Qué:** Descripción de todas las pantallas de la app
- **Por qué:** Entender el flujo de usuario y experiencia
- **Contenido:**
  - 15+ pantallas principales
  - Flujos de navegación
  - Wireframes ASCII
  - Información de datos en cada pantalla

**Lee esto si:** Quieres entender cómo se ve la app y cómo navega el usuario.

---

### 2. [Base de Datos](./02_BASE_DE_DATOS.md)
- **Qué:** Estructura completa de Firestore y Cloud Storage
- **Por qué:** Tener claro cómo se guardan y estructuran los datos
- **Contenido:**
  - 10 colecciones principales
  - Documentos de ejemplo (JSON)
  - Índices recomendados
  - Reglas de seguridad
  - Estimaciones de tamaño

**Lee esto si:** Necesitas entender la estructura de datos o implementar repositorios.

---

### 3. [Arquitectura Técnica](./03_ARQUITECTURA_TECNICA.md)
- **Qué:** Cómo está diseñada la lógica interna de la app
- **Por qué:** Facilita implementación consistente y mantenibilidad
- **Contenido:**
  - Capas de la arquitectura
  - Flujo de datos
  - Patrones de estado (Riverpod)
  - Seguridad
  - Performance
  - Diagrama de componentes

**Lee esto si:** Estás implementando servicios, providers o repositories.

---

### 4. [Tecnologías y Librerías](./04_TECNOLOGIAS.md)
- **Qué:** Stack tecnológico completo y todas las dependencias
- **Por qué:** Decidimos usar estas tecnologías por buenas razones
- **Contenido:**
  - Stack principal (Flutter, Firebase, OpenAI)
  - 30+ dependencias recomendadas
  - Estructura completa de carpetas (lib/)
  - Pubspec.yaml mínimo
  - Setup inicial
  - Alternativas consideradas

**Lee esto si:** Necesitas saber qué librerías usar o qué hace cada una.

---

### 5. [Plan de Desarrollo Modular](./05_PLAN_DESARROLLO.md)
- **Qué:** Roadmap paso a paso de cómo construir la app
- **Por qué:** Dividimos en módulos para avance incremental
- **Contenido:**
  - 19 módulos definidos
  - Cronograma de 12 semanas
  - Dependencias entre módulos
  - Criterios de éxito
  - Proceso de desarrollo

**Lee esto si:** Eres desarrollador y necesitas saber qué hacer ahora.

---

## 🎯 Cómo Empezar

### Paso 1: Leer la Documentación (1-2 horas)

**Orden recomendado:**
1. Este archivo (README)
2. Pantallas y Flujos
3. Plan de Desarrollo Modular (ver cronograma)
4. Tecnologías (referencias futuras)
5. Base de Datos (cuando implementes repositorios)
6. Arquitectura (cuando implementes lógica de negocio)

---

### Paso 2: Preparar el Entorno (2-3 horas)

#### Requisitos previos:
- VS Code instalado
- Flutter SDK 3.22+ instalado
- Android Studio (para SDK Android)
- Cuenta de Google / Firebase
- (Opcional) Xcode si quieres compilar para iOS

#### Verificar:
```bash
flutter doctor
```

Debe mostrar todas las herramientas en verde (✓).

---

### Paso 3: Setup Inicial del Proyecto

**Ver archivo:** [04_TECNOLOGIAS.md - Instrucciones de Setup](./04_TECNOLOGIAS.md#7-instrucciones-de-setup-inicial)

```bash
# 1. Clonar o crear repo
git clone https://github.com/tu-usuario/mi-camino.git
cd mi-camino

# 2. Instalar dependencias
flutter pub get

# 3. Generar código
flutter pub run build_runner build --delete-conflicting-outputs

# 4. Configurar Firebase
# (Ver instrucciones en Setup)

# 5. Ejecutar
flutter run
```

---

### Paso 4: Comenzar con Módulo 1 (Autenticación)

**Ver archivo:** [05_PLAN_DESARROLLO.md - Módulo 1](./05_PLAN_DESARROLLO.md#módulo-1-autenticación-semana-1-2)

Empezar con las pantallas de Login, Signup y Recuperar Contraseña.

---

## 📊 Resumen Ejecutivo

### La Idea
Mi Camino es una aplicación de salud que ayuda a pacientes con cáncer a:
- 📋 Registrar su tratamiento (medicamentos, quimioterapia)
- 🌡️ Monitorear síntomas y temperatura
- 📊 Visualizar evolución de exámenes
- 💬 Obtener información con IA
- 📈 Exportar reportes para sus médicos

### El Usuario
- Pacientes adultos/adolescentes con cáncer
- Enfermedades hematológicas
- Necesitan seguimiento estructurado
- Quieren data organizada para compartir con médicos

### Beneficios Clave
1. **Mejor adherencia:** Recordatorios y seguimiento
2. **Detección temprana:** Síntomas/valores críticos
3. **Empoderamiento:** Conocer tu progreso
4. **Privacidad:** Solo el paciente controla sus datos
5. **Bajo costo:** Usar servicios gratuitos

---

## 🏗️ Arquitectura de 30,000 pies

```
┌─────────────────────────────────────┐
│  Pantallas de Usuario (Flutter)     │
│  - Home, Medicamentos, Exámenes...  │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│  Lógica de Negocio (Riverpod)       │
│  - Providers, States, Notifiers     │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│  Datos (Repositories + Hive Cache)  │
│  - Acceso a Firestore y Storage     │
└──────────────┬──────────────────────┘
               │
      ┌────────┼────────┐
      │        │        │
      ▼        ▼        ▼
  Firebase  OpenAI   Google
  (BDD)     (Chat)   (OCR)
```

---

## 📁 Estructura de Carpetas Principal

```
mi_camino/
├── lib/
│   ├── screens/          # Pantallas principales (15+)
│   ├── widgets/          # Widgets reutilizables
│   ├── models/           # Entidades de datos
│   ├── providers/        # Gestión de estado (Riverpod)
│   ├── repositories/     # Acceso a datos
│   ├── services/         # Firebase, OpenAI, OCR, etc.
│   ├── theme/            # Temas y estilos
│   ├── routes/           # Navegación (Go Router)
│   ├── utils/            # Validadores, formatters
│   └── main.dart         # Punto de entrada
│
├── docs/
│   ├── 01_PANTALLAS_Y_FLUJOS.md
│   ├── 02_BASE_DE_DATOS.md
│   ├── 03_ARQUITECTURA_TECNICA.md
│   ├── 04_TECNOLOGIAS.md
│   ├── 05_PLAN_DESARROLLO.md
│   └── README.md (este archivo)
│
├── test/                 # Tests unitarios y widgets
├── assets/               # Imágenes, iconos
├── pubspec.yaml          # Dependencias
└── README.md
```

---

## 🚀 Tecnologías Elegidas

### Frontend
- **Flutter** - Un solo código para Android e iOS
- **Dart** - Lenguaje moderno y fácil
- **Riverpod** - Gestión de estado limpia

### Backend
- **Firebase Firestore** - Base de datos en la nube
- **Cloud Storage** - Almacenamiento de fotos
- **Firebase Auth** - Autenticación segura
- **Cloud Messaging** - Notificaciones push

### IA
- **OpenAI API** - Chat inteligente
- **Google ML Kit** - OCR para hemogramas

### ¿Por qué?
- Modernas, fáciles de aprender
- Comunidad grande y recursos
- Generosas capas gratuitas
- Escalables

---

## 📋 Funcionalidades (MVP)

### Autenticación ✓
- Login / Signup
- Recuperar contraseña
- Sesión persistente

### Medicamentos
- CRUD completo
- Recordatorios
- Efectos adversos
- Adherencia (%)

### Síntomas
- Registro diario
- Severidad (1-10)
- Historial
- Fotos adjuntas

### Temperatura
- Registrar
- Gráfico 30 días
- Alertas (fiebre)

### Exámenes
- Cargar fotos
- Valores manuales
- Historial

### Diario Personal
- Escribir entradas
- Estado de ánimo (emojis)
- Historial

### Calendario
- Eventos (quimio, citas)
- Recordatorios
- Recurrencia

### Gráficos
- Hemoglobina
- Temperatura
- Plaquetas
- Adherencia

### Configuración
- Modo oscuro
- Idioma
- Notificaciones
- Copias de seguridad

---

## 🎯 Fases de Desarrollo

### ⏱️ Fase 1: MVP (8 semanas)
Core functionality: Auth, Medicamentos, Síntomas, Temp, Exámenes, Diario, Calendario, Gráficos

### 🚀 Fase 2: Avanzado (4 semanas)
OCR Hemogramas, Chat IA, Análisis IA, Notificaciones, Conexión médico

### 🔧 Fase 3: Optimización
Wearables, Comunidad, Integraciones

---

## ⏰ Cronograma (Estimado para 1 Developer)

| Semana | Hito |
|--------|------|
| 1 | Setup + Autenticación |
| 2 | Perfil + Calendario |
| 3-4 | Medicamentos + Síntomas |
| 5 | Temperatura + Exámenes |
| 6 | Diario + Gráficos |
| 7 | Hospitalizaciones + PDF |
| 8 | **MVP COMPLETADO** |
| 9-10 | OCR + Chat IA |
| 11-12 | Notificaciones + Médicos |
| 12 | **FASE 2 COMPLETADA** |

---

## 🧪 Calidad

### Testing
- Unit tests: Modelos, validaciones
- Widget tests: Componentes UI
- Integration tests: Flujos completos

### Estándares
- Dart Linting activado
- 60%+ code coverage (objetivo)
- Sin errores de análisis

### Performance
- Inicio: < 3 segundos
- Cambio de pantalla: < 1 segundo
- Caché local funcional

---

## 🔒 Seguridad

### Datos
- Firestore rules: usuario solo ve sus datos
- Cloud Storage: acceso controlado por usuario
- Tokens: almacenados en Secure Storage

### API Keys
- Firebase: segura por defecto
- OpenAI: en backend (nunca en cliente)
- Google Vision: segura por defecto

### Privacidad
- GDPR-like (LSSI-CE en España)
- Opción de eliminar cuenta
- No compartimos datos con 3eros

---

## 🤝 Cómo Contribuir

1. Clonar el repo
2. Crear rama `feature/nombre`
3. Seguir estructura de carpetas
4. Hacer tests
5. Pull request
6. Code review

---

## 📚 Recursos Útiles

### Official Docs
- [Flutter Docs](https://flutter.dev/docs)
- [Dart Docs](https://dart.dev/guides)
- [Firebase Flutter](https://firebase.google.com/docs/flutter/setup)

### Paquetes Clave
- [Riverpod](https://riverpod.dev)
- [Go Router](https://pub.dev/packages/go_router)
- [FL Chart](https://pub.dev/packages/fl_chart)

### Comunidades
- [Flutter Community](https://github.com/fluttercommunity)
- [Stack Overflow - Flutter](https://stackoverflow.com/questions/tagged/flutter)
- [Reddit r/Flutter](https://reddit.com/r/Flutter)

---

## 🆘 Solucionar Problemas Comunes

### Flutter doctor muestra errores
```bash
flutter doctor -v
# Seguir las instrucciones para instalar lo faltante
```

### Conflictos de dependencias
```bash
flutter pub get
flutter pub upgrade
```

### Errores de compilación
```bash
# Limpiar y reconstruir
flutter clean
flutter pub get
flutter run
```

### Firebase no conecta
- Verificar `google-services.json` en lugar correcto
- Verificar que Firebase project está en Google Cloud Console
- Verificar permisos en Firestore rules

---

## 📞 Preguntas Frecuentes

**P: ¿Puedo empezar sin saber Flutter?**
R: Sí. Esta documentación explica paso a paso. Habrá que aprender Dart/Flutter durante el desarrollo.

**P: ¿Cuánto cuesta?**
R: Firebase tier gratuito cubre MVP para 100+ usuarios. 0€ inicialmente.

**P: ¿Funciona offline?**
R: Sí. Hive cache local + sincronización automática cuando hay conexión.

**P: ¿Se puede compartir con médicos?**
R: Sí. Módulo 17 implementa conexión médico-paciente.

**P: ¿Cómo reporto un bug?**
R: Crear Issue en GitHub con descripción detallada, pasos para reproducir, y logs.

---

## 📝 Siguiente Paso

👉 **Comienza aquí:** [Plan de Desarrollo Modular](./05_PLAN_DESARROLLO.md#-módulo-1-autenticación-semana-1-2)

---

## 📄 Licencia

MIT License - Libre para usar, modificar y distribuir.

---

## 👋 Comentarios Finales

Esta documentación es **viva**. Actualiza según aprendas y encuentres mejoras.

**¡Bienvenido al proyecto Mi Camino! Juntos vamos a ayudar a muchos pacientes.** 💪

---

_Última actualización: Junio 2024_
_Versión: 1.0.0_
_Estado: Fase de Planificación (Listo para Setup)_

# 🏥 Mi Camino

## Aplicación Móvil para Pacientes con Cáncer y Enfermedades Hematológicas

Una aplicación integral, moderna y escalable que ayuda a pacientes a registrar y monitorear su tratamiento, síntomas, exámenes y progreso durante su terapia oncológica.

---

## 🎯 Visión

Empoderar a los pacientes con cáncer proporcionándoles una herramienta para:
- 📋 Registrar medicamentos, tratamientos y síntomas
- 🌡️ Monitorear temperatura y evolución de exámenes
- 📊 Visualizar gráficos de progreso
- 💬 Obtener información aclaratoria con IA (sin reemplazar al médico)
- 📄 Exportar reportes para sus médicos
- 🔒 Mantener sus datos privados y seguros

---

## ✨ Características Principales

### MVP (Fase 1)
- ✅ Autenticación segura (Firebase Auth)
- ✅ Perfil personalizado del paciente
- ✅ Calendario de tratamientos
- ✅ Registro de medicamentos con adherencia
- ✅ Registro de síntomas diarios
- ✅ Seguimiento de temperatura
- ✅ Historial de exámenes/hemogramas
- ✅ Diario personal con estado de ánimo
- ✅ Gráficos de evolución (hemoglobina, temperatura, etc.)
- ✅ Calendario de hospitalizaciones
- ✅ Exportación a PDF
- ✅ Configuración completa (tema oscuro, idioma, notificaciones)

### Fase 2 (En Progreso)
- 🚀 OCR automático de hemogramas desde fotos
- 🚀 Chat con IA para preguntas médicas generales
- 🚀 Análisis automático de exámenes
- 🚀 Notificaciones push inteligentes
- 🚀 Conexión médico-paciente

---

## 🛠️ Stack Tecnológico

### Frontend
- **Framework:** Flutter 3.22+
- **Lenguaje:** Dart 3.4+
- **Estado:** Riverpod

### Backend
- **Base de Datos:** Cloud Firestore
- **Autenticación:** Firebase Auth
- **Almacenamiento:** Cloud Storage
- **Notificaciones:** Firebase Cloud Messaging

### IA & Externos
- **Chat IA:** OpenAI API (GPT-4/3.5)
- **OCR:** Google ML Kit Vision / Cloud Vision API

---

## 📚 Documentación

### Lee estos archivos en orden:

1. **[📑 Guía Completa](./docs/README.md)** - Comienza aquí
2. **[📱 Pantallas y Flujos](./docs/01_PANTALLAS_Y_FLUJOS.md)** - UI/UX de la aplicación
3. **[🗄️ Base de Datos](./docs/02_BASE_DE_DATOS.md)** - Estructura de Firestore
4. **[🏗️ Arquitectura](./docs/03_ARQUITECTURA_TECNICA.md)** - Cómo funciona internamente
5. **[🛠️ Tecnologías](./docs/04_TECNOLOGIAS.md)** - Dependencias y setup
6. **[📋 Plan Modular](./docs/05_PLAN_DESARROLLO.md)** - Cronograma de desarrollo

---

## 🚀 Empezar Rápido

### Requisitos
- Flutter SDK 3.22+
- Dart 3.4+
- VS Code + extensiones Flutter/Dart
- Android Studio (para SDK Android)
- Cuenta de Firebase

### Setup

```bash
# 1. Clonar repo
git clone https://github.com/tu-usuario/mi-camino.git
cd mi-camino

# 2. Instalar dependencias
flutter pub get

# 3. Generar código
flutter pub run build_runner build --delete-conflicting-outputs

# 4. Configurar Firebase
# - Crear proyecto en Firebase Console
# - Descargar google-services.json (Android)
# - Descargar GoogleService-Info.plist (iOS)
# - Colocar en directorios correctos

# 5. Ejecutar
flutter run
```

**Más detalles:** [Setup Completo](./docs/04_TECNOLOGIAS.md#7-instrucciones-de-setup-inicial)

---

## 📁 Estructura del Proyecto

```
mi_camino/
├── lib/
│   ├── screens/          # Pantallas principales
│   ├── widgets/          # Componentes reutilizables
│   ├── models/           # Entidades de datos
│   ├── providers/        # Gestión de estado (Riverpod)
│   ├── repositories/     # Acceso a datos
│   ├── services/         # Firebase, OpenAI, OCR, etc.
│   ├── theme/            # Temas y estilos
│   ├── routes/           # Navegación
│   ├── utils/            # Utilidades
│   └── main.dart
│
├── docs/                 # 📚 Documentación completa
├── assets/               # Imágenes e iconos
├── test/                 # Tests
└── pubspec.yaml          # Dependencias
```

---

## 📅 Cronograma de Desarrollo

| Fase | Semanas | Hito | Estado |
|------|---------|------|--------|
| Setup | 1 | Proyecto + Firebase | ✅ Planificado |
| **MVP** | 2-8 | Core features | 🔄 En progreso |
| Fase 2 | 9-12 | IA + Avanzado | ⏳ Próximo |
| Fase 3 | 13+ | Wearables + Community | 📋 Futuro |

**Seguimiento en:** [Plan Modular Detallado](./docs/05_PLAN_DESARROLLO.md)

---

## 🎓 Modelos de Aprendizaje

Cada módulo se desarrolla paso a paso:

1. **Pantallas** - Wireframes y flujos
2. **Modelos** - Estructura de datos
3. **Servicios** - Conexión con Firebase/APIs
4. **Providers** - Gestión de estado
5. **Integración** - Tests y pulido
6. **Documentación** - Explicaciones claras

---

## 🤝 Cómo Contribuir

1. Fork el repositorio
2. Crea una rama `feature/tu-feature`
3. Haz commits descriptivos
4. Abre un Pull Request
5. Sigue el [guía de contribución](./CONTRIBUTING.md)

---

## 🐛 Reportar Bugs

Abre un [Issue en GitHub](https://github.com/tu-usuario/mi-camino/issues) con:
- Descripción del problema
- Pasos para reproducir
- Logs de error
- Dispositivo/sistema operativo

---

## 📞 Soporte

- 📚 **Documentación:** Ver carpeta `/docs`
- 💬 **Preguntas:** Abre una Discussion en GitHub
- 🔗 **Links útiles:** [Flutter Docs](https://flutter.dev), [Firebase Docs](https://firebase.google.com/docs)

---

## 📝 Licencia

MIT License - Libre para usar, modificar y distribuir

---

## 🙏 Agradecimientos

- Flutter & Dart communities
- Firebase team
- OpenAI
- Todos los que contribuyen

---

## 📊 Estado del Proyecto

- **Versión:** 1.0.0-alpha
- **Estado:** Fase de Planificación
- **Última actualización:** Junio 2024
- **Mantenedor:** Tu nombre

---

## 🎯 Próximos Pasos

👉 **Comienza aquí:** [Documentación Completa](./docs/README.md)

¡Ayudando a pacientes, un commit a la vez! 💪
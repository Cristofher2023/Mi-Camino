# 🎉 ¡Bienvenido a Mi Camino!

## ¿Qué es este proyecto?

**Mi Camino** es una aplicación móvil de salud para pacientes con cáncer y enfermedades hematológicas.

Te ayudará a:
- 📋 Registrar medicamentos, síntomas, temperatura
- 📊 Ver gráficos de tu evolución
- 💬 Chatear con una IA sobre tus exámenes
- 📄 Exportar reportes para tu médico
- 🔒 Mantener tus datos privados

---

## 📚 Por Dónde Empiezo?

### Si eres DISEÑADOR o quieres ver la UI:
1. Lee [Pantallas y Flujos](./01_PANTALLAS_Y_FLUJOS.md)
2. Mira los wireframes ASCII
3. Diseña en Figma siguiendo los estilos

### Si eres DESARROLLADOR:
1. Lee [Documentación Completa](./README.md)
2. Sigue [Tecnologías](./04_TECNOLOGIAS.md) para setup
3. Inicia con [Plan Modular](./05_PLAN_DESARROLLO.md)

### Si eres PRODUCT MANAGER:
1. Lee esta página
2. Lee [Base de Datos](./02_BASE_DE_DATOS.md) para entender flujos
3. Lee [Plan Modular](./05_PLAN_DESARROLLO.md) para timeline

---

## 🚀 Inicio Rápido (Dev)

```bash
# 1. Setup
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs

# 2. Configurar Firebase (ver docs)

# 3. Ejecutar
flutter run
```

---

## 📊 Estado Actual

- ✅ Planificación completa
- ✅ Arquitectura diseñada
- ✅ Base de datos definida
- ✅ Stack tecnológico elegido
- ⏳ Módulo 1 (Auth) - Por comenzar

---

## 🏗️ Arquitectura Simplificada

```
Flutter UI
    ↓
Riverpod (Estado)
    ↓
Repositorios
    ↓
Firebase + APIs
```

---

## 📁 Carpetas Principales

```
docs/
├── README.md                    ← Guía completa
├── 01_PANTALLAS_Y_FLUJOS.md     ← 15+ pantallas
├── 02_BASE_DE_DATOS.md          ← Estructura Firestore
├── 03_ARQUITECTURA_TECNICA.md   ← Cómo funciona todo
├── 04_TECNOLOGIAS.md            ← Qué paquetes usar
└── 05_PLAN_DESARROLLO.md        ← Cronograma (8+ semanas)
```

---

## 🎯 Funcionalidades (MVP)

### Core
- ✅ Autenticación (Login/Signup)
- ✅ Perfil de usuario
- ✅ Calendario de eventos
- ✅ Medicamentos (CRUD)
- ✅ Síntomas (registro diario)
- ✅ Temperatura (con gráficos)
- ✅ Exámenes (historial)
- ✅ Diario personal
- ✅ Gráficos de evolución
- ✅ Exportación a PDF
- ✅ Configuración completa

### Avanzado (Fase 2)
- 🚀 OCR de hemogramas
- 🚀 Chat con IA
- 🚀 Notificaciones push
- 🚀 Conexión médico-paciente

---

## 🛠️ Tech Stack

| Capa | Tecnología | Por Qué |
|------|-----------|--------|
| **UI** | Flutter | Multiplataforma (iOS + Android) |
| **Lógica** | Riverpod | Estado limpio y moderno |
| **Base Datos** | Firestore | Cloud, real-time, gratis |
| **Autenticación** | Firebase Auth | Segura, built-in |
| **Almacenamiento** | Cloud Storage | Fotos en la nube |
| **IA** | OpenAI + Google Vision | Chat + OCR |

---

## 📅 Timeline

| Semana | Qué | Estado |
|--------|-----|--------|
| 1 | Setup + Auth | 🟡 Próximo |
| 2 | Perfil + Calendario | ⏳ Luego |
| 3-8 | Core features | ⏳ Después |
| 9-12 | IA + Avanzado | ⏳ Futuro |

---

## 🎓 Cómo Aprender

Cada módulo tiene:
1. **Especificación** - Qué debe hacer
2. **Modelos** - Estructura de datos
3. **Servicio** - Conexión con Firebase
4. **Provider** - Gestión de estado
5. **Pantalla** - UI
6. **Test** - Calidad

Todo explicado paso a paso.

---

## 🤔 Preguntas Frecuentes

**P: ¿Necesito saber Flutter?**
A: No. Aprenderás durante el desarrollo. Tenemos docs.

**P: ¿Cuánto cuesta?**
A: Gratis (Firebase tier gratuito cubre MVP).

**P: ¿Funciona sin internet?**
A: Sí. Caché local + sincronización automática.

**P: ¿Cómo agrego mi feature?**
A: Ver [Plan Modular](./05_PLAN_DESARROLLO.md) y hacer PR.

---

## 📞 Ayuda

- 📖 Lee la docs correspondiente
- 🔗 Busca en Stack Overflow
- 💬 Abre un issue en GitHub
- 🤝 Pregunta en la comunidad Flutter

---

## 🚀 Próximo Paso

### Si eres DESARROLLADOR:
→ Lee [Tecnologías](./04_TECNOLOGIAS.md#7-instrucciones-de-setup-inicial)

### Si eres DISEÑADOR:
→ Lee [Pantallas](./01_PANTALLAS_Y_FLUJOS.md)

### Si quieres ENTENDER TODO:
→ Lee [Guía Completa](./README.md)

---

## ✨ Misión

*Ayudar a pacientes con cáncer a llevar el control de su salud.*

**¡Vamos!** 💪

---

_Última actualización: Junio 2024_

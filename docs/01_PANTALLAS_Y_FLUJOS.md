# 📱 Pantallas y Flujos de Usuario

## 1. Flujo de Autenticación

### 1.1 Pantalla de Splash
- **Propósito:** Pantalla inicial (2-3 segundos) mientras se carga la app y se verifica sesión.
- **Elementos:** Logo, nombre de la app, animación simple.
- **Flujo:** Si hay sesión válida → Dashboard. Si no → Inicio de Sesión.

### 1.2 Pantalla de Inicio de Sesión
- **Propósito:** Permitir acceso a usuarios ya registrados.
- **Campos:** Email, Contraseña.
- **Botones:**
  - "Iniciar Sesión" (valida con Firebase)
  - "¿No tienes cuenta? Registrate" (va a Registro)
  - "¿Olvidaste contraseña?" (envía link de recuperación)
- **Validaciones:** Email válido, contraseña mínimo 8 caracteres.

### 1.3 Pantalla de Registro
- **Propósito:** Crear nueva cuenta de paciente.
- **Campos:**
  - Nombre completo
  - Email
  - Contraseña (mín. 8 caracteres)
  - Confirmar contraseña
  - Fecha de nacimiento (DatePicker)
  - Género (Dropdown: Masculino, Femenino, Otro)
  - Diagnóstico (Dropdown: Leucemia, Linfoma, Mieloma, Otros)
  - Número de teléfono (opcional)
- **Botones:**
  - "Crear Cuenta" (guarda en Firebase Auth + Firestore)
  - "Volver" (regresa a Inicio de Sesión)
- **Flujo post-registro:** Validación de email → Dashboard con diálogo de bienvenida.

---

## 2. Flujo Principal - Dashboard (Home)

### 2.1 Pantalla de Inicio/Dashboard
- **Propósito:** Resumen rápido de información clave y acceso a todas las funciones.
- **Secciones:**
  1. **Header personalizado:** "Hola, [Nombre]" + Foto de perfil + Fecha/Hora
  2. **Widget de Estado Hoy:**
     - Temperatura actual (si está registrada)
     - Medicamentos por tomar hoy
     - Próximo ciclo de quimioterapia
  3. **Accesos rápidos (Grid 2x3):**
     - 🏥 Mis Medicamentos
     - 📋 Mis Síntomas
     - 📊 Mis Exámenes
     - 📅 Calendario
     - 🌡️ Temperatura
     - 📔 Mi Diario
  4. **Recordatorios próximos** (lista de 3 próximos eventos)
  5. **Botón flotante rojo:** "+ Nuevo Registro" (acceso rápido)
- **Modo oscuro:** Colores oscuros con acentos en verde/azul claro.

---

## 3. Flujo de Calendario

### 3.1 Pantalla de Calendario
- **Propósito:** Visualizar ciclos de quimioterapia, citas y medicamentos planificados.
- **Elementos:**
  1. **Calendario mensual**
     - Días con eventos resaltados (colores diferentes por tipo: quimio=rojo, cita=azul, medicamento=verde)
  2. **Navegación:** Flechas mes anterior/siguiente
  3. **Leyenda de colores** (parte inferior o swipe)
  4. **Detalles del día seleccionado:**
     - Lista de eventos para ese día
     - Opción de editar/eliminar
  5. **Botón "Nuevo Evento"** (abre diálogo para agregar)
- **Modal "Agregar Evento":**
  - Tipo (Quimioterapia, Cita médica, Medicamento, Recordatorio)
  - Fecha y hora
  - Descripción
  - Notificación previa (15 min, 1 hora, 1 día antes)
  - Recurrencia (una vez, semanal, cada 2 semanas, mensual)

---

## 4. Flujo de Medicamentos

### 4.1 Pantalla Mis Medicamentos
- **Propósito:** Registro y seguimiento de medicamentos en tratamiento.
- **Elementos:**
  1. **Búsqueda/Filtro** (por nombre, tipo, estado activo/completado)
  2. **Lista de medicamentos:**
     - Nombre del medicamento
     - Dosis y frecuencia (ej: 500mg cada 8 horas)
     - Fecha de inicio y fin (si aplica)
     - Estado (Activo/Completado)
     - Ícono de alerta si hay efecto adverso registrado
  3. **Botón "Agregar Medicamento"**
  4. **Tap en medicamento → Detalle**

### 4.2 Pantalla Detalle Medicamento
- **Información:**
  - Nombre, dosis, frecuencia
  - Indicaciones
  - Efectos adversos potenciales
  - Fecha de inicio/fin
  - Número de dosis tomadas vs. planificadas
- **Gráfico pequeño:** Adherencia en últimas 2 semanas (%)
- **Botones:**
  - "Marcar como tomado hoy" (si corresponde)
  - "Registrar efecto adverso"
  - "Editar"
  - "Eliminar"

### 4.3 Pantalla Registrar Efecto Adverso
- **Campos:**
  - Medicamento (pre-seleccionado)
  - Efecto (Dropdown: Náusea, Vómito, Fatiga, Mareo, Otros)
  - Severidad (1-10 slider)
  - Descripción (texto libre)
  - Fecha y hora
  - Acciones tomadas (texto libre)
- **Botón:** "Guardar y notificar al médico" (opcional checkbox)

---

## 5. Flujo de Síntomas

### 5.1 Pantalla Mis Síntomas
- **Propósito:** Registro diario de síntomas y cambios en el estado.
- **Elementos:**
  1. **Síntomas frecuentes (checkboxes rápidos):**
     - Fiebre, Náusea, Vómito, Fatiga, Dolor, Inflamación, Otros
  2. **Filtro:** Últimos 7 días, 30 días, todo
  3. **Lista de registros históricos** (más recientes primero)
     - Síntoma, severidad, fecha/hora, nota personal
  4. **Botón "Nuevo Registro de Síntoma"**

### 5.2 Pantalla Registrar Síntoma
- **Campos:**
  - Síntomas (Checkboxes múltiples)
  - Severidad de cada uno (1-10 slider)
  - Descripción adicional
  - Foto opcional (adjuntar imagen)
  - Hora del registro
  - ¿Requiere atención médica? (toggle)
- **Botón:** "Guardar" → Vuelve a Mis Síntomas

---

## 6. Flujo de Temperatura

### 6.1 Pantalla Mis Temperaturas
- **Propósito:** Registro y seguimiento de fiebre.
- **Elementos:**
  1. **Gráfico de línea:** Últimos 30 días
     - Eje Y: Temperatura (35-41°C)
     - Eje X: Fechas
     - Zona normal (36-37.5°C) en verde, zona de alerta en rojo
  2. **Últimos registros (tabla):**
     - Fecha, Hora, Temperatura, Nota
  3. **Botón "Registrar Temperatura Ahora"**

### 6.2 Pantalla Registrar Temperatura
- **Campos:**
  - Temperatura (input numérico, rango 35-42°C)
  - Hora del registro (auto-rellenada con hora actual)
  - Ubicación (axilar, oral, rectal, Dropdown)
  - Síntomas asociados (checkboxes: escalofríos, sudor)
  - Nota personal
  - ¿Requiere atención médica? (toggle - se activa si temp > 38.5°C)
- **Botón:** "Guardar"

---

## 7. Flujo de Exámenes

### 7.1 Pantalla Mis Exámenes
- **Propósito:** Visualizar historial de hemogramas y otros exámenes.
- **Elementos:**
  1. **Filtro:** Tipo de examen (Hemograma, Bioquímica, PCR, etc.), mes, año
  2. **Lista de exámenes (cards):**
     - Tipo, Fecha, Resultado rápido (ej: "Hb: 12.5 g/dL")
     - Ícono de estado (✓ normal, ⚠ alerta)
  3. **Botón "Agregar Examen"** (para cargar fotos/resultados)

### 7.2 Pantalla Detalle Examen
- **Información:**
  - Tipo de examen, Fecha
  - Valores reportados (tabla)
  - Foto del examen (si existe)
  - Notas médico
- **Botones:**
  - "Ver IA análisis" (abre análisis automático si aplica)
  - "Editar"
  - "Compartir con médico"
  - "Exportar"

### 7.3 Pantalla Cargar Examen
- **Campos:**
  - Tipo de examen (Dropdown)
  - Fecha del examen
  - Opción 1: Cargar foto del examen (OCR automático)
  - Opción 2: Ingresar valores manualmente
  - Notas personales
- **Botón:** "Guardar"
- **Flujo OCR:** Si es foto → Google ML Kit extrae datos → Pre-rellena campos → Usuario revisa y confirma

---

## 8. Flujo de Gráficos de Evolución

### 8.1 Pantalla Evolución (Analytics)
- **Propósito:** Visualizar gráficos de evolución de parámetros clave.
- **Pestañas/Secciones:**
  1. **Hemoglobina:** Gráfico línea (últimos 3 meses)
  2. **Temperatura:** Gráfico línea con zonas de alerta
  3. **Plaquetas:** Gráfico línea
  4. **Leucocitos:** Gráfico línea
  5. **Adherencia a medicamentos:** Gráfico barras (% por semana)
  6. **Síntomas:** Gráfico nube de palabras (síntomas más frecuentes)
- **Exportar:** Botón para generar reporte PDF

---

## 9. Flujo de Hospitalizaciones

### 9.1 Pantalla Mis Hospitalizaciones
- **Propósito:** Registro de ingresos hospitalarios.
- **Elementos:**
  1. **Lista de hospitalizaciones:**
     - Fecha de ingreso, Fecha de egreso, Motivo, Duración
  2. **Botón "Nueva Hospitalización"**

### 9.2 Pantalla Registrar Hospitalización
- **Campos:**
  - Fecha de ingreso
  - Fecha de egreso (opcional si aún está internado)
  - Hospital
  - Motivo del ingreso
  - Diagnóstico durante internación
  - Tratamientos realizados
  - Medicamentos administrados durante internación
  - Notas personales / Observaciones
  - Fotos (adjuntar exámenes o notas médicas)
- **Botón:** "Guardar"

---

## 10. Flujo de Diario Personal

### 10.1 Pantalla Mi Diario
- **Propósito:** Registro libre de emociones, reflexiones y experiencias.
- **Elementos:**
  1. **Calendario mini** (lado izquierdo) con días que tienen entradas marcados
  2. **Listado de entradas** (más recientes primero)
     - Fecha, Primer párrafo (preview), Estado de ánimo (emoji)
  3. **Botón "Nueva Entrada"**
  4. **Búsqueda/Filtro por fecha**

### 10.2 Pantalla Leer Entrada de Diario
- **Elementos:**
  - Fecha, Hora
  - Texto completo
  - Estado de ánimo (emoji grande)
  - Botones: "Editar", "Eliminar", "Compartir"

### 10.3 Pantalla Escribir/Editar Entrada
- **Campos:**
  - Fecha (auto-rellenada con hoy)
  - Estado de ánimo (Emoji picker: 😢 Mal, 😐 Neutral, 🙂 Bien, 😊 Muy bien)
  - Texto libre (editor rich text si es posible, sino texto plano)
  - Fotos adjuntas (opcional)
- **Botón:** "Guardar"
- **Auto-guardado:** Cada 2 minutos

---

## 11. Flujo de IA - Chat

### 11.1 Pantalla Chat con IA
- **Propósito:** Responder preguntas generales sobre exámenes y síntomas (aclarando que no reemplaza al médico).
- **Elementos:**
  1. **Header:** "Asistente Médico IA" + Descargo: "No reemplaza consulta médica"
  2. **Historial de conversación** (burbujas: usuario derecha azul, IA izquierda gris)
  3. **Campo de entrada:** Texto + Botón "Enviar"
  4. **Sugerencias rápidas** (si chat vacío):
     - "¿Qué significa hemoglobina baja?"
     - "¿Cuándo debo ir al hospital?"
     - "¿Qué efectos puede tener este medicamento?"
  5. **Botón "Limpiar chat"** o "Nueva conversación"

### 11.2 Integración IA-Exámenes
- **En Detalle Examen:**
  - Botón "Analizar con IA" → Abre chat pre-cargado con datos del examen
  - IA explica qué significan los valores, rangos normales, cuándo preocuparse

---

## 12. Flujo de Perfil

### 12.1 Pantalla Mi Perfil
- **Propósito:** Ver y editar información personal del paciente.
- **Secciones:**
  1. **Foto de perfil** (editable)
  2. **Información Personal:**
     - Nombre completo
     - Email
     - Fecha de nacimiento (Edad calculada)
     - Género
     - Teléfono
  3. **Información Médica:**
     - Diagnóstico principal
     - Fecha de diagnóstico
     - Oncólogo/Médico principal (nombre, email, teléfono)
     - Alergias conocidas
  4. **Contacto de Emergencia:**
     - Nombre
     - Relación
     - Teléfono
  5. **Botones:** "Editar", "Ver términos", "Cerrar sesión"

### 12.2 Pantalla Editar Perfil
- **Campos editables:**
  - Foto (galería o cámara)
  - Nombre
  - Teléfono
  - Oncólogo (con búsqueda si está en base de datos)
  - Alergias
  - Contacto emergencia
- **Botón:** "Guardar cambios"

---

## 13. Flujo de Configuración

### 13.1 Pantalla Configuración
- **Secciones:**
  1. **Notificaciones:**
     - Activar/Desactivar por tipo (Medicamentos, Síntomas, Citas)
     - Horario silencioso
  2. **Privacidad:**
     - Compartir con médico (toggle por dato)
     - Sincronización automática
  3. **Seguridad:**
     - Cambiar contraseña
     - Autenticación biométrica (huella/cara)
  4. **Apariencia:**
     - Modo oscuro (On/Off/Auto)
     - Tamaño de fuente (pequeño, normal, grande)
     - Idioma (Español, Inglés)
  5. **Datos:**
     - "Copias de seguridad" (ver última, crear manual)
     - "Exportar datos" (PDF)
     - "Eliminar cuenta" (con confirmación)
  6. **Acerca de:**
     - Versión app, Política privacidad, Términos

### 13.2 Pantalla Copias de Seguridad
- **Elementos:**
  - Última sincronización (fecha/hora)
  - Tamaño de datos
  - Botón "Sincronizar ahora"
  - Botón "Restaurar desde copia anterior" (si hay varias)
  - Frecuencia automática (cada día, cada semana, nunca)

### 13.3 Pantalla Exportar Datos
- **Opciones:**
  - Seleccionar qué incluir (Medicamentos, Exámenes, Síntomas, Diario)
  - Rango de fechas
  - Formato (PDF, CSV)
  - Botón "Generar y descargar"

---

## 14. Flujo de Notificaciones

### 14.1 Centro de Notificaciones
- **Pantalla:** Centro de notificaciones (acceso rápido desde header o menú)
- **Elementos:**
  1. **Pestañas:** Todas, Medicamentos, Síntomas, Citas, Recordatorios
  2. **Lista de notificaciones** (más recientes primero)
  3. **Marcar como leída/no leída**
  4. **Eliminar**

---

## 15. Flujo de IA - OCR Hemogramas

### 15.1 Integración Automática
- **En Pantalla "Cargar Examen":**
  1. Usuario toma foto del hemograma
  2. Google ML Kit / Vision API extrae texto
  3. Sistema identifica valores (Hb, RBC, WBC, Plaquetas, etc.)
  4. Pre-rellena campos en la pantalla
  5. Usuario revisa y confirma valores

---

## 16. Estructura de Navegación (Navigation Drawer)

**Bottom Navigation (5 items principales):**
1. 🏠 Inicio
2. 📅 Calendario
3. ➕ Nuevo Registro (botón central destacado)
4. 📊 Evolución
5. ⚙️ Más (menú con Perfil, Configuración, Chat IA)

**Menú Hamburguesa / Drawer:**
- Mi Perfil
- Mis Medicamentos
- Mis Síntomas
- Mis Exámenes
- Mi Diario
- Mis Temperaturas
- Mis Hospitalizaciones
- Chat IA
- Configuración
- Copias de seguridad
- Cerrar sesión

---

## 17. Wireframes ASCII (Referencia Rápida)

### Dashboard (Home)
```
┌─────────────────────────┐
│ Hola, Juan ❤️ [🔔]      │
├─────────────────────────┤
│   ESTADO HOY            │
│ Temp: 37.2°  Meds: 3    │
├─────────────────────────┤
│ 📋 Meds │ 🌡️ Temp      │
│ 📊 Exam │ 📔 Diary     │
│ 📅 Cal  │ ➕ Add       │
├─────────────────────────┤
│ PRÓXIMOS RECORDATORIOS  │
│ • Medicamento 10:00     │
│ • Cita médica mañana    │
└─────────────────────────┘
```

### Calendario
```
┌─────────────────────────┐
│  ◄ JUNIO 2024 ►         │
├─────┬─────┬─────┬───────┤
│ L  │ M  │ M  │ J  │ V  │
├─────┼─────┼─────┼─────┤
│  1  │ 2● │ 3  │ 4▲ │ 5  │
│ 6   │ 7  │ 8●● │ 9  │ 10 │
│...
├─────────────────────────┤
│ ● = Quimio  ▲ = Cita    │
└─────────────────────────┘
```

---

## Resumen de Pantallas
- **Autenticación:** 3 pantallas (Splash, Login, Registro)
- **Principal:** 1 Dashboard
- **Gestión:** 14 pantallas funcionales (Med, Síntomas, Temp, Exámenes, Diario, etc.)
- **IA:** 1 Chat, integración en exámenes
- **Configuración:** 3 pantallas
- **Total inicial: ~22 pantallas**

---

## Próximos Pasos
1. Crear wireframes en Figma (detallados con colores, tipografía)
2. Definir flujos de datos entre pantallas
3. Validaciones de entrada en cada formulario
4. Mensajes de error/éxito

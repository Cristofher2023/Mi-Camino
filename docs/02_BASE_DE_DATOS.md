# 🗄️ Diseño de Base de Datos - Cloud Firestore

## Estructura de Colecciones

```
Firebase Firestore Database
│
├── users/ (Colección)
│   └── {userId}/
│       ├── personalInfo (Document)
│       ├── medicalInfo (Document)
│       ├── preferences (Document)
│       └── emergencyContact (Document)
│
├── medications/ (Sub-colección de users)
│   └── {userId}/medications/
│       └── {medicationId}/ (Document)
│
├── symptoms/ (Sub-colección)
│   └── {userId}/symptoms/
│       └── {symptomId}/ (Document)
│
├── temperatures/ (Sub-colección)
│   └── {userId}/temperatures/
│       └── {tempId}/ (Document)
│
├── exams/ (Sub-colección)
│   └── {userId}/exams/
│       └── {examId}/ (Document)
│
├── diaryEntries/ (Sub-colección)
│   └── {userId}/entries/
│       └── {entryId}/ (Document)
│
├── hospitalizations/ (Sub-colección)
│   └── {userId}/hospitalizations/
│       └── {hospitalizationId}/ (Document)
│
├── calendarEvents/ (Sub-colección)
│   └── {userId}/events/
│       └── {eventId}/ (Document)
│
├── chatHistory/ (Sub-colección)
│   └── {userId}/conversations/
│       └── {conversationId}/ (Document)
│
└── medicianConnections/ (Colección)
    └── {connectionId}/ (Document)
```

---

## Detalle de Documentos por Colección

### 1. USERS Collection

#### users > {userId} > personalInfo
```
{
  userId: "user_123",
  fullName: "Juan Pérez García",
  email: "juan@example.com",
  dateOfBirth: "1985-03-15",
  gender: "Masculino",
  phone: "+34 666 123 456",
  profilePhotoURL: "gs://bucket/users/user_123/profile.jpg",
  profilePhotoPath: "gs://bucket/users/user_123/profile.jpg",
  createdAt: Timestamp(2024-06-23T10:00:00Z),
  updatedAt: Timestamp(2024-06-23T10:00:00Z)
}
```

#### users > {userId} > medicalInfo
```
{
  userId: "user_123",
  primaryDiagnosis: "Leucemia Linfoblástica Aguda (LLA)",
  diagnosisDate: "2023-06-15",
  primaryOncologist: {
    name: "Dr. Carlos Rodríguez",
    email: "crodrriguez@hospital.com",
    phone: "+34 912 345 678",
    hospital: "Hospital La Paz"
  },
  knownAllergies: ["Penicilina", "Aspirin"],
  chronicConditions: ["Hipertensión"],
  currentTreatmentPhase: "Induction",
  treatmentStartDate: "2023-06-20",
  expectedEndDate: "2024-12-20",
  notes: "Respuesta inicial buena al protocolo ALL-PETHEMA",
  updatedAt: Timestamp(2024-06-23T10:00:00Z)
}
```

#### users > {userId} > preferences
```
{
  userId: "user_123",
  language: "es",
  darkMode: true,
  fontSize: "normal",
  notificationsEnabled: {
    medications: true,
    appointments: true,
    symptoms: false
  },
  quietHoursStart: "22:00",
  quietHoursEnd: "08:00",
  shareWithPhysician: {
    medications: true,
    exams: true,
    symptoms: true,
    temperatures: true,
    hospitalizations: true
  },
  biometricAuthEnabled: true,
  autoBackupFrequency: "daily",
  updatedAt: Timestamp(2024-06-23T10:00:00Z)
}
```

#### users > {userId} > emergencyContact
```
{
  userId: "user_123",
  name: "María García",
  relationship: "Esposa",
  phone: "+34 666 789 012",
  email: "maria@example.com",
  address: "Calle Principal 123, Madrid",
  updatedAt: Timestamp(2024-06-23T10:00:00Z)
}
```

---

### 2. MEDICATIONS Sub-collection

#### users > {userId} > medications > {medicationId}
```
{
  medicationId: "med_001",
  userId: "user_123",
  name: "Metotrexato",
  dosage: "500 mg",
  frequency: {
    type: "weekly", // daily, every12h, every8h, weekly, monthly
    daysOfWeek: ["Monday", "Thursday"],
    timeOfDay: ["09:00"],
    intervalDays: 7
  },
  indication: "Tratamiento de leucemia linfoblástica",
  startDate: Timestamp(2023-06-20T00:00:00Z),
  endDate: Timestamp(2024-06-20T00:00:00Z),
  prescribedBy: "Dr. Carlos Rodríguez",
  status: "active", // active, completed, suspended
  adverseEffects: ["Náusea", "Vómito", "Fatiga"],
  sideEffectsSeverity: 5, // 1-10
  sideEffectsNotes: "Náuseas principalmente en horas de la tarde",
  adherencePercentage: 95,
  takenDates: [
    {
      date: Timestamp(2024-06-20T09:00:00Z),
      taken: true,
      notes: "Tomado con alimento"
    },
    {
      date: Timestamp(2024-06-22T09:00:00Z),
      taken: false,
      reason: "Olvido"
    }
  ],
  importantNotes: "Evitar junto a ciertos alimentos",
  createdAt: Timestamp(2023-06-20T10:00:00Z),
  updatedAt: Timestamp(2024-06-23T10:00:00Z)
}
```

---

### 3. SYMPTOMS Sub-collection

#### users > {userId} > symptoms > {symptomId}
```
{
  symptomId: "sym_001",
  userId: "user_123",
  date: Timestamp(2024-06-23T14:30:00Z),
  symptoms: [
    {
      name: "Fiebre",
      severity: 7, // 1-10
      description: "Sensación de calor sin frío"
    },
    {
      name: "Náusea",
      severity: 4,
      description: "Ligera, manejable"
    }
  ],
  additionalNotes: "Síntomas aparecieron después del medicamento",
  photoURLs: ["gs://bucket/symptoms/sym_001_photo1.jpg"],
  requiresMedicalAttention: true,
  medicalAttentionNotes: "Considerar visita de emergencia",
  createdAt: Timestamp(2024-06-23T14:30:00Z),
  updatedAt: Timestamp(2024-06-23T14:30:00Z)
}
```

---

### 4. TEMPERATURES Sub-collection

#### users > {userId} > temperatures > {tempId}
```
{
  tempId: "temp_001",
  userId: "user_123",
  date: Timestamp(2024-06-23T18:00:00Z),
  temperatureCelsius: 38.5,
  location: "axilar", // axilar, oral, rectal, tympanic
  associatedSymptoms: ["Escalofríos", "Sudor nocturno"],
  personalNotes: "Fiebre después de sesión de quimio",
  requiresMedicalAttention: false,
  createdAt: Timestamp(2024-06-23T18:00:00Z),
  updatedAt: Timestamp(2024-06-23T18:00:00Z)
}
```

---

### 5. EXAMS Sub-collection

#### users > {userId} > exams > {examId}
```
{
  examId: "exam_001",
  userId: "user_123",
  type: "Hemograma Completo",
  date: Timestamp(2024-06-20T00:00:00Z),
  uploadDate: Timestamp(2024-06-23T10:00:00Z),
  labName: "Laboratorio Dr. Esteve",
  results: {
    hemoglobin: {
      value: 12.5,
      unit: "g/dL",
      normalRange: "13.5-17.5",
      status: "low" // low, normal, high
    },
    redBloodCells: {
      value: 4.2,
      unit: "M/µL",
      normalRange: "4.5-5.9",
      status: "low"
    },
    whiteBloodCells: {
      value: 3.5,
      unit: "K/µL",
      normalRange: "4.5-11",
      status: "low"
    },
    platelets: {
      value: 150,
      unit: "K/µL",
      normalRange: "150-400",
      status: "normal"
    }
    // ...más valores
  },
  photoURLs: ["gs://bucket/exams/exam_001.jpg"],
  ocrExtractedData: {
    method: "googleVision",
    confidence: 0.95,
    extractedText: "..."
  },
  aiAnalysis: {
    summary: "Hemoglobina baja, posible anemia...",
    recommendations: ["Aumentar hidratación", "Monitorear"],
    alarmSigns: ["Hemoglobina crítica si cae más"],
    generatedAt: Timestamp(2024-06-23T10:05:00Z)
  },
  physicianNotes: "Resultados esperados post-quimioterapia",
  personalNotes: "Me siento más cansado de lo normal",
  createdAt: Timestamp(2024-06-23T10:00:00Z),
  updatedAt: Timestamp(2024-06-23T10:00:00Z)
}
```

---

### 6. DIARY ENTRIES Sub-collection

#### users > {userId} > diaryEntries > entries > {entryId}
```
{
  entryId: "diary_001",
  userId: "user_123",
  date: Timestamp(2024-06-23T20:00:00Z),
  mood: "😊", // emoji representation
  moodScore: 7, // 1-10
  title: "Hoy fue un buen día",
  content: "A pesar de los síntomas, pude pasar tiempo con mi familia...",
  photoURLs: ["gs://bucket/diary/diary_001_photo1.jpg"],
  tags: ["familia", "esperanza", "gratitud"],
  isPrivate: true,
  createdAt: Timestamp(2024-06-23T20:00:00Z),
  updatedAt: Timestamp(2024-06-23T20:00:00Z)
}
```

---

### 7. HOSPITALIZATIONS Sub-collection

#### users > {userId} > hospitalizations > {hospitalizationId}
```
{
  hospitalizationId: "hosp_001",
  userId: "user_123",
  admissionDate: Timestamp(2024-06-15T00:00:00Z),
  dischargeDate: Timestamp(2024-06-20T00:00:00Z),
  hospital: "Hospital La Paz",
  admissionReason: "Fiebre persistente por neutropenia",
  diagnosis: "Infección bacteriana secundaria",
  treatments: [
    {
      treatment: "Antibióticos IV",
      type: "Cefotaxima 2g cada 8h",
      startDate: Timestamp(2024-06-15T00:00:00Z),
      endDate: Timestamp(2024-06-20T00:00:00Z)
    }
  ],
  medications: ["Cefotaxima", "Metronidazol", "Antipiréticos"],
  medicalStaff: "Dr. González (Infectología)",
  personnalNotes: "Internación difícil pero necesaria, mejora rápida",
  photoURLs: ["gs://bucket/hospitalizations/hosp_001_notes.jpg"],
  createdAt: Timestamp(2024-06-20T10:00:00Z),
  updatedAt: Timestamp(2024-06-20T10:00:00Z)
}
```

---

### 8. CALENDAR EVENTS Sub-collection

#### users > {userId} > calendarEvents > events > {eventId}
```
{
  eventId: "event_001",
  userId: "user_123",
  type: "chemotherapy", // chemotherapy, appointment, medication, reminder
  title: "Ciclo 4 Quimioterapia",
  description: "Metotrexato + Ciclofosfamida",
  startDate: Timestamp(2024-07-10T08:00:00Z),
  endDate: Timestamp(2024-07-10T14:00:00Z),
  location: "Hospital La Paz - Oncología",
  recurring: true,
  recurrencePattern: "every2weeks",
  recurrenceEndDate: Timestamp(2024-12-20T00:00:00Z),
  notificationsBefore: [
    {
      type: "minutesBefore",
      value: 60
    },
    {
      type: "daysBefore",
      value: 1
    }
  ],
  notes: "Llevar tarjeta del hospital",
  color: "#FF0000",
  allDay: false,
  createdAt: Timestamp(2024-06-23T10:00:00Z),
  updatedAt: Timestamp(2024-06-23T10:00:00Z)
}
```

---

### 9. CHAT HISTORY Sub-collection

#### users > {userId} > chatHistory > conversations > {conversationId}
```
{
  conversationId: "chat_001",
  userId: "user_123",
  title: "Preguntas sobre hemoglobina",
  messages: [
    {
      messageId: "msg_001",
      role: "user",
      content: "¿Qué significa hemoglobina baja?",
      timestamp: Timestamp(2024-06-23T15:30:00Z),
      attachedExamId: "exam_001" // opcional
    },
    {
      messageId: "msg_002",
      role: "assistant",
      content: "La hemoglobina es la proteína en los glóbulos rojos...",
      timestamp: Timestamp(2024-06-23T15:31:00Z),
      sources: ["Wikipedia", "MedlinePlus"]
    }
  ],
  createdAt: Timestamp(2024-06-23T15:30:00Z),
  updatedAt: Timestamp(2024-06-23T15:31:00Z)
}
```

---

### 10. PHYSICIAN CONNECTIONS Collection

#### medicianConnections > {connectionId}
```
{
  connectionId: "conn_001",
  patientUserId: "user_123",
  physicianUserId: "physician_456",
  physicianEmail: "doctor@hospital.com",
  physicianName: "Dr. Carlos Rodríguez",
  specialty: "Oncología",
  hospital: "Hospital La Paz",
  connectionStatus: "active", // pending, active, inactive
  permissionsGranted: {
    viewMedications: true,
    viewExams: true,
    viewSymptoms: true,
    viewTemperatures: true,
    viewHospitalizations: true,
    viewDiary: false
  },
  requestedAt: Timestamp(2024-06-20T10:00:00Z),
  approvedAt: Timestamp(2024-06-20T10:05:00Z),
  updatedAt: Timestamp(2024-06-23T10:00:00Z)
}
```

---

## Cloud Storage Structure (Firebase Storage)

```
gs://mi-camino-bucket/
│
├── users/
│   └── {userId}/
│       ├── profile/
│       │   └── profile.jpg
│       ├── symptoms/
│       │   ├── sym_001_photo1.jpg
│       │   └── sym_002_photo1.jpg
│       ├── exams/
│       │   ├── exam_001.jpg
│       │   ├── exam_001_ocr_result.txt
│       │   └── exam_002.pdf
│       ├── diary/
│       │   ├── diary_001_photo1.jpg
│       │   └── diary_002_photo1.jpg
│       ├── hospitalizations/
│       │   ├── hosp_001_notes.jpg
│       │   └── hosp_001_discharge.pdf
│       ├── exports/
│       │   ├── export_2024_06_23.pdf
│       │   └── export_2024_06_20.pdf
│       └── backups/
│           ├── backup_2024_06_23.json
│           └── backup_2024_06_22.json
```

---

## Índices de Firestore Recomendados

Para optimizar consultas comunes:

1. **Colección: users > {userId} > medications**
   - Campo: `status` (Ascending)
   - Campo: `startDate` (Descending)

2. **Colección: users > {userId} > symptoms**
   - Campo: `date` (Descending)
   - Campo: `requiresMedicalAttention` (Ascending)

3. **Colección: users > {userId} > temperatures**
   - Campo: `date` (Descending)

4. **Colección: users > {userId} > exams**
   - Campo: `date` (Descending)
   - Campo: `type` (Ascending)

5. **Colección: users > {userId} > calendarEvents**
   - Campo: `startDate` (Ascending)
   - Campo: `type` (Ascending)

---

## Reglas de Seguridad (Firestore Security Rules)

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Usuario accede solo a sus propios datos
    match /users/{userId}/{document=**} {
      allow read, write: if request.auth.uid == userId;
    }

    // Médicos pueden ver datos del paciente si hay conexión aprobada
    match /medicianConnections/{connectionId} {
      allow read: if request.auth.uid == resource.data.physicianUserId 
                  || request.auth.uid == resource.data.patientUserId;
      allow create: if request.auth.uid == resource.data.patientUserId;
      allow update, delete: if request.auth.uid == resource.data.patientUserId
                           && resource.data.connectionStatus == "active";
    }

    // Datos públicos o de sistema
    match /{document=**} {
      allow read, write: if false;
    }
  }
}
```

---

## Backups y Recuperación

- **Automático:** Diario a las 02:00 AM UTC (configurable en Settings)
- **Manual:** Usuario puede generar copia manual desde Settings
- **Restauración:** Por defecto, se restaura última copia disponible
- **Retención:** Guardar últimas 7 copias (rotación)

---

## Migraciones de Datos

Para actualizaciones futuras de esquema:
- Usar Firestore Migration Guide
- Versionado de documentos (`schemaVersion` field)
- Scripts de migración en backend (Cloud Functions)

---

## Relaciones entre Entidades

```
┌─────────────────┐
│     Users       │
└────────┬────────┘
         │
    ┌────┼────┐
    │    │    │
    ▼    ▼    ▼
Personal Medical Preferences
    Info    Info

Users --(1:N)--> Medications
Users --(1:N)--> Symptoms
Users --(1:N)--> Temperatures
Users --(1:N)--> Exams
Users --(1:N)--> DiaryEntries
Users --(1:N)--> Hospitalizations
Users --(1:N)--> CalendarEvents
Users --(1:N)--> ChatHistory
Users --(1:N)--> PhysicianConnections

PhysicianConnections --(N:1)--> MedicianProfile
```

---

## Tamaño Estimado de Documentos

- Usuario base: ~2 KB
- Medicamento: ~1.5 KB
- Síntoma: ~0.8 KB
- Temperatura: ~0.4 KB
- Examen: ~3 KB (+ fotos en Storage)
- Entrada diario: ~1 KB
- Evento calendario: ~0.5 KB
- Mensaje chat: ~0.3 KB

Estimación mensual por usuario activo:
- 10 medicamentos: 15 KB
- 30 síntomas: 24 KB
- 30 temperaturas: 12 KB
- 5 exámenes: 15 KB
- 30 entradas diario: 30 KB
- 50 eventos calendario: 25 KB
- 100 mensajes chat: 30 KB
- **Total: ~150 KB por usuario/mes**

Para 1000 usuarios: 150 MB/mes de datos

# Prompts Iniciales - LTI Talent Tracking System

## Prompt del Usuario #1

```
Lee el readme del proyecto
```

## Prompt del Usuario #2

```
Actúa como un experto DBA.

Tu misión es actualizar la base de datos con las nuevas entidades que nos permitan operar el flujo completo de aplicación para diversas posiciones.

Convierte el ERD en formato mermaid que se te proporciona, a un script SQL. Analiza la base de datos del código actual y el script SQL y expanda la estructura de datos usando las migraciones de Prisma.

Recuerda aplicar buenas practicas, como la definición de Indices y la normalización de la base datos, ya que el ERD proporcionado no cuenta con ello.

Por otra parte, verifica que puedes conectar, y que la estructura creada es correcta. También prueba a guardar algunos datos y realizar consultas. Propon distintas consultas para las verificaciones.

ERD:

erDiagram
     COMPANY {
         int id PK
         string name
     }
     EMPLOYEE {
         int id PK
         int company_id FK
         string name
         string email
         string role
         boolean is_active
     }
     POSITION {
         int id PK
         int company_id FK
         int interview_flow_id FK
         string title
         text description
         string status
         boolean is_visible
         string location
         text job_description
         text requirements
         text responsibilities
         numeric salary_min
         numeric salary_max
         string employment_type
         text benefits
         text company_description
         date application_deadline
         string contact_info
     }
     INTERVIEW_FLOW {
         int id PK
         string description
     }
     INTERVIEW_STEP {
         int id PK
         int interview_flow_id FK
         int interview_type_id FK
         string name
         int order_index
     }
     INTERVIEW_TYPE {
         int id PK
         string name
         text description
     }
     CANDIDATE {
         int id PK
         string firstName
         string lastName
         string email
         string phone
         string address
     }
     APPLICATION {
         int id PK
         int position_id FK
         int candidate_id FK
         date application_date
         string status
         text notes
     }
     INTERVIEW {
         int id PK
         int application_id FK
         int interview_step_id FK
         int employee_id FK
         date interview_date
         string result
         int score
         text notes
     }

     COMPANY ||--o{ EMPLOYEE : employs
     COMPANY ||--o{ POSITION : offers
     POSITION ||--|| INTERVIEW_FLOW : assigns
     INTERVIEW_FLOW ||--o{ INTERVIEW_STEP : contains
     INTERVIEW_STEP ||--|| INTERVIEW_TYPE : uses
     POSITION ||--o{ APPLICATION : receives
     CANDIDATE ||--o{ APPLICATION : submits
     APPLICATION ||--o{ INTERVIEW : has
     INTERVIEW ||--|| INTERVIEW_STEP : consists_of
     EMPLOYEE ||--o{ INTERVIEW : conducts


Debes de:
- Dejar copia de los scripts de cambio de modelo y migración .sql en la carpeta backend/prisma
- Guardar todos los prompts que intecambio contigo en un fichero prompts-iniciales.md en la carpeta prompts. (Guarda los prompts que te envío y los prompts internos que usas para realizar el trabajo)
- Actualizar el modelo schema.prisma e incluir la migración .sql que nos permitiría replicar la actualización de base de datos
```

---

## Prompts Internos Utilizados por el Asistente

### Análisis Inicial

**Prompt interno de análisis:**
```
Analizar el schema.prisma actual del proyecto para entender:
1. Qué modelos existen actualmente (Candidate, Education, WorkExperience, Resume)
2. Qué relaciones están definidas
3. Qué índices y constraints existen
4. Qué configuración de Prisma se utiliza (provider, datasource)
```

### Diseño del Script SQL

**Prompt interno de diseño:**
```
Convertir el ERD Mermaid a SQL aplicando buenas prácticas de DBA:

1. NORMALIZACIÓN:
   - Verificar que el ERD ya está en 3NF (tercera forma normal)
   - No hay campos repetidos ni dependencias transitivas

2. ÍNDICES A CREAR:
   - Índices en todas las claves foráneas (FKs) para optimizar JOINs
   - Índices en campos de búsqueda frecuente (email, status, name)
   - Índices compuestos para consultas comunes (companyId + isActive)
   - Índices únicos donde corresponda (email en Employee, name en InterviewType)

3. CONSTRAINTS:
   - Primary Keys con SERIAL autoincrement
   - Foreign Keys con acciones ON DELETE/ON UPDATE apropiadas:
     * CASCADE para relaciones dependientes (InterviewStep al eliminar Flow)
     * RESTRICT para evitar eliminar entidades referenciadas (Company)
     * SET NULL para referencias opcionales (Employee en Interview)
   - CHECK constraints para validaciones (score entre 0-10, salaryMin <= salaryMax)

4. TIMESTAMPS:
   - Agregar createdAt y updatedAt a todas las tablas para auditoría

5. TIPOS DE DATOS:
   - VARCHAR con longitudes apropiadas
   - TEXT para campos largos
   - DECIMAL(10,2) para salarios
   - TIMESTAMP(3) para fechas con precisión de milisegundos
   - BOOLEAN para flags
```

### Actualización del Schema Prisma

**Prompt interno de schema:**
```
Actualizar schema.prisma integrando:

1. Modelos existentes (preservar compatibilidad):
   - Candidate (agregar relación con Application)
   - Education, WorkExperience, Resume (sin cambios estructurales)

2. Nuevos modelos del ERD:
   - Company, Employee, InterviewType, InterviewFlow
   - InterviewStep, Position, Application, Interview

3. Relaciones Prisma:
   - @relation con fields y references
   - onDelete: Cascade, Restrict, SetNull según corresponda

4. Índices con @@index y @@unique:
   - Simples y compuestos
   - Únicos donde aplique

5. Documentación con /// comments para cada modelo
```

### Verificación y Pruebas

**Prompt interno de verificación:**
```
Plan de verificación de la base de datos:

1. ESTRUCTURA:
   - Listar todas las tablas creadas
   - Verificar índices creados
   - Confirmar foreign keys

2. DATOS DE PRUEBA:
   - Insertar datos en orden de dependencias:
     Company → Employee, InterviewType, InterviewFlow
     InterviewFlow → InterviewStep
     Company + InterviewFlow → Position
     Candidate (existente) → Application
     Application + InterviewStep + Employee → Interview

3. CONSULTAS DE VERIFICACIÓN:
   - Consultas simples de conteo
   - JOINs entre tablas relacionadas
   - Agregaciones con GROUP BY
   - Filtros con WHERE múltiples
   - Subconsultas y CTEs si aplica
```

### Consultas Propuestas

**Prompt interno de consultas:**
```
Diseñar 10 consultas SQL de verificación que cubran:

1. Resumen de datos por tabla (COUNT)
2. Posiciones abiertas con empresa (JOIN simple)
3. Candidatos con aplicaciones (JOIN múltiple)
4. Pipeline de entrevistas (JOIN complejo con ordenamiento)
5. Flujos de entrevista completos (estructura jerárquica)
6. Estadísticas de aplicaciones (GROUP BY con CASE)
7. Empleados activos por empresa (filtros + agregación)
8. Perfil completo de candidatos (LEFT JOINs)
9. Rendimiento de entrevistadores (métricas)
10. Búsqueda por rango salarial (filtros numéricos)
```

---

## Archivos Generados

| Archivo | Descripción |
|---------|-------------|
| `backend/prisma/schema.prisma` | Schema Prisma actualizado con todas las entidades |
| `backend/prisma/migrations/20260104_add_erd_entities/migration.sql` | Script de migración SQL |
| `backend/prisma/migration_erd_expansion.sql` | Script SQL documentado con buenas prácticas |
| `backend/prisma/seed_data.sql` | Datos de prueba para verificación |
| `backend/prisma/verification_queries.sql` | Consultas SQL de verificación |
| `backend/.env` | Configuración de conexión a base de datos |
| `prompts/prompts-iniciales.md` | Este archivo con los prompts utilizados |

---

## Resumen de Buenas Prácticas Aplicadas

### Índices Creados

| Tabla | Tipo | Índice | Propósito |
|-------|------|--------|-----------|
| Candidate | Unique | email | Evitar duplicados |
| Candidate | Compuesto | firstName, lastName | Búsqueda por nombre |
| Employee | Unique | email | Evitar duplicados |
| Employee | Compuesto | companyId, isActive | Empleados activos por empresa |
| Position | Simple | status, isVisible | Filtros frecuentes |
| Position | Compuesto | location, employmentType | Búsqueda de posiciones |
| Application | Unique | positionId, candidateId | Evitar aplicaciones duplicadas |
| Application | Compuesto | positionId, status | Pipeline por posición |
| Interview | Unique | applicationId, interviewStepId | Un paso por aplicación |
| InterviewStep | Unique | interviewFlowId, orderIndex | Orden único por flujo |

### Foreign Keys con Acciones

| Relación | ON DELETE | Razón |
|----------|-----------|-------|
| Education → Candidate | CASCADE | Eliminar educación si se elimina candidato |
| Employee → Company | RESTRICT | No eliminar empresa con empleados |
| InterviewStep → InterviewFlow | CASCADE | Eliminar pasos si se elimina flujo |
| Position → Company | RESTRICT | No eliminar empresa con posiciones |
| Application → Position | CASCADE | Eliminar aplicaciones si se elimina posición |
| Interview → Employee | SET NULL | Mantener entrevista si se elimina empleado |

### Timestamps de Auditoría

Todas las tablas incluyen:
- `createdAt`: Fecha de creación (default CURRENT_TIMESTAMP)
- `updatedAt`: Fecha de última actualización (auto-actualizado)

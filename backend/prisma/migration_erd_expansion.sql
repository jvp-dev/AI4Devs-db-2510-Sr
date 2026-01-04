-- =====================================================
-- LTI - Talent Tracking System
-- Database Migration Script - ERD Expansion
-- Author: DBA Expert
-- Description: Expande la base de datos con las nuevas
--              entidades para el flujo completo de aplicaciones
-- =====================================================

-- =====================================================
-- TABLA: Company
-- Descripción: Empresas que publican posiciones
-- =====================================================
CREATE TABLE "Company" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Índice para búsqueda por nombre de empresa
CREATE INDEX "Company_name_idx" ON "Company"("name");

-- =====================================================
-- TABLA: Employee
-- Descripción: Empleados de las empresas (reclutadores, entrevistadores)
-- =====================================================
CREATE TABLE "Employee" (
    "id" SERIAL PRIMARY KEY,
    "companyId" INTEGER NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "role" VARCHAR(100) NOT NULL,
    "isActive" BOOLEAN NOT NULL DEFAULT true,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "Employee_companyId_fkey" FOREIGN KEY ("companyId")
        REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

-- Índice único para email (un empleado por email)
CREATE UNIQUE INDEX "Employee_email_key" ON "Employee"("email");
-- Índice para FK companyId
CREATE INDEX "Employee_companyId_idx" ON "Employee"("companyId");
-- Índice para búsqueda de empleados activos
CREATE INDEX "Employee_isActive_idx" ON "Employee"("isActive");
-- Índice compuesto para empleados activos por empresa
CREATE INDEX "Employee_companyId_isActive_idx" ON "Employee"("companyId", "isActive");

-- =====================================================
-- TABLA: InterviewType
-- Descripción: Tipos de entrevista (técnica, RRHH, cultural, etc.)
-- =====================================================
CREATE TABLE "InterviewType" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(100) NOT NULL,
    "description" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Índice único para nombre de tipo de entrevista
CREATE UNIQUE INDEX "InterviewType_name_key" ON "InterviewType"("name");

-- =====================================================
-- TABLA: InterviewFlow
-- Descripción: Flujos de entrevista (plantillas de proceso)
-- =====================================================
CREATE TABLE "InterviewFlow" (
    "id" SERIAL PRIMARY KEY,
    "description" VARCHAR(500) NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- TABLA: InterviewStep
-- Descripción: Pasos dentro de un flujo de entrevista
-- =====================================================
CREATE TABLE "InterviewStep" (
    "id" SERIAL PRIMARY KEY,
    "interviewFlowId" INTEGER NOT NULL,
    "interviewTypeId" INTEGER NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "orderIndex" INTEGER NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "InterviewStep_interviewFlowId_fkey" FOREIGN KEY ("interviewFlowId")
        REFERENCES "InterviewFlow"("id") ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT "InterviewStep_interviewTypeId_fkey" FOREIGN KEY ("interviewTypeId")
        REFERENCES "InterviewType"("id") ON DELETE RESTRICT ON UPDATE CASCADE
);

-- Índices para FKs
CREATE INDEX "InterviewStep_interviewFlowId_idx" ON "InterviewStep"("interviewFlowId");
CREATE INDEX "InterviewStep_interviewTypeId_idx" ON "InterviewStep"("interviewTypeId");
-- Índice único compuesto para evitar duplicados de orden en un flujo
CREATE UNIQUE INDEX "InterviewStep_interviewFlowId_orderIndex_key" ON "InterviewStep"("interviewFlowId", "orderIndex");

-- =====================================================
-- TABLA: Position
-- Descripción: Posiciones/vacantes publicadas por empresas
-- =====================================================
CREATE TABLE "Position" (
    "id" SERIAL PRIMARY KEY,
    "companyId" INTEGER NOT NULL,
    "interviewFlowId" INTEGER NOT NULL,
    "title" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "status" VARCHAR(50) NOT NULL DEFAULT 'Draft',
    "isVisible" BOOLEAN NOT NULL DEFAULT false,
    "location" VARCHAR(255),
    "jobDescription" TEXT,
    "requirements" TEXT,
    "responsibilities" TEXT,
    "salaryMin" DECIMAL(10, 2),
    "salaryMax" DECIMAL(10, 2),
    "employmentType" VARCHAR(50),
    "benefits" TEXT,
    "companyDescription" TEXT,
    "applicationDeadline" DATE,
    "contactInfo" VARCHAR(255),
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "Position_companyId_fkey" FOREIGN KEY ("companyId")
        REFERENCES "Company"("id") ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT "Position_interviewFlowId_fkey" FOREIGN KEY ("interviewFlowId")
        REFERENCES "InterviewFlow"("id") ON DELETE RESTRICT ON UPDATE CASCADE,
    -- Constraint para validar que salaryMin <= salaryMax
    CONSTRAINT "Position_salary_check" CHECK ("salaryMin" IS NULL OR "salaryMax" IS NULL OR "salaryMin" <= "salaryMax")
);

-- Índices para FKs
CREATE INDEX "Position_companyId_idx" ON "Position"("companyId");
CREATE INDEX "Position_interviewFlowId_idx" ON "Position"("interviewFlowId");
-- Índice para búsqueda por estado
CREATE INDEX "Position_status_idx" ON "Position"("status");
-- Índice para posiciones visibles
CREATE INDEX "Position_isVisible_idx" ON "Position"("isVisible");
-- Índice compuesto para posiciones visibles por empresa
CREATE INDEX "Position_companyId_isVisible_idx" ON "Position"("companyId", "isVisible");
-- Índice compuesto para posiciones por ubicación y tipo de empleo
CREATE INDEX "Position_location_employmentType_idx" ON "Position"("location", "employmentType");
-- Índice para deadline de aplicación
CREATE INDEX "Position_applicationDeadline_idx" ON "Position"("applicationDeadline");

-- =====================================================
-- TABLA: Application
-- Descripción: Aplicaciones de candidatos a posiciones
-- =====================================================
CREATE TABLE "Application" (
    "id" SERIAL PRIMARY KEY,
    "positionId" INTEGER NOT NULL,
    "candidateId" INTEGER NOT NULL,
    "applicationDate" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "status" VARCHAR(50) NOT NULL DEFAULT 'Pending',
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "Application_positionId_fkey" FOREIGN KEY ("positionId")
        REFERENCES "Position"("id") ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT "Application_candidateId_fkey" FOREIGN KEY ("candidateId")
        REFERENCES "Candidate"("id") ON DELETE CASCADE ON UPDATE CASCADE
);

-- Índices para FKs
CREATE INDEX "Application_positionId_idx" ON "Application"("positionId");
CREATE INDEX "Application_candidateId_idx" ON "Application"("candidateId");
-- Índice único compuesto para evitar aplicaciones duplicadas
CREATE UNIQUE INDEX "Application_positionId_candidateId_key" ON "Application"("positionId", "candidateId");
-- Índice para búsqueda por estado
CREATE INDEX "Application_status_idx" ON "Application"("status");
-- Índice para fecha de aplicación
CREATE INDEX "Application_applicationDate_idx" ON "Application"("applicationDate");
-- Índice compuesto para aplicaciones por posición y estado
CREATE INDEX "Application_positionId_status_idx" ON "Application"("positionId", "status");

-- =====================================================
-- TABLA: Interview
-- Descripción: Entrevistas realizadas en el proceso de selección
-- =====================================================
CREATE TABLE "Interview" (
    "id" SERIAL PRIMARY KEY,
    "applicationId" INTEGER NOT NULL,
    "interviewStepId" INTEGER NOT NULL,
    "employeeId" INTEGER,
    "interviewDate" TIMESTAMP(3),
    "result" VARCHAR(50),
    "score" INTEGER,
    "notes" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT "Interview_applicationId_fkey" FOREIGN KEY ("applicationId")
        REFERENCES "Application"("id") ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT "Interview_interviewStepId_fkey" FOREIGN KEY ("interviewStepId")
        REFERENCES "InterviewStep"("id") ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT "Interview_employeeId_fkey" FOREIGN KEY ("employeeId")
        REFERENCES "Employee"("id") ON DELETE SET NULL ON UPDATE CASCADE,
    -- Constraint para validar score entre 0 y 10
    CONSTRAINT "Interview_score_check" CHECK ("score" IS NULL OR ("score" >= 0 AND "score" <= 10))
);

-- Índices para FKs
CREATE INDEX "Interview_applicationId_idx" ON "Interview"("applicationId");
CREATE INDEX "Interview_interviewStepId_idx" ON "Interview"("interviewStepId");
CREATE INDEX "Interview_employeeId_idx" ON "Interview"("employeeId");
-- Índice para búsqueda por resultado
CREATE INDEX "Interview_result_idx" ON "Interview"("result");
-- Índice para fecha de entrevista
CREATE INDEX "Interview_interviewDate_idx" ON "Interview"("interviewDate");
-- Índice único compuesto para evitar duplicados de paso por aplicación
CREATE UNIQUE INDEX "Interview_applicationId_interviewStepId_key" ON "Interview"("applicationId", "interviewStepId");

-- =====================================================
-- ÍNDICES ADICIONALES PARA TABLAS EXISTENTES
-- =====================================================

-- Índices para Education
CREATE INDEX IF NOT EXISTS "Education_candidateId_idx" ON "Education"("candidateId");

-- Índices para WorkExperience
CREATE INDEX IF NOT EXISTS "WorkExperience_candidateId_idx" ON "WorkExperience"("candidateId");

-- Índices para Resume
CREATE INDEX IF NOT EXISTS "Resume_candidateId_idx" ON "Resume"("candidateId");

-- =====================================================
-- COMENTARIOS DE TABLAS (Documentación)
-- =====================================================
COMMENT ON TABLE "Company" IS 'Empresas que publican posiciones de trabajo';
COMMENT ON TABLE "Employee" IS 'Empleados de las empresas (reclutadores, entrevistadores, managers)';
COMMENT ON TABLE "InterviewType" IS 'Catálogo de tipos de entrevista (técnica, RRHH, cultural, etc.)';
COMMENT ON TABLE "InterviewFlow" IS 'Plantillas de flujo de entrevista que definen el proceso de selección';
COMMENT ON TABLE "InterviewStep" IS 'Pasos individuales dentro de un flujo de entrevista';
COMMENT ON TABLE "Position" IS 'Posiciones/vacantes publicadas por las empresas';
COMMENT ON TABLE "Application" IS 'Aplicaciones de candidatos a posiciones específicas';
COMMENT ON TABLE "Interview" IS 'Entrevistas realizadas durante el proceso de selección';

-- =====================================================
-- FIN DEL SCRIPT DE MIGRACIÓN
-- =====================================================

-- =====================================================
-- LTI - Talent Tracking System
-- Verification Queries - Consultas de Verificación
-- =====================================================

-- =====================================================
-- CONSULTA 1: Resumen de datos por tabla
-- Verifica que todas las tablas tienen datos
-- =====================================================
SELECT 'Companies' as entity, COUNT(*) as count FROM "Company"
UNION ALL
SELECT 'Employees', COUNT(*) FROM "Employee"
UNION ALL
SELECT 'InterviewTypes', COUNT(*) FROM "InterviewType"
UNION ALL
SELECT 'InterviewFlows', COUNT(*) FROM "InterviewFlow"
UNION ALL
SELECT 'InterviewSteps', COUNT(*) FROM "InterviewStep"
UNION ALL
SELECT 'Positions', COUNT(*) FROM "Position"
UNION ALL
SELECT 'Candidates', COUNT(*) FROM "Candidate"
UNION ALL
SELECT 'Education', COUNT(*) FROM "Education"
UNION ALL
SELECT 'WorkExperience', COUNT(*) FROM "WorkExperience"
UNION ALL
SELECT 'Resumes', COUNT(*) FROM "Resume"
UNION ALL
SELECT 'Applications', COUNT(*) FROM "Application"
UNION ALL
SELECT 'Interviews', COUNT(*) FROM "Interview";

-- =====================================================
-- CONSULTA 2: Posiciones abiertas con detalles de empresa
-- JOIN entre Position y Company
-- =====================================================
SELECT
    p.id,
    p.title AS position_title,
    c.name AS company_name,
    p.location,
    p.status,
    p."salaryMin",
    p."salaryMax",
    p."employmentType"
FROM "Position" p
JOIN "Company" c ON p."companyId" = c.id
WHERE p.status = 'Open' AND p."isVisible" = true
ORDER BY p."createdAt" DESC;

-- =====================================================
-- CONSULTA 3: Candidatos con sus aplicaciones y estado
-- JOIN múltiple entre Candidate, Application, Position
-- =====================================================
SELECT
    c.id AS candidate_id,
    c."firstName" || ' ' || c."lastName" AS candidate_name,
    c.email,
    p.title AS position,
    co.name AS company,
    a.status AS application_status,
    a."applicationDate"
FROM "Candidate" c
JOIN "Application" a ON c.id = a."candidateId"
JOIN "Position" p ON a."positionId" = p.id
JOIN "Company" co ON p."companyId" = co.id
ORDER BY a."applicationDate" DESC;

-- =====================================================
-- CONSULTA 4: Pipeline de entrevistas por aplicación
-- Muestra el progreso de cada candidato en el proceso
-- =====================================================
SELECT
    c."firstName" || ' ' || c."lastName" AS candidate,
    p.title AS position,
    ist.name AS interview_step,
    ist."orderIndex" AS step_order,
    it.name AS interview_type,
    i."interviewDate",
    i.result,
    i.score,
    e.name AS interviewer
FROM "Interview" i
JOIN "Application" a ON i."applicationId" = a.id
JOIN "Candidate" c ON a."candidateId" = c.id
JOIN "Position" p ON a."positionId" = p.id
JOIN "InterviewStep" ist ON i."interviewStepId" = ist.id
JOIN "InterviewType" it ON ist."interviewTypeId" = it.id
LEFT JOIN "Employee" e ON i."employeeId" = e.id
ORDER BY c.id, ist."orderIndex";

-- =====================================================
-- CONSULTA 5: Flujo de entrevistas completo
-- Muestra la estructura de cada flujo de entrevistas
-- =====================================================
SELECT
    if.id AS flow_id,
    if.description AS flow_name,
    ist."orderIndex" AS step_number,
    ist.name AS step_name,
    it.name AS interview_type
FROM "InterviewFlow" if
JOIN "InterviewStep" ist ON if.id = ist."interviewFlowId"
JOIN "InterviewType" it ON ist."interviewTypeId" = it.id
ORDER BY if.id, ist."orderIndex";

-- =====================================================
-- CONSULTA 6: Estadísticas de aplicaciones por posición
-- Agregación con GROUP BY
-- =====================================================
SELECT
    p.title AS position,
    c.name AS company,
    COUNT(a.id) AS total_applications,
    COUNT(CASE WHEN a.status = 'In Progress' THEN 1 END) AS in_progress,
    COUNT(CASE WHEN a.status = 'Pending' THEN 1 END) AS pending,
    COUNT(CASE WHEN a.status = 'Rejected' THEN 1 END) AS rejected,
    COUNT(CASE WHEN a.status = 'Hired' THEN 1 END) AS hired
FROM "Position" p
JOIN "Company" c ON p."companyId" = c.id
LEFT JOIN "Application" a ON p.id = a."positionId"
GROUP BY p.id, p.title, c.name
ORDER BY total_applications DESC;

-- =====================================================
-- CONSULTA 7: Empleados activos por empresa
-- =====================================================
SELECT
    c.name AS company,
    e.name AS employee,
    e.email,
    e.role,
    COUNT(i.id) AS interviews_conducted
FROM "Company" c
JOIN "Employee" e ON c.id = e."companyId"
LEFT JOIN "Interview" i ON e.id = i."employeeId"
WHERE e."isActive" = true
GROUP BY c.name, e.id, e.name, e.email, e.role
ORDER BY c.name, interviews_conducted DESC;

-- =====================================================
-- CONSULTA 8: Candidatos con experiencia laboral y educación
-- Múltiples JOINs para ver perfil completo
-- =====================================================
SELECT
    c."firstName" || ' ' || c."lastName" AS candidate,
    c.email,
    edu.institution,
    edu.title AS degree,
    we.company AS work_company,
    we.position AS work_position
FROM "Candidate" c
LEFT JOIN "Education" edu ON c.id = edu."candidateId"
LEFT JOIN "WorkExperience" we ON c.id = we."candidateId"
ORDER BY c.id;

-- =====================================================
-- CONSULTA 9: Rendimiento de entrevistadores
-- Métricas de los empleados que realizan entrevistas
-- =====================================================
SELECT
    e.name AS interviewer,
    e.role,
    co.name AS company,
    COUNT(i.id) AS total_interviews,
    AVG(i.score)::numeric(3,1) AS avg_score_given,
    COUNT(CASE WHEN i.result = 'Passed' THEN 1 END) AS passed,
    COUNT(CASE WHEN i.result = 'Failed' THEN 1 END) AS failed
FROM "Employee" e
JOIN "Company" co ON e."companyId" = co.id
LEFT JOIN "Interview" i ON e.id = i."employeeId"
GROUP BY e.id, e.name, e.role, co.name
HAVING COUNT(i.id) > 0
ORDER BY total_interviews DESC;

-- =====================================================
-- CONSULTA 10: Búsqueda de posiciones por rango salarial
-- Filtrado con condiciones múltiples
-- =====================================================
SELECT
    p.title,
    c.name AS company,
    p.location,
    p."salaryMin",
    p."salaryMax",
    p."employmentType",
    p.status
FROM "Position" p
JOIN "Company" c ON p."companyId" = c.id
WHERE p."salaryMin" >= 40000
  AND p."salaryMax" <= 80000
  AND p.status = 'Open'
ORDER BY p."salaryMax" DESC;

-- =====================================================
-- FIN DE CONSULTAS DE VERIFICACIÓN
-- =====================================================

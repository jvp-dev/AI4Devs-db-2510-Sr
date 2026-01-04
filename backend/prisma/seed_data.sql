-- =====================================================
-- LTI - Talent Tracking System
-- Seed Data Script - Datos de Prueba
-- =====================================================

-- =====================================================
-- 1. COMPANIES (Empresas)
-- =====================================================
INSERT INTO "Company" ("name", "createdAt", "updatedAt") VALUES
('TechCorp Solutions', NOW(), NOW()),
('Digital Innovations Inc.', NOW(), NOW()),
('StartupHub', NOW(), NOW());

-- =====================================================
-- 2. EMPLOYEES (Empleados - Reclutadores/Entrevistadores)
-- =====================================================
INSERT INTO "Employee" ("companyId", "name", "email", "role", "isActive", "createdAt", "updatedAt") VALUES
(1, 'Maria Garcia', 'maria.garcia@techcorp.com', 'HR Manager', true, NOW(), NOW()),
(1, 'Carlos Lopez', 'carlos.lopez@techcorp.com', 'Tech Lead', true, NOW(), NOW()),
(1, 'Ana Martinez', 'ana.martinez@techcorp.com', 'Senior Developer', true, NOW(), NOW()),
(2, 'Pedro Sanchez', 'pedro.sanchez@digitalinnovations.com', 'Recruiter', true, NOW(), NOW()),
(2, 'Laura Fernandez', 'laura.fernandez@digitalinnovations.com', 'CTO', true, NOW(), NOW()),
(3, 'David Rodriguez', 'david.rodriguez@startuphub.com', 'Founder & CEO', true, NOW(), NOW());

-- =====================================================
-- 3. INTERVIEW TYPES (Tipos de Entrevista)
-- =====================================================
INSERT INTO "InterviewType" ("name", "description", "createdAt", "updatedAt") VALUES
('Phone Screening', 'Initial phone interview to assess basic qualifications and interest', NOW(), NOW()),
('Technical Interview', 'In-depth technical assessment of skills and problem-solving abilities', NOW(), NOW()),
('HR Interview', 'Cultural fit assessment and discussion of compensation and benefits', NOW(), NOW()),
('Coding Challenge', 'Live or take-home coding exercise to evaluate practical skills', NOW(), NOW()),
('Final Interview', 'Final round with senior leadership or stakeholders', NOW(), NOW());

-- =====================================================
-- 4. INTERVIEW FLOWS (Flujos de Entrevista)
-- =====================================================
INSERT INTO "InterviewFlow" ("description", "createdAt", "updatedAt") VALUES
('Standard Engineering Flow - 4 steps including phone screen, technical, coding, and final', NOW(), NOW()),
('Fast Track Flow - 3 steps for experienced candidates', NOW(), NOW()),
('Executive Flow - 2 steps for senior positions', NOW(), NOW());

-- =====================================================
-- 5. INTERVIEW STEPS (Pasos de Entrevista)
-- =====================================================
-- Flow 1: Standard Engineering Flow
INSERT INTO "InterviewStep" ("interviewFlowId", "interviewTypeId", "name", "orderIndex", "createdAt", "updatedAt") VALUES
(1, 1, 'Initial Phone Screening', 1, NOW(), NOW()),
(1, 2, 'Technical Deep Dive', 2, NOW(), NOW()),
(1, 4, 'Coding Challenge', 3, NOW(), NOW()),
(1, 5, 'Final Interview with Leadership', 4, NOW(), NOW());

-- Flow 2: Fast Track Flow
INSERT INTO "InterviewStep" ("interviewFlowId", "interviewTypeId", "name", "orderIndex", "createdAt", "updatedAt") VALUES
(2, 2, 'Technical Assessment', 1, NOW(), NOW()),
(2, 4, 'Take-home Coding Exercise', 2, NOW(), NOW()),
(2, 3, 'HR & Offer Discussion', 3, NOW(), NOW());

-- Flow 3: Executive Flow
INSERT INTO "InterviewStep" ("interviewFlowId", "interviewTypeId", "name", "orderIndex", "createdAt", "updatedAt") VALUES
(3, 3, 'HR & Culture Fit', 1, NOW(), NOW()),
(3, 5, 'Executive Panel Interview', 2, NOW(), NOW());

-- =====================================================
-- 6. POSITIONS (Posiciones/Vacantes)
-- =====================================================
INSERT INTO "Position" ("companyId", "interviewFlowId", "title", "description", "status", "isVisible", "location", "jobDescription", "requirements", "responsibilities", "salaryMin", "salaryMax", "employmentType", "benefits", "applicationDeadline", "contactInfo", "createdAt", "updatedAt") VALUES
(1, 1, 'Senior Backend Developer', 'Looking for an experienced backend developer to join our team', 'Open', true, 'Madrid, Spain',
 'We are seeking a talented Senior Backend Developer to design and implement scalable services.',
 'Min 5 years experience in Node.js or Python, PostgreSQL, AWS',
 'Design and develop RESTful APIs, mentor junior developers, participate in code reviews',
 55000.00, 75000.00, 'Full-time', 'Remote work, health insurance, 25 days vacation', '2026-03-01', 'jobs@techcorp.com', NOW(), NOW()),

(1, 2, 'Junior Frontend Developer', 'Entry-level frontend position for React enthusiasts', 'Open', true, 'Barcelona, Spain',
 'Join our frontend team and help build amazing user experiences.',
 'Knowledge of React, HTML, CSS, JavaScript',
 'Develop UI components, collaborate with designers, write unit tests',
 30000.00, 40000.00, 'Full-time', 'Training budget, flexible hours', '2026-02-15', 'jobs@techcorp.com', NOW(), NOW()),

(2, 1, 'DevOps Engineer', 'Infrastructure and CI/CD specialist needed', 'Open', true, 'Remote',
 'Help us scale our infrastructure and improve our deployment pipelines.',
 'Experience with Kubernetes, Docker, Terraform, AWS or GCP',
 'Manage cloud infrastructure, implement CI/CD pipelines, ensure system reliability',
 50000.00, 70000.00, 'Full-time', 'Full remote, stock options', '2026-02-28', 'careers@digitalinnovations.com', NOW(), NOW()),

(3, 3, 'VP of Engineering', 'Lead our technical team and strategy', 'Draft', false, 'Madrid, Spain',
 'Strategic leadership role to guide our engineering organization.',
 '10+ years experience, proven leadership track record',
 'Define technical strategy, build and manage engineering teams',
 90000.00, 120000.00, 'Full-time', 'Equity, executive benefits', NULL, 'david@startuphub.com', NOW(), NOW());

-- =====================================================
-- 7. CANDIDATES (Candidatos)
-- =====================================================
INSERT INTO "Candidate" ("firstName", "lastName", "email", "phone", "address", "createdAt", "updatedAt") VALUES
('Juan', 'Perez', 'juan.perez@email.com', '+34612345678', 'Calle Mayor 123, Madrid', NOW(), NOW()),
('Elena', 'Gonzalez', 'elena.gonzalez@email.com', '+34623456789', 'Av. Diagonal 456, Barcelona', NOW(), NOW()),
('Miguel', 'Torres', 'miguel.torres@email.com', '+34634567890', 'Plaza España 78, Valencia', NOW(), NOW()),
('Sofia', 'Ruiz', 'sofia.ruiz@email.com', '+34645678901', 'Calle Serrano 90, Madrid', NOW(), NOW()),
('Pablo', 'Hernandez', 'pablo.hernandez@email.com', '+34656789012', 'Gran Via 12, Bilbao', NOW(), NOW());

-- =====================================================
-- 8. EDUCATION (Educación de Candidatos)
-- =====================================================
INSERT INTO "Education" ("candidateId", "institution", "title", "startDate", "endDate") VALUES
(1, 'Universidad Politécnica de Madrid', 'Computer Science Degree', '2015-09-01', '2019-06-30'),
(1, 'IESE Business School', 'MBA', '2020-09-01', '2022-06-30'),
(2, 'Universidad de Barcelona', 'Software Engineering Degree', '2016-09-01', '2020-06-30'),
(3, 'Universidad de Valencia', 'Information Systems Degree', '2014-09-01', '2018-06-30'),
(4, 'Universidad Complutense de Madrid', 'Computer Science Degree', '2017-09-01', '2021-06-30'),
(5, 'Universidad de Deusto', 'Computer Engineering Degree', '2013-09-01', '2017-06-30');

-- =====================================================
-- 9. WORK EXPERIENCE (Experiencia Laboral)
-- =====================================================
INSERT INTO "WorkExperience" ("candidateId", "company", "position", "description", "startDate", "endDate") VALUES
(1, 'Google', 'Software Engineer', 'Backend development in Cloud team', '2019-07-01', '2023-12-31'),
(1, 'Amazon', 'Senior Developer', 'Led microservices migration', '2024-01-01', NULL),
(2, 'Startup XYZ', 'Frontend Developer', 'React development', '2020-07-01', '2023-06-30'),
(3, 'Accenture', 'Systems Analyst', 'Enterprise software consulting', '2018-07-01', '2022-12-31'),
(4, 'IBM', 'Junior Developer', 'Java development', '2021-07-01', '2024-06-30'),
(5, 'Microsoft', 'DevOps Engineer', 'Azure infrastructure', '2017-07-01', '2025-01-01');

-- =====================================================
-- 10. RESUMES (CVs)
-- =====================================================
INSERT INTO "Resume" ("candidateId", "filePath", "fileType", "uploadDate") VALUES
(1, 'uploads/cv_juan_perez_2024.pdf', 'application/pdf', NOW()),
(2, 'uploads/cv_elena_gonzalez_2024.pdf', 'application/pdf', NOW()),
(3, 'uploads/cv_miguel_torres_2024.pdf', 'application/pdf', NOW()),
(4, 'uploads/cv_sofia_ruiz_2024.pdf', 'application/pdf', NOW()),
(5, 'uploads/cv_pablo_hernandez_2024.pdf', 'application/pdf', NOW());

-- =====================================================
-- 11. APPLICATIONS (Aplicaciones a Posiciones)
-- =====================================================
INSERT INTO "Application" ("positionId", "candidateId", "applicationDate", "status", "notes", "createdAt", "updatedAt") VALUES
-- Juan aplica a Senior Backend Developer (TechCorp)
(1, 1, '2025-12-15 10:30:00', 'In Progress', 'Strong candidate with Google experience', NOW(), NOW()),
-- Elena aplica a Junior Frontend Developer (TechCorp)
(2, 2, '2025-12-18 14:00:00', 'In Progress', 'Good React portfolio', NOW(), NOW()),
-- Miguel aplica a DevOps Engineer (Digital Innovations)
(3, 3, '2025-12-20 09:00:00', 'Pending', 'Reviewing application', NOW(), NOW()),
-- Sofia aplica a Senior Backend Developer (TechCorp)
(1, 4, '2025-12-22 11:00:00', 'Rejected', 'Insufficient experience', NOW(), NOW()),
-- Pablo aplica a DevOps Engineer (Digital Innovations)
(3, 5, '2025-12-23 16:30:00', 'In Progress', 'Microsoft DevOps experience very relevant', NOW(), NOW());

-- =====================================================
-- 12. INTERVIEWS (Entrevistas)
-- =====================================================
-- Juan's interviews for Senior Backend Developer
INSERT INTO "Interview" ("applicationId", "interviewStepId", "employeeId", "interviewDate", "result", "score", "notes", "createdAt", "updatedAt") VALUES
(1, 1, 1, '2025-12-20 10:00:00', 'Passed', 8, 'Excellent communication skills, strong motivation', NOW(), NOW()),
(1, 2, 2, '2025-12-27 15:00:00', 'Passed', 9, 'Deep knowledge of system design and scalability', NOW(), NOW()),
(1, 3, 3, '2026-01-03 11:00:00', NULL, NULL, 'Scheduled for coding challenge', NOW(), NOW());

-- Elena's interviews for Junior Frontend Developer
INSERT INTO "Interview" ("applicationId", "interviewStepId", "employeeId", "interviewDate", "result", "score", "notes", "createdAt", "updatedAt") VALUES
(2, 5, 1, '2025-12-22 09:00:00', 'Passed', 7, 'Good technical foundation, eager to learn', NOW(), NOW()),
(2, 6, 3, '2025-12-30 14:00:00', NULL, NULL, 'Pending coding exercise review', NOW(), NOW());

-- Pablo's interview for DevOps Engineer
INSERT INTO "Interview" ("applicationId", "interviewStepId", "employeeId", "interviewDate", "result", "score", "notes", "createdAt", "updatedAt") VALUES
(5, 1, 4, '2025-12-28 10:00:00', 'Passed', 8, 'Strong Kubernetes and CI/CD experience', NOW(), NOW());

-- =====================================================
-- FIN DEL SCRIPT DE SEED DATA
-- =====================================================

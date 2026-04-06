-- =============================================
-- BASE DE DONNÉES: thc (Tanie's Hospital Center)
-- =============================================

-- Kreye baz done a si li pa egziste deja
CREATE DATABASE IF NOT EXISTS thc;
USE thc;

-- =============================================
-- 1. TABLO ITILIZATÈ YO (users)
-- =============================================
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    name VARCHAR(100) NOT NULL,
    role ENUM('admin', 'techlabo', 'inventaire') DEFAULT 'techlabo',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_email (email),
    INDEX idx_role (role)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================
-- 2. TABLO PASYAN YO (patients)
-- =============================================
CREATE TABLE IF NOT EXISTS patients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id VARCHAR(50) UNIQUE NOT NULL,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    birth DATE,
    sexe ENUM('Homme', 'Femme') DEFAULT 'Homme',
    menopause ENUM('non', 'menopause') DEFAULT 'non',
    telephone VARCHAR(50),
    has_assurance BOOLEAN DEFAULT FALSE,
    assurance_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_nom_prenom (nom, prenom),
    INDEX idx_patient_id (patient_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================
-- 3. TABLO BIBLIYOTÈK EXAMEN YO (exam_templates)
-- =============================================
CREATE TABLE IF NOT EXISTS exam_templates (
    id INT AUTO_INCREMENT PRIMARY KEY,
    exam_id VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_exam_id (exam_id),
    INDEX idx_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================
-- 4. TABLO PARAMÈT EXAMEN YO (exam_parameters)
-- =============================================
CREATE TABLE IF NOT EXISTS exam_parameters (
    id INT AUTO_INCREMENT PRIMARY KEY,
    exam_id VARCHAR(50) NOT NULL,
    param_name VARCHAR(200) NOT NULL,
    param_type ENUM('quantitative', 'qualitative', 'descriptive') DEFAULT 'quantitative',
    ref_male VARCHAR(100),
    ref_female VARCHAR(100),
    ref_menopause VARCHAR(100),
    unit VARCHAR(50),
    ref_quali VARCHAR(50),
    interpretation TEXT,
    placeholder VARCHAR(200),
    sort_order INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (exam_id) REFERENCES exam_templates(exam_id) ON DELETE CASCADE,
    INDEX idx_exam_id (exam_id),
    INDEX idx_param_type (param_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================
-- 5. TABLO REZILTA EXAMEN PASYAN YO (patient_exams)
-- =============================================
CREATE TABLE IF NOT EXISTS patient_exams (
    id INT AUTO_INCREMENT PRIMARY KEY,
    exam_record_id VARCHAR(50) UNIQUE NOT NULL,
    patient_id VARCHAR(50) NOT NULL,
    patient_nom VARCHAR(100) NOT NULL,
    patient_prenom VARCHAR(100) NOT NULL,
    patient_sexe ENUM('Homme', 'Femme'),
    patient_menopause ENUM('non', 'menopause'),
    exam_id VARCHAR(50) NOT NULL,
    exam_name VARCHAR(200) NOT NULL,
    exam_date DATE NOT NULL,
    exam_datetime DATETIME NOT NULL,
    remarks TEXT,
    global_status ENUM('Normal', 'Anormal', 'Observations') DEFAULT 'Normal',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_patient_id (patient_id),
    INDEX idx_exam_id (exam_id),
    INDEX idx_exam_record_id (exam_record_id),
    INDEX idx_exam_date (exam_date),
    INDEX idx_global_status (global_status),
    INDEX idx_patient_nom (patient_nom)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================
-- 6. TABLO DETAY REZILTA YO (exam_results)
-- =============================================
CREATE TABLE IF NOT EXISTS exam_results (
    id INT AUTO_INCREMENT PRIMARY KEY,
    exam_record_id VARCHAR(50) NOT NULL,
    param_name VARCHAR(200) NOT NULL,
    param_type ENUM('quantitative', 'qualitative', 'descriptive'),
    value TEXT,
    reference VARCHAR(200),
    unit VARCHAR(50),
    is_normal BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (exam_record_id) REFERENCES patient_exams(exam_record_id) ON DELETE CASCADE,
    INDEX idx_exam_record_id (exam_record_id),
    INDEX idx_is_normal (is_normal)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================
-- 7. TABLO ENVANTÈ (inventory)
-- =============================================
CREATE TABLE IF NOT EXISTS inventory (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_id VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    quantity INT DEFAULT 0,
    supplier VARCHAR(200),
    expiry DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_product_id (product_id),
    INDEX idx_name (name),
    INDEX idx_quantity (quantity),
    INDEX idx_expiry (expiry)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================
-- 8. TABLO MOUVMAN STOCK (movements)
-- =============================================
CREATE TABLE IF NOT EXISTS movements (
    id INT AUTO_INCREMENT PRIMARY KEY,
    movement_type ENUM('ENTREE', 'SORTIE') NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    quantity INT NOT NULL,
    supplier_or_direction VARCHAR(200),
    destinataire VARCHAR(200),
    movement_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_movement_type (movement_type),
    INDEX idx_movement_date (movement_date),
    INDEX idx_product_name (product_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================
-- 9. TABLO FOUNISÈ YO (suppliers)
-- =============================================
CREATE TABLE IF NOT EXISTS suppliers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    supplier_id VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    contact VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_supplier_id (supplier_id),
    INDEX idx_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================
-- 10. TABLO AKTIVITE SISTÈM (system_logs) - Opsyonèl
-- =============================================
CREATE TABLE IF NOT EXISTS system_logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id VARCHAR(50),
    action VARCHAR(100),
    details TEXT,
    ip_address VARCHAR(45),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_user_id (user_id),
    INDEX idx_action (action),
    INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- =============================================
-- DONNÉE DEFAULT (INITIALIZATION)
-- =============================================

-- Itilizatè default
INSERT INTO users (user_id, email, password, name, role) VALUES 
('u1', 'admin@thc.com', 'admin123', 'Dr. Jean Admin', 'admin'),
('u2', 'tech@thc.com', 'labo123', 'Marie Tech', 'techlabo'),
('u3', 'stock@thc.com', 'stock123', 'Pierre Stock', 'inventaire')
ON DUPLICATE KEY UPDATE email=email;

-- Founisè default
INSERT INTO suppliers (supplier_id, name, contact) VALUES 
('sup1', 'PharmaPlus Haiti', '+509 1234 5678'),
('sup2', 'MediSource Caraïbes', '+509 8765 4321'),
('sup3', 'Laboratoire National', '+509 5555 5555')
ON DUPLICATE KEY UPDATE name=name;

-- Pwodwi default pou envantè
INSERT INTO inventory (product_id, name, quantity, supplier, expiry) VALUES 
('prod1', 'Paracétamol 500mg', 150, 'PharmaPlus Haiti', '2025-12-31'),
('prod2', 'Amoxicilline 500mg', 80, 'MediSource Caraïbes', '2025-10-15'),
('prod3', 'Ibuprofène 400mg', 120, 'PharmaPlus Haiti', '2026-01-20'),
('prod4', 'Vitamine C 1000mg', 200, 'Laboratoire National', '2025-11-30')
ON DUPLICATE KEY UPDATE name=name;

-- Pasyan default
INSERT INTO patients (patient_id, nom, prenom, birth, sexe, menopause, telephone, has_assurance, assurance_name) VALUES 
('p1', 'Baptiste', 'Jean', '1980-05-15', 'Homme', 'non', '+509 1234 5678', TRUE, 'CNS'),
('p2', 'Claire', 'Marie', '1995-03-22', 'Femme', 'non', '+509 8765 4321', FALSE, NULL),
('p3', 'Pierre', 'Joseph', '1970-08-10', 'Homme', 'non', '+509 4444 4444', TRUE, 'Mutuelle')
ON DUPLICATE KEY UPDATE nom=nom;

-- Bibliyotèk examèn default
INSERT INTO exam_templates (exam_id, name) VALUES 
('hemo_01', 'Hémogramme complet'),
('covid_01', 'Test COVID-19 (Antigène)'),
('grossesse_01', 'Test de Grossesse (Beta-HCG)'),
('urine_01', 'Examen des urines'),
('selles_01', 'Examen des selles'),
('glycemie_01', 'Glycémie à jeun'),
('bilan_01', 'Bilan hépatique')
ON DUPLICATE KEY UPDATE name=name;

-- Paramèt Hémogramme
INSERT INTO exam_parameters (exam_id, param_name, param_type, ref_male, ref_female, ref_menopause, unit, sort_order) VALUES 
('hemo_01', 'Globules blancs', 'quantitative', '4.0-11.0', '4.0-11.0', '4.0-11.0', 'x10³/µL', 1),
('hemo_01', 'Hémoglobine', 'quantitative', '13.5-17.5', '12.0-15.5', '12.5-16.0', 'g/dL', 2),
('hemo_01', 'Hématocrite', 'quantitative', '41-53', '36-46', '37-48', '%', 3),
('hemo_01', 'Plaquettes', 'quantitative', '150-400', '150-400', '150-400', 'x10³/µL', 4)
ON DUPLICATE KEY UPDATE param_name=param_name;

-- Paramèt COVID
INSERT INTO exam_parameters (exam_id, param_name, param_type, ref_quali, interpretation, sort_order) VALUES 
('covid_01', 'SARS-CoV-2 Antigène', 'qualitative', 'Négatif', 'Positif = Infection confirmée', 1)
ON DUPLICATE KEY UPDATE param_name=param_name;

-- Paramèt Grossesse
INSERT INTO exam_parameters (exam_id, param_name, param_type, ref_quali, interpretation, sort_order) VALUES 
('grossesse_01', 'Beta-HCG urinaire', 'qualitative', 'Négatif', 'Positif = Enceinte', 1)
ON DUPLICATE KEY UPDATE param_name=param_name;

-- Paramèt Urines (Descriptif)
INSERT INTO exam_parameters (exam_id, param_name, param_type, placeholder, sort_order) VALUES 
('urine_01', 'Couleur', 'descriptive', 'Ex: Jaune clair, Jaune foncé, Ambré, Rouge', 1),
('urine_01', 'Aspect', 'descriptive', 'Ex: Clair, Trouble, Floconneux', 2),
('urine_01', 'Odeur', 'descriptive', 'Ex: Normale, Sucrée, Fétide', 3),
('urine_01', 'Densité', 'descriptive', 'Ex: 1010, 1020, 1030', 4)
ON DUPLICATE KEY UPDATE param_name=param_name;

-- Paramèt Selles (Descriptif)
INSERT INTO exam_parameters (exam_id, param_name, param_type, placeholder, sort_order) VALUES 
('selles_01', 'Couleur', 'descriptive', 'Ex: Brun, Noir, Rouge, Jaune', 1),
('selles_01', 'Consistance', 'descriptive', 'Ex: Molle, Dure, Liquide, Pâteuse', 2),
('selles_01', 'Présence de sang', 'descriptive', 'Ex: Absent, Présent (visible), Occulte', 3)
ON DUPLICATE KEY UPDATE param_name=param_name;

-- Paramèt Glycémie
INSERT INTO exam_parameters (exam_id, param_name, param_type, ref_male, ref_female, ref_menopause, unit, sort_order) VALUES 
('glycemie_01', 'Glycémie à jeun', 'quantitative', '70-110', '70-110', '70-110', 'mg/dL', 1)
ON DUPLICATE KEY UPDATE param_name=param_name;

-- Paramèt Bilan hépatique
INSERT INTO exam_parameters (exam_id, param_name, param_type, ref_male, ref_female, ref_menopause, unit, sort_order) VALUES 
('bilan_01', 'ASAT (TGO)', 'quantitative', '10-40', '10-35', '10-35', 'U/L', 1),
('bilan_01', 'ALAT (TGP)', 'quantitative', '10-40', '10-35', '10-35', 'U/L', 2),
('bilan_01', 'GGT', 'quantitative', '10-60', '8-40', '8-40', 'U/L', 3),
('bilan_01', 'Bilirubine totale', 'quantitative', '0.3-1.2', '0.3-1.2', '0.3-1.2', 'mg/dL', 4)
ON DUPLICATE KEY UPDATE param_name=param_name;

-- =============================================
-- VUE POUR REZILTA RECENT (Opsyonèl)
-- =============================================
CREATE OR REPLACE VIEW recent_exams AS
SELECT 
    pe.exam_record_id,
    pe.patient_nom,
    pe.patient_prenom,
    pe.exam_name,
    pe.exam_date,
    pe.global_status,
    pe.created_at
FROM patient_exams pe
ORDER BY pe.created_at DESC
LIMIT 50;

-- =============================================
-- VUE POU STOCK ALÈT
-- =============================================
CREATE OR REPLACE VIEW stock_alerts AS
SELECT 
    product_id,
    name,
    quantity,
    supplier,
    expiry
FROM inventory
WHERE quantity < 20 OR expiry < CURDATE()
ORDER BY quantity ASC;

-- =============================================
-- FIN FICHIER SQL
-- =============================================
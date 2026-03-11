-- 1. Crearea bazei de date cu noul nume
CREATE DATABASE IF NOT EXISTS conferinta_db_nou;
USE conferinta_db_nou;

-- 2. Tabela 1: Speakers (Echivalentul OnlineCourses din aplicația precedentă)
CREATE TABLE Speakers (
    id_speaker INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    email VARCHAR(100),
    bio_summary TEXT
);

-- 3. Tabela 2: ConferenceSessions (Echivalentul Certificates)
CREATE TABLE ConferenceSessions (
    id_session INT PRIMARY KEY AUTO_INCREMENT,
    session_title VARCHAR(150) NOT NULL,
    room VARCHAR(50),
    duration_minutes INT,
    session_type VARCHAR(50) -- ex: Workshop, Keynote, Panel
);

-- 4. Tabela de legătură: SpeakerSessions (Asociere M:N)
CREATE TABLE SpeakerSessions (
    id_link INT PRIMARY KEY AUTO_INCREMENT,
    id_speaker INT,
    id_session INT,
    presentation_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_speaker) REFERENCES Speakers(id_speaker) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_session) REFERENCES ConferenceSessions(id_session) ON DELETE CASCADE ON UPDATE CASCADE
);

-- ---------------------------------------------------------
-- 5. Inserare Date de Test (Seed Data)
-- ---------------------------------------------------------

-- Inserare în Speakers
INSERT INTO Speakers (first_name, last_name, specialization, email, bio_summary) VALUES 
('Alexandru', 'POPA', 'Cybersecurity', 'alex.popa@email.com', 'Expert în securitate cibernetică.'),
('Ionut', 'Ionescu', 'Cloud Computing', 'ionut.i@email.com', 'Arhitect de sisteme distribuite.'),
('Maria', 'Georgescu', 'Artificial Intelligence', 'maria.g@email.com', 'Cercetător în Deep Learning.');

-- Inserare în ConferenceSessions
INSERT INTO ConferenceSessions (session_title, room, duration_minutes, session_type) VALUES 
('Securitatea în IoT', 'Sala Polivalentă', 45, 'Keynote'),
('Introducere în AWS', 'Sala 201', 120, 'Workshop'),
('Viitorul AI în Medicină', 'Sala Tronului', 60, 'Panel');

-- Inserare în SpeakerSessions (Asocieri M:N)
INSERT INTO SpeakerSessions (id_speaker, id_session) VALUES 
(1, 1), -- Alexandru la Securitate IoT
(2, 2), -- Ionut la Workshop AWS
(3, 3), -- Maria la Panel AI
(1, 3); -- Alexandru participă și el la Panelul AI
-- CAREMATE DATABASE IMPLEMENTATION

-- DROP
DROP DATABASE IF EXISTS CareMate;
CREATE DATABASE CareMate;
USE CareMate;

-- Caregiver
CREATE TABLE Caregiver (
    caregiver_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    contact_number VARCHAR(15),
    email VARCHAR(100),
    password VARCHAR(255),
    address VARCHAR(255),
    UNIQUE KEY unique_full_name (first_name, last_name)
);

INSERT INTO Caregiver (first_name, last_name, contact_number, email, password, address) 
VALUES 
('Agdar', 'Hakami', '0555123400', 'Agdar.hakami@gmail.com', 'Agdar1224', '123 Al Olaya St, Riyadh, Saudi Arabia'),
('Jana', 'Khalid', '0505123400', 'Jana.khalid@gmail.com', 'Jana9998', '789 King Fahd Rd, Jeddah, Saudi Arabia'),
('Nora', 'Alowaidh', '0566123456', 'Noura.alowaidh@gmail.com', 'Nora44500', '456 Prince Sultan St, Dammam, Saudi Arabia'),
('Reem', 'Alotaibi', '0577123987', 'Reem.Alotaibi@gmail.com', 'ReemAli00223', '321 Tahlia St, Mecca, Saudi Arabia'),
('Sara', 'Alqahtani', '0567001122', 'sara.qahtani@gmail.com', 'SaraPass123', 'Riyadh, Saudi Arabia'),
('Mona', 'Alshehri', '0579001122', 'mona.shehri@gmail.com', 'MonaPass123', 'Abha, Saudi Arabia'),
('Laila', 'Alharbi', '0588991122', 'laila.harbi@gmail.com', 'LailaPass123', 'Hail, Saudi Arabia'),
('Areej', 'Alsultan', '0501234567', 'areej.sultan@gmail.com', 'AreejPass123', 'Buraidah, Saudi Arabia'),
('Huda', 'Alzahrani', '0549876543', 'huda.zahrani@gmail.com', 'HudaPass123', 'Najran, Saudi Arabia'),
('Nada', 'Almutairi', '0537766544', 'nada.mutairi@gmail.com', 'NadaPass123', 'Yanbu, Saudi Arabia');

SELECT * FROM Caregiver;

-- Doctor
CREATE TABLE Doctor (
    Doctor_ID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    PhoneNumber VARCHAR(20),
    Specialization VARCHAR(100),
    HireDate DATE
);

INSERT INTO Doctor (Doctor_ID, Name, Email, PhoneNumber, Specialization, HireDate)
VALUES 
(101, 'Dr. Abrar', 'abrar@hospital.com', '0553368997', 'Cardiology', '2015-03-01'),
(102, 'Dr. Asala', 'asala@clinic.com', '0541533428', 'Neurology', '2018-09-15'),
(103, 'Dr. Agdar', 'agdar@healthcare.com', '0539988776', 'Pediatrics', '2020-06-10'),
(104, 'Dr. Ali', 'ali@medcenter.com', '0507765432', 'Orthopedics', '2017-11-22'),
(105, 'Dr. Majed', 'majed@clinic.com', '0588997744', 'Dermatology', '2016-07-12'),
(106, 'Dr. Layla', 'layla@hospital.com', '0577123456', 'Endocrinology', '2014-05-10'),
(107, 'Dr. Hani', 'hani@healthcenter.com', '0591122334', 'Oncology', '2013-08-22'),
(108, 'Dr. Salma', 'salma@medclinic.com', '0505678910', 'Psychiatry', '2019-12-01'),
(109, 'Dr. Waleed', 'waleed@cardio.com', '0513344556', 'Cardiology', '2012-03-17'),
(110, 'Dr. Amal', 'amal@neurocenter.com', '0526677889', 'Neurology', '2021-01-05');

SELECT * FROM Doctor;

-- Clinic
CREATE TABLE Clinic (
    clinic_id INT AUTO_INCREMENT PRIMARY KEY,
    clinic_name VARCHAR(100) NOT NULL UNIQUE,
    clinic_address VARCHAR(255),
    phone_number VARCHAR(15)
);

INSERT INTO Clinic (clinic_name, clinic_address, phone_number)
VALUES 
('City Health Clinic', 'King Fahd Rd, Riyadh', '05553333'),
('Pediatrics Clinic', 'Al-Muruj, Jeddah', '05554444'),
('Al Amal Medical Center', 'Olaya St, Riyadh', '05555555'),
('Nour Specialty Clinic', 'Al Rawdah, Dammam', '05556666'),
('Vision Care Clinic', 'Al Khobar, Saudi Arabia', '05557777'),
('Healing Touch Clinic', 'Abha, Saudi Arabia', '05558888'),
('Smile Dental Clinic', 'Jubail, Saudi Arabia', '05559999'),
('Hope Hospital', 'Tabuk, Saudi Arabia', '05551111'),
('Sunrise Medical Center', 'Buraidah, Saudi Arabia', '05552222'),
('Elite Health Clinic', 'Hail, Saudi Arabia', '05553344');

SELECT * FROM Clinic;

-- Patient
CREATE TABLE Patient (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Birth_date DATE,
    Gender ENUM('Male', 'Female', 'Other'),
    Blood_Type VARCHAR(5),
    Address VARCHAR(255),
    caregiver_id INT,
    FOREIGN KEY (caregiver_id) REFERENCES Caregiver(caregiver_id) ON DELETE SET NULL
);

INSERT INTO Patient (Patient_ID, Full_Name, Birth_date, Gender, Blood_Type, Address, caregiver_id)
VALUES 
(1, 'Aryam Hakami', '2004-04-02', 'Female', 'A+', 'Tabuk, Saudi Arabia', 1),
(2, 'Remas Khalid', '2004-04-01', 'Female', 'A+', 'Jubail, Saudi Arabia', 2),
(3, 'Nora Alowaidh', '2004-04-02', 'Female', 'B+', 'Dammam, Saudi Arabia', 3),
(4, 'Ibtesam Alotaibi', '2004-04-01', 'Female', 'O+', 'Riyadh, Saudi Arabia', 4),
(5, 'Lama Alqahtani', '2005-06-10', 'Female', 'AB+', 'Hofuf, Saudi Arabia', 5),
(6, 'Mohammed Alharbi', '2002-02-20', 'Male', 'O-', 'Yanbu, Saudi Arabia', 6),
(7, 'Yara Alshehri', '2003-09-12', 'Female', 'A-', 'Abha, Saudi Arabia', 7),
(8, 'Tariq Alsultan', '2001-11-30', 'Male', 'B+', 'Buraidah, Saudi Arabia', 8),
(9, 'Hadeel Alzahrani', '2000-08-15', 'Female', 'O+', 'Najran, Saudi Arabia', 9),
(10, 'Faisal Almutairi', '2005-03-25', 'Male', 'A+', 'Yanbu, Saudi Arabia', 10);

SELECT * FROM Patient;

-- Patient_Doctor
CREATE TABLE Patient_Doctor (
    patient_id INT,
    doctor_id INT,
    start_date DATE,
    end_date DATE,
    notes TEXT,
    PRIMARY KEY (patient_id, doctor_id),
    FOREIGN KEY (patient_id) REFERENCES Patient(Patient_ID),
    FOREIGN KEY (doctor_id) REFERENCES Doctor(Doctor_ID)
);

INSERT INTO Patient_Doctor (patient_id, doctor_id, start_date, end_date, notes)
VALUES 
(1, 101, '2024-01-01', NULL, 'Routine check-ups'),
(2, 102, '2024-04-01', NULL, 'Migraine treatment'),
(3, 103, '2024-05-10', NULL, 'Child vaccination'),
(4, 104, '2024-06-15', NULL, 'Fracture follow-up'),
(5, 105, '2024-02-20', NULL, 'Skin rash consultation'),
(6, 106, '2024-03-22', NULL, 'Diabetes follow-up'),
(7, 107, '2024-04-10', NULL, 'Cancer screening'),
(8, 108, '2024-01-25', NULL, 'Mental health support'),
(9, 109, '2024-05-05', NULL, 'Heart condition evaluation'),
(10, 110, '2024-06-01', NULL, 'Neurological assessment');

SELECT * FROM Patient_Doctor;

-- Medication
CREATE TABLE Medication (
    medication_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    medication_name VARCHAR(100) NOT NULL,
    dosage VARCHAR(50) NOT NULL,
    medication_time TIME NOT NULL,
    start_date DATE NOT NULL, 
    end_date DATE NOT NULL,  
    type ENUM('Tablet', 'Capsule', 'Syrup', 'Injection') NOT NULL,  
    instructions TEXT,  
    last_taken DATETIME,  
    next_dose DATETIME,  
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id) ON DELETE CASCADE,
    UNIQUE (patient_id, medication_name, start_date)
);

INSERT INTO Medication (patient_id, medication_name, dosage, medication_time, start_date, end_date, type, instructions, last_taken, next_dose) 
VALUES 
(1, 'Ibuprofen', '400mg', '08:00:00', '2024-04-01', '2024-04-07', 'Tablet', 'Take after meals', NULL, NULL),
(2, 'Aspirin', '100mg', '09:00:00', '2024-04-02', '2024-04-09', 'Tablet', 'Avoid if stomach pain', NULL, NULL),
(3, 'Amoxicillin', '250mg', '10:00:00', '2024-04-03', '2024-04-10', 'Capsule', 'Full course required', NULL, NULL),
(4, 'Cough Syrup', '10ml', '11:00:00', '2024-04-04', '2024-04-11', 'Syrup', 'Shake before use', NULL, NULL),
(5, 'Vitamin D', '5000IU', '12:00:00', '2024-04-05', '2024-04-12', 'Tablet', 'Take with food', NULL, NULL),
(6, 'Cetirizine', '10mg', '13:00:00', '2024-04-06', '2024-04-13', 'Tablet', 'Take before sleep', NULL, NULL),
(7, 'Insulin', '10 units', '07:00:00', '2024-04-07', '2024-04-14', 'Injection', 'Subcutaneous injection', NULL, NULL),
(8, 'Metformin', '500mg', '14:00:00', '2024-04-08', '2024-04-15', 'Tablet', 'Take after meal', NULL, NULL),
(9, 'Atorvastatin', '20mg', '15:00:00', '2024-04-09', '2024-04-16', 'Tablet', 'Take in evening', NULL, NULL),
(10, 'Omeprazole', '20mg', '16:00:00', '2024-04-10', '2024-04-17', 'Capsule', 'Take before breakfast', NULL, NULL);

SELECT * FROM Medication;

-- Appointment
CREATE TABLE Appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT,
    caregiver_id INT,
    clinic_id INT,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    reason TEXT,
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id) ON DELETE CASCADE,
    FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id) ON DELETE SET NULL,
    FOREIGN KEY (caregiver_id) REFERENCES Caregiver(caregiver_id) ON DELETE SET NULL,
    FOREIGN KEY (clinic_id) REFERENCES Clinic(clinic_id) ON DELETE SET NULL,
    UNIQUE (patient_id, appointment_date, appointment_time) 
);

INSERT INTO Appointment (patient_id, doctor_id, caregiver_id, clinic_id, appointment_date, appointment_time, reason)
VALUES 
(1, 101, 1, 1, '2024-04-15', '09:30:00', 'Routine Checkup'),
(2, 102, 2, 2, '2024-04-20', '11:00:00', 'Follow-up Visit'),
(3, 103, 3, 3, '2024-04-25', '10:00:00', 'Child Vaccination'),
(4, 104, 4, 4, '2024-04-30', '14:00:00', 'Fracture Follow-up'),
(5, 105, 5, 5, '2024-05-05', '09:00:00', 'Skin Consultation'),
(6, 106, 6, 6, '2024-05-10', '08:30:00', 'Diabetes Management'),
(7, 107, 7, 7, '2024-05-15', '13:00:00', 'Cancer Screening'),
(8, 108, 8, 8, '2024-05-20', '15:30:00', 'Psychiatric Evaluation'),
(9, 109, 9, 9, '2024-05-25', '12:00:00', 'Heart Checkup'),
(10, 110, 10, 10, '2024-05-30', '16:00:00', 'Neurological Testing');

SELECT * FROM Appointment;

-- Insert example
INSERT INTO Patient (Patient_ID, Full_Name, Birth_date, Gender, Blood_Type, Address, caregiver_id)
VALUES (5, 'Lama', '2005-06-10', 'Female', 'AB+', 'Hofuf, Saudi Arabia', 2);

SELECT * FROM Patient;

-- Update example
UPDATE Doctor SET Email = 'newemail@clinic.com' WHERE Doctor_ID = 102;
SELECT * FROM Doctor;

-- Delete example
DELETE FROM Appointment WHERE appointment_id = 2;
SELECT * FROM Appointment;

-- View example
CREATE VIEW PatientProfile AS
SELECT p.Patient_ID, p.Full_Name, c.first_name AS CaregiverFirstName, d.Name AS DoctorName
FROM Patient p
LEFT JOIN Caregiver c ON p.caregiver_id = c.caregiver_id
LEFT JOIN Patient_Doctor pd ON p.Patient_ID = pd.patient_id
LEFT JOIN Doctor d ON pd.doctor_id = d.Doctor_ID;

SELECT * FROM PatientProfile; 

-- Stored Procedure: Add Appointment Safely
DELIMITER $$
CREATE PROCEDURE AddAppointment (
    IN p_patient_id INT,
    IN p_doctor_id INT,
    IN p_caregiver_id INT,
    IN p_clinic_id INT,
    IN p_date DATE,
    IN p_time TIME,
    IN p_reason TEXT
)
BEGIN
    IF EXISTS (
        SELECT 1 FROM Appointment 
        WHERE patient_id = p_patient_id 
        AND appointment_date = p_date 
        AND appointment_time = p_time
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Appointment already exists for this patient at this time';
    ELSE
        INSERT INTO Appointment (
            patient_id, doctor_id, caregiver_id, clinic_id, appointment_date, appointment_time, reason
        ) VALUES (
            p_patient_id, p_doctor_id, p_caregiver_id, p_clinic_id, p_date, p_time, p_reason
        );
    END IF;
END $$
DELIMITER ;

-- DROP PROCEDURE IF EXISTS AddAppointment;

-- Trigger: Log Medication Insertions
CREATE TABLE Medication_Log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    medication_id INT,
    action_time DATETIME,
    action_type VARCHAR(20)
);

DELIMITER $$
CREATE TRIGGER After_Medication_Insert
AFTER INSERT ON Medication
FOR EACH ROW
BEGIN
    INSERT INTO Medication_Log (medication_id, action_time, action_type)
    VALUES (NEW.medication_id, NOW(), 'INSERT');
END $$
DELIMITER ;

-- Users and Privileges
CREATE USER 'admin_user'@'localhost' IDENTIFIED BY 'AdminPass123';
CREATE USER 'normal_user'@'localhost' IDENTIFIED BY 'UserPass123';

GRANT ALL PRIVILEGES ON CareMate.* TO 'admin_user'@'localhost';
GRANT SELECT, INSERT ON CareMate.Patient TO 'normal_user'@'localhost';

-- DROP USERS
-- DROP USER IF EXISTS 'admin_user'@'localhost';
-- DROP USER IF EXISTS 'normal_user'@'localhost';

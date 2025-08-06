-- Step 1: Create the database
CREATE DATABASE ClinicDB;
USE ClinicDB;

-- Step 2: Create Departments table
CREATE TABLE Departments (
    departmentID INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE
);

-- Step 3: Create Patients table
CREATE TABLE Patients (
    patientID INT PRIMARY KEY AUTO_INCREMENT,
    firstName VARCHAR(50) NOT NULL,
    lastName VARCHAR(50) NOT NULL,
    dob DATE NOT NULL,
    gender ENUM('Male', 'Female', 'Other'),
    phone VARCHAR(15) UNIQUE,
    email VARCHAR(100),
    address TEXT
);

-- Step 4: Create Doctors table
CREATE TABLE Doctors (
    doctorID INT PRIMARY KEY AUTO_INCREMENT,
    firstName VARCHAR(50) NOT NULL,
    lastName VARCHAR(50) NOT NULL,
    specialty VARCHAR(100),
    departmentID INT,
    phone VARCHAR(15) UNIQUE,
    email VARCHAR(100),
    FOREIGN KEY (departmentID) REFERENCES Departments(departmentID)
);

-- Step 5: Create Appointments table
CREATE TABLE Appointments (
    appointmentID INT PRIMARY KEY AUTO_INCREMENT,
    patientID INT,
    doctorID INT,
    appointmentDate DATETIME NOT NULL,
    status ENUM('Scheduled', 'Completed', 'Cancelled') DEFAULT 'Scheduled',
    FOREIGN KEY (patientID) REFERENCES Patients(patientID),
    FOREIGN KEY (doctorID) REFERENCES Doctors(doctorID)
);

-- Step 6: Create Treatments table
CREATE TABLE Treatments (
    treatmentID INT PRIMARY KEY AUTO_INCREMENT,
    appointmentID INT,
    description TEXT NOT NULL,
    FOREIGN KEY (appointmentID) REFERENCES Appointments(appointmentID)
);

-- Step 7: Create Medications table
CREATE TABLE Medications (
    medicationID INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    dosage VARCHAR(50)
);

-- Step 8: Create TreatmentMedications (M-M relation between treatments and medications)
CREATE TABLE TreatmentMedications (
    treatmentID INT,
    medicationID INT,
    quantity INT,
    PRIMARY KEY (treatmentID, medicationID),
    FOREIGN KEY (treatmentID) REFERENCES Treatments(treatmentID),
    FOREIGN KEY (medicationID) REFERENCES Medications(medicationID)
);

-- Step 9: Create Users table (login credentials)
CREATE TABLE Users (
    userID INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('Admin', 'Doctor', 'Receptionist') NOT NULL
);




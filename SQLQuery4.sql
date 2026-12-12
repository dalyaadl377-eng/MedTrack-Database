Use MedTrack;
GO



--CREATE USERS TABLE
  

CREATE TABLE Users
(
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(255) NOT NULL UNIQUE,
    PasswordHash NVARCHAR(255) NOT NULL,
    PhoneNumber NVARCHAR(20),
    CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    Role NVARCHAR(20) NOT NULL,

    CONSTRAINT CK_Users_Role
    CHECK (Role IN ('Patient', 'Doctor'))
);
GO

--CREATE PATIENTS TABLE

CREATE TABLE Patients
(
    UserID INT PRIMARY KEY,
    DateOfBirth DATE,
    Gender NVARCHAR(20),
    Address NVARCHAR(300),

    CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    LastUpdatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME(),

    CONSTRAINT FK_Patients_Users
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);
GO


--CREATE DOCTORS TABLE

CREATE TABLE Doctors
(
    UserID INT PRIMARY KEY,
    Specialization NVARCHAR(100) NOT NULL,
    LicenseNumber NVARCHAR(50) NOT NULL UNIQUE,

    CONSTRAINT FK_Doctors_Users
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);
GO


-- CHECK CONSTRAINTS
/* Users Table */

ALTER TABLE Users
ADD CONSTRAINT CK_Users_FullName
CHECK (LEN(LTRIM(RTRIM(FullName))) > 0);

ALTER TABLE Users
ADD CONSTRAINT CK_Users_Email
CHECK (LEN(LTRIM(RTRIM(Email))) > 0);

ALTER TABLE Users
ADD CONSTRAINT CK_Users_PasswordHash
CHECK (LEN(LTRIM(RTRIM(PasswordHash))) > 0);

ALTER TABLE Users
ADD CONSTRAINT CK_Users_PhoneNumber
CHECK (
    PhoneNumber IS NULL
    OR LEN(LTRIM(RTRIM(PhoneNumber))) > 0
);


/* Patients Table */

ALTER TABLE Patients
ADD CONSTRAINT CK_Patients_Gender
CHECK (
    Gender IS NULL
    OR Gender IN ('Male', 'Female')
);


/* Doctors Table */

ALTER TABLE Doctors
ADD CONSTRAINT CK_Doctors_Specialization
CHECK (LEN(LTRIM(RTRIM(Specialization))) > 0);

ALTER TABLE Doctors
ADD CONSTRAINT CK_Doctors_LicenseNumber
CHECK (LEN(LTRIM(RTRIM(LicenseNumber))) > 0);
GO


--INSERT PATIENTS DATA

DECLARE @Patients TABLE
(
    FullName NVARCHAR(100),
    Email NVARCHAR(255),
    PhoneNumber NVARCHAR(20),
    DateOfBirth DATE,
    Gender NVARCHAR(20),
    Address NVARCHAR(300)
);

INSERT INTO @Patients VALUES

('Ahmed Ali', 'ahmed.patient@medtrack.local',
 '01000000001', '2005-03-10', 'Male', 'Luxor, Egypt'),

('Mariam Hassan', 'mariam.patient@medtrack.local',
 '01000000003', '2003-06-15', 'Female', 'Luxor, Egypt'),

('Omar Mahmoud', 'omar.patient@medtrack.local',
 '01000000004', '2001-09-20', 'Male', 'Qena, Egypt'),

('Nour Ahmed', 'nour.patient@medtrack.local',
 '01000000005', '2004-12-01', 'Female', 'Aswan, Egypt'),

('Ali Hassan', 'ali.patient@medtrack.local',
 '01000000009', '2000-02-15', 'Male', 'Luxor'),

('Mona Ahmed', 'mona.patient@medtrack.local',
 '01000000010', '2002-04-20', 'Female', 'Qena'),

('Khaled Samir', 'khaled.patient@medtrack.local',
 '01000000011', '1999-07-12', 'Male', 'Aswan'),

('Salma Adel', 'salma.patient@medtrack.local',
 '01000000012', '2003-01-25', 'Female', 'Luxor'),

('Hassan Mahmoud', 'hassan.patient@medtrack.local',
 '01000000013', '1998-11-08', 'Male', 'Cairo'),

('Nour Samir', 'nour2.patient@medtrack.local',
 '01000000014', '2004-05-17', 'Female', 'Qena'),

('Yara Mohamed', 'yara.patient@medtrack.local',
 '01000000015', '2001-09-03', 'Female', 'Aswan'),

('Mostafa Ali', 'mostafa.patient@medtrack.local',
 '01000000016', '1997-12-22', 'Male', 'Luxor'),

('Huda Ibrahim', 'huda.patient@medtrack.local',
 '01000000017', '2000-06-11', 'Female', 'Cairo'),

('Amr Fathy', 'amr.patient@medtrack.local',
 '01000000018', '2002-08-19', 'Male', 'Qena'),

('Rana Tarek', 'rana.patient@medtrack.local',
 '01000000019', '2003-03-14', 'Female', 'Aswan'),

('Omar Samy', 'omar2.patient@medtrack.local',
 '01000000020', '1999-10-05', 'Male', 'Luxor'),

('Farah Hany', 'farah.patient@medtrack.local',
 '01000000021', '2001-01-30', 'Female', 'Cairo'),

('Mahmoud Reda', 'mahmoud.patient@medtrack.local',
 '01000000022', '1998-04-16', 'Male', 'Qena'),

('Jana Mostafa', 'jana.patient@medtrack.local',
 '01000000023', '2004-07-09', 'Female', 'Aswan'),

('Tamer Ashraf', 'tamer.patient@medtrack.local',
 '01000000024', '2000-12-01', 'Male', 'Luxor');


-- Add patients to Users table

INSERT INTO Users
(
    FullName,
    Email,
    PasswordHash,
    PhoneNumber,
    Role
)
SELECT
    FullName,
    Email,
    'DEMO_HASH_ONLY',
    PhoneNumber,
    'Patient'
FROM @Patients;


-- Add patient details to Patients table

INSERT INTO Patients
(
    UserID,
    DateOfBirth,
    Gender,
    Address
)
SELECT
    U.UserID,
    P.DateOfBirth,
    P.Gender,
    P.Address
FROM Users U
INNER JOIN @Patients P
    ON U.Email = P.Email;
GO


--INSERT DOCTORS DATA
DECLARE @Doctors TABLE
(
    FullName NVARCHAR(100),
    Email NVARCHAR(255),
    PhoneNumber NVARCHAR(20),
    Specialization NVARCHAR(100),
    LicenseNumber NVARCHAR(50)
);

INSERT INTO @Doctors VALUES

('Sara Mohamed', 'sara.doctor@medtrack.local',
 '01000000002', 'Cardiology', 'DEMO-LIC-0001'),

('Mohamed Hassan', 'mohamed.doctor@medtrack.local',
 '01000000006', 'Neurology', 'DEMO-LIC-0002'),

('Youssef Adel', 'youssef.doctor@medtrack.local',
 '01000000007', 'Dermatology', 'DEMO-LIC-0003'),

('Menna Khaled', 'menna.doctor@medtrack.local',
 '01000000008', 'Pediatrics', 'DEMO-LIC-0004'),

('Ahmed Mostafa', 'ahmed2.doctor@medtrack.local',
 '01000000025', 'Cardiology', 'DEMO-LIC-0005'),

('Mariam Ali', 'mariam2.doctor@medtrack.local',
 '01000000026', 'Neurology', 'DEMO-LIC-0006'),

('Hany Samir', 'hany.doctor@medtrack.local',
 '01000000027', 'Dermatology', 'DEMO-LIC-0007'),

('Reem Hassan', 'reem.doctor@medtrack.local',
 '01000000028', 'Pediatrics', 'DEMO-LIC-0008'),

('Tarek Adel', 'tarek.doctor@medtrack.local',
 '01000000029', 'Orthopedics', 'DEMO-LIC-0009'),

('Dina Mahmoud', 'dina.doctor@medtrack.local',
 '01000000030', 'Ophthalmology', 'DEMO-LIC-0010'),

('Karim Fathy', 'karim.doctor@medtrack.local',
 '01000000031', 'Internal Medicine', 'DEMO-LIC-0011'),

('Aya Ibrahim', 'aya.doctor@medtrack.local',
 '01000000032', 'Dentistry', 'DEMO-LIC-0012'),

('Mostafa Reda', 'mostafa.doctor@medtrack.local',
 '01000000033', 'Psychiatry', 'DEMO-LIC-0013'),

('Nadia Samy', 'nadia.doctor@medtrack.local',
 '01000000034', 'Cardiology', 'DEMO-LIC-0014'),

('Ehab Ashraf', 'ehab.doctor@medtrack.local',
 '01000000035', 'Neurology', 'DEMO-LIC-0015'),

('Laila Tamer', 'laila.doctor@medtrack.local',
 '01000000036', 'Pediatrics', 'DEMO-LIC-0016'),

('Sherif Hany', 'sherif.doctor@medtrack.local',
 '01000000037', 'Surgery', 'DEMO-LIC-0017'),

('Mai Khaled', 'mai.doctor@medtrack.local',
 '01000000038', 'Dermatology', 'DEMO-LIC-0018'),

('Wael Nabil', 'wael.doctor@medtrack.local',
 '01000000039', 'Radiology', 'DEMO-LIC-0019'),

('Esraa Gamal', 'esraa.doctor@medtrack.local',
 '01000000040', 'Family Medicine', 'DEMO-LIC-0020');


-- Add doctors to Users table

INSERT INTO Users
(
    FullName,
    Email,
    PasswordHash,
    PhoneNumber,
    Role
)
SELECT
    FullName,
    Email,
    'DEMO_HASH_ONLY',
    PhoneNumber,
    'Doctor'
FROM @Doctors;


-- Add doctor details to Doctors table

INSERT INTO Doctors
(
    UserID,
    Specialization,
    LicenseNumber
)
SELECT
    U.UserID,
    D.Specialization,
    D.LicenseNumber
FROM Users U
INNER JOIN @Doctors D
    ON U.Email = D.Email;
GO


/* =========================================
   7. DISPLAY TABLES
   ========================================= */

SELECT * FROM Users;

SELECT * FROM Patients;

SELECT * FROM Doctors;


--COUNT TABLE RECORDS

SELECT
    (SELECT COUNT(*) FROM Users) AS TotalUsers,

    (SELECT COUNT(*) FROM Patients) AS TotalPatients,

    (SELECT COUNT(*) FROM Doctors) AS TotalDoctors;


--CHECK USERS RELATIONSHIPS

SELECT
    U.UserID,
    U.FullName,
    U.Role,

    CASE
        WHEN U.Role = 'Patient'
             AND P.UserID IS NOT NULL
             AND D.UserID IS NULL
        THEN 'Valid'

        WHEN U.Role = 'Doctor'
             AND D.UserID IS NOT NULL
             AND P.UserID IS NULL
        THEN 'Valid'

        ELSE 'Invalid'
    END AS RecordStatus

FROM Users U

LEFT JOIN Patients P
    ON U.UserID = P.UserID

LEFT JOIN Doctors D
    ON U.UserID = D.UserID

ORDER BY U.UserID;
GO

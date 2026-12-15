CREATE DATABASE MedTrack;
GO

CREATE TABLE LabTests
(
    TestID INT IDENTITY(1,1) PRIMARY KEY,
    TestName NVARCHAR(100) NOT NULL UNIQUE,
    Description NVARCHAR(500) NULL,
    NormalRange NVARCHAR(100) NULL,
    Unit NVARCHAR(30) NULL
);
GO

-- LabTestResults

CREATE TABLE LabTestResults
(
    ResultID INT IDENTITY(1,1) PRIMARY KEY,

    PatientID INT NOT NULL,

    TestID INT NOT NULL,

    ResultValue DECIMAL(18,4) NOT NULL,

    TestDate DATETIME2 NOT NULL,

    Unit NVARCHAR(30) NOT NULL,

    ResultStatus NVARCHAR(20) NOT NULL,

    CONSTRAINT FK_LabTestResults_Patients
    FOREIGN KEY (PatientID)
    REFERENCES Patients(UserID),

    CONSTRAINT FK_LabTestResults_LabTests
    FOREIGN KEY (TestID)
    REFERENCES LabTests(TestID),

    CONSTRAINT CK_LabTestResults_ResultStatus
    CHECK (ResultStatus IN
    ('Normal', 'High', 'Low', 'Abnormal', 'Pending'))
);
GO

-- MedicalConditions

CREATE TABLE MedicalConditions
(
    ConditionID INT IDENTITY(1,1) PRIMARY KEY,

    ConditionName NVARCHAR(100) NOT NULL UNIQUE,

    Description NVARCHAR(500) NULL
);
GO

CREATE TABLE PatientConditions
(
    PatientConditionID INT IDENTITY(1,1) PRIMARY KEY,

    PatientID INT NOT NULL,

    ConditionID INT NOT NULL,

    DiagnosisDate DATE NOT NULL,

    Status NVARCHAR(20) NOT NULL,

    Notes NVARCHAR(500) NULL,

    CONSTRAINT FK_PatientConditions_Patients
    FOREIGN KEY (PatientID)
    REFERENCES Patients(UserID),

    CONSTRAINT FK_PatientConditions_MedicalConditions
    FOREIGN KEY (ConditionID)
    REFERENCES MedicalConditions(ConditionID),

    CONSTRAINT CK_PatientConditions_Status
    CHECK (Status IN ('Active', 'Resolved', 'Chronic'))
);
GO
create database hospital_management;
use hospital_management;

CREATE TABLE Hospitals (
  Hospital_ID VARCHAR(30) PRIMARY KEY,
  Hospital_Name VARCHAR(100),
  Location VARCHAR(50)
);

INSERT INTO Hospitals VALUES
('H001', 'Apollo Hospitals', 'Hybd'),
('H002', 'Care Hospital', 'hyd'),
('H003', 'Rainbow', 'Hyderabad'),
('H004', 'Sunshine', 'hybd'),
('H005', 'Global Hospital', 'HYDERABAD'),
('H006', 'Yashoda', 'Hybd'),
('H007', 'Apollo Hospitals', 'Hybd'), -- duplicate
('H008', 'Care Hospital', 'Hyd'),     -- duplicate
('H009', 'Star Hospital', 'Hyderabad'),
('H010', 'Medico', 'HYD'),
('H011', 'Apollo Hospitals', 'Hybd'), -- duplicate
('H012', 'Global Hospital', 'Hyderabad'); -- duplicate

select * from patients;

CREATE TABLE Departments (
  Department_ID VARCHAR(50) PRIMARY KEY ,
  Department_Name VARCHAR(100)
);


INSERT INTO Departments VALUES
('D001', 'Cardiology'),
('D002', 'Orthopedics'),
('D003', 'Neurology'),
('D004', 'Pediatrics'),
('D005', 'Oncology'),
('D006', 'Dermatology'),
('D007' ,'Neurology');	-- duplicate

CREATE TABLE Doctors (
  Doctor_ID INT PRIMARY KEY,
  Doctor_Name VARCHAR(100),
  Department_ID VARCHAR(50),
  Hospital_ID VARCHAR(30),
  Experience_Years INT,
  FOREIGN KEY (Department_ID) REFERENCES Departments(Department_ID),
  FOREIGN KEY (Hospital_ID) REFERENCES Hospitals(Hospital_ID)
);

INSERT INTO Doctors VALUES
(101, 'Dr. Ramesh', 'D001', 'H001', 12),
(102, NULL, 'D002', 'H002', 8),
(103, 'dr. anita', 'D003', 'H003', 15),
(104, '  ', 'D004', 'H004', 5),
(105, 'Dr. Ramesh', 'D001', 'H001', 12), -- duplicate
(106, 'DR. RAMESH', 'D001', 'H001', 12), -- casing duplicate
(107, 'Dr. Meera', 'D005', 'H005', 10),
(108, 'Dr. Teja', 'D006', 'H006', 7),
(109, 'Dr. Meera', 'D005', 'H005', 10), -- duplicate
(110, 'Dr. Teja', 'D006', 'H006', 7),   -- duplicate
(111, '', 'D002', 'H002', 6),           -- blank name
(112, 'Dr. Sneha', 'D004', 'H004', 9),
(113, 'Dr. Kiran', 'D001', 'H009', 11),
(114, 'Dr. Anjali', 'D002', 'H010', 6),
(115, 'Dr. Kiran', 'D001', 'H009', 11), -- duplicate
(116, 'Dr. Anjali', 'D002', 'H010', 6), -- duplicate
(117, 'Dr. Sneha', 'D004', 'H004', 9),  -- duplicate
(118, 'Dr. Ramesh', 'D001', 'H001', 12),-- duplicate
(119, 'Dr. Teja', 'D006', 'H006', 7),   -- duplicate
(120, 'Dr. Meera', 'D005', 'H005', 10); -- duplicate

CREATE TABLE Patients (
  Patient_ID VARCHAR(50) PRIMARY KEY ,
  Patient_Name VARCHAR(100),
  Age INT,
  Gender VARCHAR(10)
);

INSERT INTO Patients VALUES
('P001', 'Aarav Kumar', 34, 'Male'),
('P002', 'Meera Joshi', 28, 'Female'),
('P003', 'Ravi Teja', 45, 'M'),
('P004', 'Sneha Reddy', 19, 'F'),
('P005', 'Aarav Kumar', 34, 'male'), -- duplicate
('P006', 'Meera Joshi', 28, 'female'), -- duplicate
('P007', 'Ravi Teja', 45, 'M'), -- duplicate
('P008', 'Sneha Reddy', 19, 'F'), -- duplicate
('P009', 'Kiran Rao', 52, 'Male'),
('P010', 'Anjali Singh', 31, 'F'),
('P011', 'Kiran Rao', 52, 'male'), -- duplicate
('P012', 'Anjali Singh', 31, 'Female'); -- duplicate

INSERT INTO Patients VALUES
('P013', 'Vikram Desai', 36, 'Male'),
('P014', 'Priya Nair', 30, 'Female'),
('P015', 'Arjun Mehta', 50, 'Male'),
('P016', 'Divya Kapoor', 22, 'Female'),
('P017', 'Siddharth Rao', 33, 'Male'),
('P018', 'Isha Malhotra', 29, 'Female'),
('P019', 'Manoj Bhat', 47, 'Male'),
('P020', 'Kavya Iyer', 25, 'Female'),
('P021', 'Amit Joshi', 38, 'Male'),
('P022', 'Ritika Shah', 26, 'Female'),
('P023', 'Harsh Vardhan', 44, 'Male'),
('P024', 'Sneha Patil', 31, 'Female'),
('P025', 'Rajeev Menon', 39, 'Male'),
('P026', 'Tanya Singh', 28, 'Female'),
('P027', 'Nikhil Jain', 35, 'Male'),
('P028', 'Pooja Reddy', 24, 'Female'),
('P029', 'Karan Malhotra', 41, 'Male'),
('P030', 'Simran Kaur', 32, 'Female'),
('P031', 'Rohit Sharma', 40, 'Male'),
('P032', 'Neha Verma', 27, 'Female');

INSERT INTO Patients VALUES
('P011', 'Vamsi Enduri', 40, 'Male'),
('P012', 'Sridevi Kancharana', 27, 'Female');


CREATE TABLE Treatments (
  Treatment_ID VARCHAR(50) PRIMARY KEY ,
  Patient_ID VARCHAR(50),
  Doctor_ID INT,
  Department_ID VARCHAR(50),
  Hospital_ID VARCHAR(50),
  Treatment_Date date,
  Treatment_Cost VARCHAR(50),
  Outcome VARCHAR(50),   -- e.g. Success, Fail, succ, ok, faild
  FOREIGN KEY (Patient_ID) REFERENCES Patients(Patient_ID),
  FOREIGN KEY (Doctor_ID) REFERENCES Doctors(Doctor_ID),
  FOREIGN KEY (Department_ID) REFERENCES Departments(Department_ID),
  FOREIGN KEY (Hospital_ID) REFERENCES Hospitals(Hospital_ID)
);

INSERT INTO Treatments VALUES
('T001', 'P001', 101, 'D001', 'H001', '2025-01-15', '5000', 'succ'),
('T002', 'P002', 102, 'D002', 'H002', '2025-02-10', NULL, 'ok'),
('T003', 'P003', 103, 'D003', 'H003', '2025-03-05', '7000', 'Faild'),
('T004', 'P004', 104, 'D004', 'H004', '2025-04-20', '', 'done'),
('T005', 'P001', 101, 'D001', 'H001', '2025-05-12', '6000', 'Success'),
('T006', 'P002', 102, 'D002', 'H002', '2025-06-18', '5500', 'succes'),
('T007', 'P005', 105, 'D001', 'H001', '2025-07-10', '5000', 'Succ'),
('T008', 'P006', 106, 'D002', 'H002', '2025-08-15', 'NA', 'Ok'),
('T009', 'P007', 103, 'D003', 'H003', '2025-09-20', '7000', 'faild'),
('T010', 'P008', 104, 'D004', 'H004', '2025-10-25', '0', 'Done'),
('T011', 'P009', 107, 'D005', 'H005', '2025-11-30', '8000', 'Success'),
('T012', 'P010', 108, 'D006', 'H006', '2025-12-05', '6200', 'Succ'),
('T013', 'P011', 107, 'D005', 'H005', '2025-12-15', '', 'ok'),
('T014', 'P012', 108, 'D006', 'H006', '2025-12-20', NULL, 'done'),
('T015', 'P001', 101, 'D001', 'H001', '2025-01-15', '5000', 'succ'), -- duplicate
('T016', 'P002', 102, 'D002', 'H002', '2025-02-10', NULL, 'ok'), -- duplicate
('T017', 'P003', 103, 'D003', 'H003', '2025-03-05', '7000', 'Faild'), -- duplicate
('T018', 'P004', 104, 'D004', 'H004', '2025-04-20', '', 'done'), -- duplicate
('T019', 'P009', 107, 'D005', 'H005', '2025-11-30', '8000', 'Success'), -- duplicate
('T020', 'P010', 108, 'D006', 'H006', '2025-12-05', '6200', 'Succ'); -- duplicate

INSERT INTO Treatments VALUES
('T015', 'P011', 101, 'D001', 'H001', '2025-01-20', '5200', 'Success'),
('T016', 'P012', 102, 'D002', 'H002', '2025-02-18', '4800', 'Success'),
('T017', 'P013', 103, 'D003', 'H003', '2025-03-22', '7500', 'Fail'),
('T018', 'P014', 104, 'D004', 'H004', '2025-04-10', '4300', 'Success'),
('T019', 'P015', 107, 'D005', 'H005', '2025-05-05', '8100', 'Success'),
('T020', 'P016', 108, 'D006', 'H006', '2025-06-12', '6100', 'Success'),
('T021', 'P017', 112, 'D004', 'H004', '2025-07-08', '4500', 'Success'),
('T022', 'P018', 113, 'D001', 'H009', '2025-08-14', '7000', 'Fail'),
('T023', 'P019', 114, 'D002', 'H010', '2025-09-19', '5000', 'Success'),
('T024', 'P020', 101, 'D001', 'H001', '2025-10-23', '5300', 'Success'),
('T025', 'P021', 102, 'D002', 'H002', '2025-11-27', '4900', 'Success'),
('T026', 'P022', 103, 'D003', 'H003', '2025-12-03', '7600', 'Fail'),
('T027', 'P023', 104, 'D004', 'H004', '2025-12-18', '4200', 'Success'),
('T028', 'P024', 107, 'D005', 'H005', '2025-12-28', '8200', 'Success'),
('T029', 'P025', 108, 'D006', 'H006', '2026-01-05', '6000', 'Success'),
('T030', 'P026', 112, 'D004', 'H004', '2026-01-15', '4600', 'Success'),
('T031', 'P027', 113, 'D001', 'H009', '2026-02-10', '7100', 'Fail'),
('T032', 'P028', 114, 'D002', 'H010', '2026-02-25', '5100', 'Success'),
('T033', 'P029', 101, 'D001', 'H001', '2026-03-12', '5400', 'Success'),
('T034', 'P030', 102, 'D002', 'H002', '2026-03-28', '4700', 'Success'),
('T035', 'P011', 103, 'D003', 'H003', '2026-04-05', '7700', 'Fail'),
('T036', 'P012', 104, 'D004', 'H004', '2026-04-20', '4400', 'Success'),
('T037', 'P013', 107, 'D005', 'H005', '2026-05-10', '8300', 'Success'),
('T038', 'P014', 108, 'D006', 'H006', '2026-05-25', '5900', 'Success'),
('T039', 'P015', 112, 'D004', 'H004', '2026-06-08', '4700', 'Success'),
('T040', 'P016', 113, 'D001', 'H009', '2026-06-22', '7200', 'Fail'),
('T041', 'P017', 114, 'D002', 'H010', '2026-07-05', '5200', 'Success'),
('T042', 'P018', 101, 'D001', 'H001', '2026-07-20', '5500', 'Success'),
('T043', 'P019', 102, 'D002', 'H002', '2026-08-03', '4600', 'Success'),
('T044', 'P020', 103, 'D003', 'H003', '2026-08-18', '7800', 'Fail');


-- cleaning data --

update hospitals set location="Hyderabad"
where location in ("HYDERABAD","hyd","Hyd","Hybd","hyderabad","HYD","hybd");

set sql_safe_updates=0;

DELETE FROM Hospitals
WHERE Hospital_ID NOT IN (
    SELECT Hospital_ID FROM (
        SELECT Hospital_ID,
               ROW_NUMBER() OVER (PARTITION BY Hospital_Name, Location ORDER BY Hospital_ID) AS rn
        FROM Hospitals
    ) AS ranked
    WHERE rn = 1
);

ALTER TABLE Hospitals
ADD CONSTRAINT unique_hospital UNIQUE (Hospital_Name, Location);

-- Departments

DELETE FROM Departments
WHERE Department_ID NOT IN (
    SELECT Department_ID FROM (
        SELECT Department_ID,
               ROW_NUMBER() OVER (PARTITION BY Department_Name ORDER BY Department_ID) AS rn
        FROM Departments
    ) AS ranked
    WHERE rn = 1
);

-- treatments

DELETE FROM Treatments
WHERE Treatment_ID NOT IN (
  SELECT Treatment_ID FROM (
    SELECT 
      Treatment_ID,
      ROW_NUMBER() OVER (
        PARTITION BY 
          Patient_ID, Doctor_ID, Department_ID, Hospital_ID, Treatment_Date
        ORDER BY Treatment_ID
      ) AS rn
    FROM Treatments
  ) AS ranked
  WHERE rn = 1
);

update treatments set Treatment_Cost=0 where lower(Treatment_Cost) in ("na",'null','','zero');
update treatments set Treatment_Cost=0 where Treatment_Cost is null;
update treatments set Treatment_Cost=0 where Treatment_Cost<=0;
update treatments set Outcome="success" where lower(Outcome) in ("success","succ","ok","done","successs");
update treatments set Outcome="fail" where lower(Outcome) in ("Faild","fail","failed");

-- Patients

select * from treatments;
DELETE FROM Patients
WHERE Patient_ID NOT IN (
  SELECT Patient_ID FROM (
    SELECT 
      Patient_ID,
      ROW_NUMBER() OVER (PARTITION BY Patient_Name, Age ORDER BY Patient_ID) AS rn
    FROM Patients
  ) AS ranked
  WHERE rn = 1
);

SELECT Patient_Name, Age, MIN(Patient_ID) AS canonical_id
FROM Patients
GROUP BY Patient_Name, Age;

UPDATE Treatments t
JOIN (
    SELECT Patient_Name, Age, MIN(Patient_ID) AS canonical_id
    FROM Patients
    GROUP BY Patient_Name, Age
) AS pmap
ON t.Patient_ID IN (
    SELECT Patient_ID
    FROM Patients
    WHERE Patient_Name = pmap.Patient_Name AND Age = pmap.Age
)
SET t.Patient_ID = pmap.canonical_id;

DELETE FROM Patients
WHERE Patient_ID NOT IN (
    SELECT canonical_id
    FROM (
        SELECT MIN(Patient_ID) AS canonical_id
        FROM Patients
        GROUP BY Patient_Name, Age
    ) AS keepers
);

select * from patients;
update patients set gender="male" where lower(gender) in ('m',"male");
update patients set gender="female" where lower(gender) in ('f',"female");

-- doctors

UPDATE Doctors
SET Doctor_Name = TRIM(LOWER(Doctor_Name))
WHERE Doctor_Name IS NOT NULL AND Doctor_Name != '';

CREATE TEMPORARY TABLE Doctor_Map AS
SELECT 
    Doctor_Name,
    Department_ID,
    Hospital_ID,
    Experience_Years,
    MIN(Doctor_ID) AS Keep_ID
FROM Doctors
WHERE Doctor_Name IS NOT NULL AND TRIM(Doctor_Name) != ''
GROUP BY Doctor_Name, Department_ID, Hospital_ID, Experience_Years;

UPDATE Treatments t
JOIN Doctors d ON t.Doctor_ID = d.Doctor_ID
JOIN Doctor_Map m 
  ON d.Doctor_Name = m.Doctor_Name
  AND d.Department_ID = m.Department_ID
  AND d.Hospital_ID = m.Hospital_ID
  AND d.Experience_Years = m.Experience_Years
SET t.Doctor_ID = m.Keep_ID;

SELECT d.Doctor_ID
FROM Doctors d
LEFT JOIN Treatments t ON d.Doctor_ID = t.Doctor_ID
WHERE t.Doctor_ID IS NULL;

DELETE FROM Doctors
WHERE Doctor_ID NOT IN (SELECT Keep_ID FROM Doctor_Map)
AND Doctor_ID NOT IN (SELECT Doctor_ID FROM Treatments);	

SELECT Doctor_Name, Department_ID, Hospital_ID, Experience_Years, COUNT(*) AS Total
FROM Doctors
GROUP BY Doctor_Name, Department_ID, Hospital_ID, Experience_Years
HAVING COUNT(*) > 1;

update doctors set Doctor_Name="unknown" where Doctor_Name is null;
update doctors set Doctor_Name="unknown" where lower(Doctor_Name) in (""," ","dr");
-- update doctors set Doctor_Name="" ( you have to make in Dr.Capital format )



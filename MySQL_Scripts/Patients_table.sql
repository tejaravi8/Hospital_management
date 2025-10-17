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
('P011', 'Vamsi Enduri', 40, 'Male'),
('P012', 'Sridevi Kancharana', 27, 'Female'),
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
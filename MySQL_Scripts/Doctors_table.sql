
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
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


-- cleaning data --

-- Remove Duplicates
DELETE FROM Departments
WHERE Department_ID NOT IN (
    SELECT Department_ID FROM (
        SELECT Department_ID,
               ROW_NUMBER() OVER (PARTITION BY Department_Name ORDER BY Department_ID) AS rn
        FROM Departments
    ) AS ranked
    WHERE rn = 1
);
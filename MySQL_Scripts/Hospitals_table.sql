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

-- cleaning data --

update hospitals set location="Hyderabad"
where location in ("HYDERABAD","hyd","Hyd","Hybd","hyderabad","HYD","hybd");

set sql_safe_updates=0;

-- To Remove Duplicates in Hospitals data
DELETE FROM Hospitals
WHERE Hospital_ID NOT IN (
    SELECT Hospital_ID FROM (
        SELECT Hospital_ID,
               ROW_NUMBER() OVER (PARTITION BY Hospital_Name, Location ORDER BY Hospital_ID) AS rn
        FROM Hospitals
    ) AS ranked
    WHERE rn = 1
);

-- To Prevent Duplication

ALTER TABLE Hospitals
ADD CONSTRAINT unique_hospital UNIQUE (Hospital_Name, Location);
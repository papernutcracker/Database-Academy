USE Academy;
GO

INSERT INTO Faculties (Name) 
VALUES 
    ('Computer Science'), 
    ('Cybersecurity');

INSERT INTO Departments (Name, Financing) 
VALUES 
    ('Software Engineering', 150000),
    ('Network Technologies', 95000);

INSERT INTO Groups (Name, Rating, [Year]) 
VALUES 
    ('CS-11', 5, 1),
    ('CB-41', 4, 4);

INSERT INTO Teachers (Name, Surname, EmploymentDate, Salary, Premium) 
VALUES 
    ('John', 'Smith', '2025-09-01', 18000, 3000),
    ('Alice', 'Johnson', '2023-02-10', 15000, 1500);
GO

SELECT * FROM Faculties;
SELECT * FROM Departments;
SELECT * FROM Groups;
SELECT * FROM Teachers;
GO
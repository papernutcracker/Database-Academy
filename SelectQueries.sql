USE Academy;
GO

TRUNCATE TABLE Teachers;
TRUNCATE TABLE Groups;
TRUNCATE TABLE Departments;
TRUNCATE TABLE Faculties;
GO

INSERT INTO Faculties (Name, Dean) 
VALUES 
    ('Computer Science', 'Dr. Alan Turing'),
    ('Mathematics', 'Dr. John Nash');

INSERT INTO Departments (Name, Financing) 
VALUES 
    ('Algorithms', 10500),             
    ('Software Development', 20000), 
    ('Artificial Intelligence', 30000); 

INSERT INTO Groups (Name, Rating, [Year]) 
VALUES 
    ('CS-11', 5, 1),
    ('CS-51', 3, 5),  
    ('MATH-51', 4, 5); 

INSERT INTO Teachers (Name, Surname, EmploymentDate, Salary, Premium, Position) 
VALUES 
    ('John', 'Smith', '1995-05-15', 1200, 300, 'Professor'),   
    ('Alice', 'Johnson', '2010-08-20', 1000, 400, 'Assistant'),
    ('Bob', 'Williams', '2020-01-15', 500, 150, 'Assistant'),   
    ('Emma', 'Brown', '1998-11-01', 900, 0, 'Docent');         
GO

SELECT Name, Financing, Id 
FROM Departments;

SELECT Name AS [Group Name], Rating AS [Group Rating] 
FROM Groups;

SELECT 
    Surname, 
    (Salary / NULLIF(Premium, 0)) * 100 AS [Salary to Premium %], 
    (Salary / (Salary + Premium)) * 100 AS [Salary to Total %]
FROM Teachers;

SELECT 'The dean of faculty ' + Name + ' is ' + Dean + '.' AS FacultyInfo 
FROM Faculties;

SELECT Surname 
FROM Teachers 
WHERE Position = 'Professor' AND Salary > 1050;

SELECT Name 
FROM Departments 
WHERE Financing < 11000 OR Financing > 25000;

SELECT Name 
FROM Faculties 
WHERE Name <> 'Computer Science';

SELECT Surname, Position 
FROM Teachers 
WHERE Position <> 'Professor';

SELECT Surname, Position, Salary, Premium 
FROM Teachers 
WHERE Position = 'Assistant' AND Premium BETWEEN 160 AND 550;

SELECT Surname, Salary 
FROM Teachers 
WHERE Position = 'Assistant';

SELECT Surname, Position 
FROM Teachers 
WHERE EmploymentDate < '2000-01-01';

SELECT Name AS [Name of Department] 
FROM Departments 
WHERE Name < 'Software Development';
  
SELECT Surname 
FROM Teachers 
WHERE Position = 'Assistant' AND (Salary + Premium) <= 1200;

SELECT Name 
FROM Groups 
WHERE [Year] = 5 AND Rating BETWEEN 2 AND 4;

SELECT Surname 
FROM Teachers 
WHERE Position = 'Assistant' AND (Salary < 550 OR Premium < 200);
GO
/*
Exercise: Employee Training Compliance

Business requirement:
Prepare a department-wise report showing:
1. Total number of employees.
2. Number of employees who completed mandatory training.
3. Number of employees whose training is pending.

All departments must appear, including departments with no employees.

Practice setup:
The following sample tables and records are provided to make the exercise executable in SQL Server.
*/

CREATE TABLE Departments
(
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL
);

CREATE TABLE Employees
(
    EmployeeID INT PRIMARY KEY,
    DepartmentID INT NOT NULL,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE TrainingRecords
(
    EmployeeID INT PRIMARY KEY,
    TrainingStatus VARCHAR(30) NOT NULL,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

INSERT INTO Departments (DepartmentID, DepartmentName)
VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Operations');

INSERT INTO Employees (EmployeeID, DepartmentID)
VALUES
(101, 1),
(102, 1),
(103, 1),
(104, 2),
(105, 2),
(106, 3);

INSERT INTO TrainingRecords (EmployeeID, TrainingStatus)
VALUES
(101, 'Completed'),
(102, 'Pending'),
(103, 'Completed'),
(104, 'Completed'),
(105, 'Pending'),
(106, 'Completed');


/*
Reporting query:
The query below was independently written as a SQL practice exercise.
*/

WITH TrainingStats AS
(
    SELECT DepartmentID, COUNT(EmployeeID) AS TotalEmployees
    FROM Employees
    GROUP BY DepartmentID
),
CompletedTraining AS
(
    SELECT
        e.DepartmentID,
        COUNT(tr.EmployeeID) AS MandatoryTrainingEmp
    FROM Employees e
    INNER JOIN TrainingRecords tr
        ON tr.EmployeeID = e.EmployeeID
    WHERE tr.TrainingStatus = 'Completed'
    GROUP BY e.DepartmentID
),
PendingTraining AS
(
    SELECT
        e.DepartmentID,
        COUNT(tr.EmployeeID) AS PendingTrainingEmp
    FROM Employees e
    INNER JOIN TrainingRecords tr
        ON tr.EmployeeID = e.EmployeeID
    WHERE tr.TrainingStatus = 'Pending'
    GROUP BY e.DepartmentID
)
SELECT
    d.DepartmentName,
    ISNULL(ts.TotalEmployees, 0) AS TotalEmployees,
    ISNULL(ct.MandatoryTrainingEmp, 0) AS MandatoryTrainingEmp,
    ISNULL(pt.PendingTrainingEmp, 0) AS PendingTrainingEmp
FROM Departments d
LEFT JOIN TrainingStats ts
    ON ts.DepartmentID = d.DepartmentID
LEFT JOIN CompletedTraining ct
    ON ct.DepartmentID = d.DepartmentID
LEFT JOIN PendingTraining pt
    ON pt.DepartmentID = d.DepartmentID;


/*
Expected result:

DepartmentName    TotalEmployees    MandatoryTrainingEmp    PendingTrainingEmp
IT                3                 2                       1
HR                2                 1                       1
Finance           1                 1                       0
Operations        0                 0                       0
*/

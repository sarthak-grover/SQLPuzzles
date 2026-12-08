CREATE TABLE EmployeeProjects
(
    EmployeeID INT,
    ProjectID VARCHAR(10),
    StartDate DATE,
    EndDate DATE
);

INSERT INTO EmployeeProjects
    (EmployeeID, ProjectID, StartDate, EndDate)
VALUES
    (101, 'P1', '2026-01-01', '2026-01-10'),
    (101, 'P2', '2026-01-05', '2026-01-15'),
    (101, 'P3', '2026-01-16', '2026-01-20'),
    (102, 'P4', '2026-02-01', '2026-02-10'),
    (102, 'P5', '2026-02-08', '2026-02-15'),
    (103, 'P6', '2026-03-01', '2026-0``````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````````                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 3-05'),
    (103, 'P7', '2026-03-06', '2026-03-10');


SELECT * FROM EmployeeProjects

SELECT
    A.EmployeeID,
    A.ProjectID AS Project1,
    B.ProjectID AS Project2,
    A.StartDate AS Project1_Start,
    A.EndDate AS Project1_End,
    B.StartDate AS Project2_Start,
    B.EndDate AS Project2_End
FROM EmployeeProjects A
INNER JOIN EmployeeProjects B
    ON A.EmployeeID = B.EmployeeID
    AND A.ProjectID < B.ProjectID
    AND A.StartDate <= B.EndDate
    AND B.StartDate <= A.EndDate
ORDER BY A.EmployeeID;


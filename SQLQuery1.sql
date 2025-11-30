Create Database TaskJoin;


 CREATE TABLE Mentors(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(20),
    Surname NVARCHAR(20) NOT NULL,
    FatherName NVARCHAR(20),
    FIN NVARCHAR(20),
    Phone VARCHAR(20),
    BirthDate DATE,
    Specialty NVARCHAR(20),
    Experience INT,
    Status NVARCHAR(20)
);


CREATE TABLE Packages(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(20),
    PackageName NVARCHAR(20) NOT NULL,
    Price INT,
    Duration TIME
);


CREATE TABLE Sections(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(20),
    SectionName NVARCHAR(20) NOT NULL
);


CREATE TABLE Subjects(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(20),
    SubjectName NVARCHAR(20) NOT NULL
);

ALTER TABLE Subjects
ADD VideoUrl NVARCHAR(255);
ALTER TABLE Subjects
ADD Package_Id INT;

ALTER TABLE Subjects
ADD CONSTRAINT FK_Subjects_Packages
FOREIGN KEY (Package_Id) REFERENCES Packages(Id);


CREATE TABLE Students(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(20),
    Surname NVARCHAR(20) NOT NULL,
    FatherName NVARCHAR(20),
    FIN NVARCHAR(20),
    University NVARCHAR(20),
    Course NVARCHAR(20),
    Specialty NVARCHAR(20),
    Address NVARCHAR(100),
    Phone VARCHAR(20),
    Email NVARCHAR(50) UNIQUE
);


CREATE TABLE Registers(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Student_Id INT FOREIGN KEY REFERENCES Students(Id),
    Package_Id INT FOREIGN KEY REFERENCES Packages(Id),
    Mentors_Id INT FOREIGN KEY REFERENCES Mentors(Id),
    Discount INT,
    Status NVARCHAR(20),
    ContractDate DATETIME
);
ALTER TABLE Registers
ADD Course_Id INT;

ALTER TABLE Registers
ADD CONSTRAINT Fk_Course
FOREIGN KEY (Course_Id) REFERENCES Course(Id);


CREATE TABLE Payments(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Register_Id INT FOREIGN KEY REFERENCES Registers(Id),
    PaymentDate DATETIME,
    Amount INT
);

Create Table Course(
 Id INT IDENTITY(1,1) PRIMARY KEY,
     Name NVARCHAR(20),
     Salary int,
     Student_Id INT FOREIGN KEY REFERENCES Students(Id),
      Mentor_Id INT FOREIGN KEY REFERENCES Mentors(Id),
)

select * from Registers;
select * from Payments;



SELECT COUNT(*) AS TotalStudents
FROM Registers r
INNER JOIN Packages p ON r.Package_Id = p.Id
WHERE p.PackageName = 'Fullstack';







SELECT COUNT(*) AS TotalCourse
FROM Students s
INNER JOIN Registers r ON s.Id = r.Student_Id;


SELECT s.Id AS StudentId,
       s.Name AS StudentName,
       r.ContractDate,
       p.PaymentDate,
       DATEDIFF(DAY, r.ContractDate, p.PaymentDate) AS DaysDifference
FROM Students s
INNER JOIN Registers r ON s.Id = r.Student_Id
INNER JOIN Payments p ON r.Id = p.Register_Id
WHERE DATEDIFF(DAY, r.ContractDate, p.PaymentDate) = 3;



SELECT m.Name AS TeacherName,
       COUNT(r.Student_Id) AS StudentCount,
       SUM(c.Salary * 0.5) AS TotalIncomeFromStudents
FROM Mentors m
INNER JOIN Course c ON m.Id = c.Mentor_Id
INNER JOIN Registers r ON c.Id = r.Course_Id
GROUP BY m.Name, c.Salary
ORDER BY m.Name;








SELECT r.Id, r.Student_Id, p.PaymentDate
FROM Registers r
INNER JOIN Payments p ON r.Id = p.Register_Id
WHERE p.PaymentDate < GETDATE();

SELECT 
    YEAR(pay.PaymentDate) AS PaymentYear,
    MONTH(pay.PaymentDate) AS PaymentMonth,
    SUM(pay.Amount) AS TotalMonthlyIncome
FROM Payments pay
GROUP BY 
    YEAR(pay.PaymentDate),
    MONTH(pay.PaymentDate)
ORDER BY 
    PaymentYear,
    PaymentMonth;


SELECT s.Name, s.Surname, p.Amount AS PaymentAmount, p.PaymentDate
FROM Registers r
INNER JOIN Students s ON s.Id = r.Student_Id
INNER JOIN Payments p ON r.Id = p.Register_Id
WHERE p.Amount > 0
ORDER BY s.Name, p.PaymentDate;

SELECT 
    p.PackageName,
    m.Name AS MentorName,
    m.Surname AS MentorSurname,
    COUNT(DISTINCT r.Student_Id) AS TotalStudents
FROM Registers r
INNER JOIN Packages p ON r.Package_Id = p.Id
INNER JOIN Mentors m ON r.Mentors_Id = m.Id
GROUP BY 
    p.PackageName,
    m.Name,
    m.Surname
ORDER BY 
    p.PackageName,
    m.Name;





SELECT
    p.PackageName,
    s.SubjectName,
    COUNT(s.Id) AS VideoCount
FROM Packages p
INNER JOIN Subjects s ON s.Package_Id = p.Id
GROUP BY
    p.PackageName,
    s.SubjectName
ORDER BY
    p.PackageName,
    s.SubjectName;


-- ======================================================
--  MANAGEMENT SYSTEM
-- ======================================================

CREATE TABLE Student (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(80) NOT NULL,
    Age INT,
    Email VARCHAR(80),
    Gender CHAR(1),
    Sem INT
);

CREATE TABLE Course (
    CourseID INT PRIMARY KEY,
    CName VARCHAR(80) NOT NULL,
    Department VARCHAR(60),
    Credits INT
);

CREATE TABLE Enrollment (
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollDate DATE,
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

CREATE TABLE Book (
    BookID INT PRIMARY KEY,
    BookName VARCHAR(120) NOT NULL,
    Author VARCHAR(80),
    Pub VARCHAR(80)
);

CREATE TABLE CourseBook (
    CourseID INT NOT NULL,
    BookID INT NOT NULL,
    PRIMARY KEY (CourseID, BookID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID),
    FOREIGN KEY (BookID) REFERENCES Book(BookID)
);

-- =====================================================
-- 2️⃣ INSERT SAMPLE DATA
-- =====================================================

-- Student Data
INSERT INTO Student (StudentID, Name, Age, Email, Gender, Sem)
VALUES
(101, 'Rahul Sharma', 20, 'rahul@mail.com', 'M', 3),
(102, 'Anita Rao', 21, 'anita@mail.com', 'F', 4),
(103, 'Kunal Mehta', 19, 'kunal@mail.com', 'M', 2),
(104, 'Sneha Patil', 22, 'sneha@mail.com', 'F', 5),
(105, 'Ravi Kumar', 18, 'ravi@mail.com', 'M', 1);

-- Course Data
INSERT INTO Course (CourseID, CName, Department, Credits)
VALUES
(11, 'Database Systems', 'Computer Science', 4),
(12, 'Data Structures', 'Computer Science', 3),
(13, 'Cyber Sec', 'Information Technology', 4),
(14, 'Accounting Basics', 'Commerce', 3),
(15, 'English Literature', 'Arts', 2);

-- Enrollment Data
INSERT INTO Enrollment (StudentID, CourseID, EnrollDate)
VALUES
(101, 11, '2024-07-10'),
(102, 12, '2024-07-11'),
(103, 11, '2024-07-12'),
(104, 13, '2024-07-15');

-- Book Data
INSERT INTO Book (BookID, BookName, Author, Pub)
VALUES
(201, 'Fundamentals of DBMS', 'Elmasri & Navathe', 'Pearson'),
(202, 'Data Structures in C', 'S. Lipschutz', 'McGraw Hill'),
(203, 'Network Security Essentials', 'William Stallings', 'Pearson'),
(204, 'Financial Accounting', 'T.S. Grewal', 'S. Chand'),
(205, 'English Grammar and Composition', 'Wren & Martin', 'BlackSwan');

-- CourseBook Data
INSERT INTO CourseBook (CourseID, BookID)
VALUES
(11, 201), -- Database Systems uses Fundamentals of DBMS
(12, 202), -- Data Structures uses Data Structures in C
(13, 203), -- Cyber Sec uses Network Security Essentials
(14, 204), -- Accounting Basics uses Financial Accounting
(15, 205); -- English Literature uses Grammar Book


-- 1. Display all students
SELECT * FROM Student;

-- 2. List all available courses (course names)
SELECT CName FROM Course;

-- 3. Find all students enrolled in a specific course (CourseID = 11)
SELECT s.StudentID, s.Name, s.Age, s.Email, s.Sem
FROM Student s
JOIN Enrollment e ON s.StudentID = e.StudentID
WHERE e.CourseID = 11;

-- 4. Find student details for student with StudentID = 101
SELECT * FROM Student WHERE StudentID = 101;

-- 5. List all books adapted for the course 'Cyber Sec'
SELECT b.BookID, b.BookName, b.Author, b.Pub
FROM Course c
JOIN CourseBook cb ON c.CourseID = cb.CourseID
JOIN Book b ON cb.BookID = b.BookID
WHERE c.CName = 'Cyber Sec';

-- 6. Count how many students are enrolled in each course
SELECT c.CourseID, c.CName, COUNT(e.StudentID) AS TotalStudents
FROM Course c
LEFT JOIN Enrollment e ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CName
ORDER BY c.CourseID;

-- 7. Find the students who are not involved in any course
SELECT s.StudentID, s.Name, s.Age, s.Email, s.Sem
FROM Student s
LEFT JOIN Enrollment e ON s.StudentID = e.StudentID
WHERE e.StudentID IS NULL;

-- 8. (Bonus) List courses for a given student (StudentID = 101)
SELECT c.CourseID, c.CName
FROM Course c
JOIN Enrollment e ON c.CourseID = e.CourseID
WHERE e.StudentID = 101;

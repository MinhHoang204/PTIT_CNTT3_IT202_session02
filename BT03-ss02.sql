CREATE TABLE Enrollment (
    StudentID VARCHAR(20),
    SubjectID VARCHAR(20),
    EnrollmentDate DATE NOT NULL,
    -- Khóa chính kép
    CONSTRAINT PK_Enrollment PRIMARY KEY (StudentID, SubjectID),
    -- Khóa ngoại đến bảng Student
    CONSTRAINT FK_Enrollment_Student
        FOREIGN KEY (StudentID)
        REFERENCES Student(StudentID),
    -- Khóa ngoại đến bảng Subject
    CONSTRAINT FK_Enrollment_Subject
        FOREIGN KEY (SubjectID)
        REFERENCES Subject(SubjectID)
);
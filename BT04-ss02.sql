CREATE TABLE Class (
    class_id VARCHAR(10) PRIMARY KEY,
    class_name NVARCHAR(100) NOT NULL,
    academic_year INT NOT NULL
);

CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name NVARCHAR(100) NOT NULL,
    date_of_birth DATE NOT NULL,
    class_id VARCHAR(10) NOT NULL,
    CONSTRAINT fk_student_class
        FOREIGN KEY (class_id) REFERENCES Class(class_id)
);

CREATE TABLE Subject (
    subject_id VARCHAR(10) PRIMARY KEY,
    subject_name NVARCHAR(100) NOT NULL,
    credit INT NOT NULL CHECK (credit > 0)
);

CREATE TABLE Enrollment (
    student_id VARCHAR(10),
    subject_id VARCHAR(10),
    register_date DATE NOT NULL,
    PRIMARY KEY (student_id, subject_id),
    CONSTRAINT fk_enroll_student
        FOREIGN KEY (student_id) REFERENCES Student(student_id),
    CONSTRAINT fk_enroll_subject
        FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);

CREATE TABLE Teacher (
    teacher_id VARCHAR(10) PRIMARY KEY,
    full_name NVARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

ALTER TABLE Subject
ADD teacher_id VARCHAR(10);
ALTER TABLE Subject
ADD CONSTRAINT fk_subject_teacher
    FOREIGN KEY (teacher_id) REFERENCES Teacher(teacher_id);
CREATE TABLE Class (
    class_id VARCHAR(10) PRIMARY KEY,
    class_name NVARCHAR(100) NOT NULL,
    academic_year VARCHAR(9) NOT NULL
);

CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name NVARCHAR(100) NOT NULL,
    birth_date DATE,
    class_id VARCHAR(10) NOT NULL,

    CONSTRAINT fk_student_class
        FOREIGN KEY (class_id)
        REFERENCES Class(class_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Teacher (
    teacher_id VARCHAR(10) PRIMARY KEY,
    full_name NVARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Subject (
    subject_id VARCHAR(10) PRIMARY KEY,
    subject_name NVARCHAR(100) NOT NULL,
    credits INT NOT NULL,
    teacher_id VARCHAR(10) NOT NULL,

    CONSTRAINT chk_subject_credits
        CHECK (credits > 0),

    CONSTRAINT fk_subject_teacher
        FOREIGN KEY (teacher_id)
        REFERENCES Teacher(teacher_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

CREATE TABLE Enrollment (
    student_id VARCHAR(10) NOT NULL,
    subject_id VARCHAR(10) NOT NULL,
    enrollment_date DATE NOT NULL,

    CONSTRAINT pk_enrollment
        PRIMARY KEY (student_id, subject_id),

    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (student_id)
        REFERENCES Student(student_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    CONSTRAINT fk_enrollment_subject
        FOREIGN KEY (subject_id)
        REFERENCES Subject(subject_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

CREATE TABLE Score (
    student_id VARCHAR(10) NOT NULL,
    subject_id VARCHAR(10) NOT NULL,
    process_score DECIMAL(4,2) NOT NULL,
    final_score DECIMAL(4,2) NOT NULL,

    CONSTRAINT pk_score
        PRIMARY KEY (student_id, subject_id),

    CONSTRAINT fk_score_enrollment
        FOREIGN KEY (student_id, subject_id)
        REFERENCES Enrollment(student_id, subject_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    CONSTRAINT chk_process_score
        CHECK (process_score BETWEEN 0 AND 10),

    CONSTRAINT chk_final_score
        CHECK (final_score BETWEEN 0 AND 10)
);
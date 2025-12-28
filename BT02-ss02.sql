CREATE TABLE Student (
    student_id VARCHAR(20) PRIMARY KEY,   
    full_name NVARCHAR(100) NOT NULL      
);

CREATE TABLE Subject (
    subject_id VARCHAR(20) PRIMARY KEY,    
    subject_name NVARCHAR(100) NOT NULL,    
    credit INT NOT NULL CHECK (credit > 0) 
);
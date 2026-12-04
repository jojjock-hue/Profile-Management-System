
-- Database: StudentProfilesDB

-- Create Profile table
CREATE TABLE Profile (
    studentID VARCHAR(20) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    programme VARCHAR(100),
    email VARCHAR(100),
    hobbies VARCHAR(255),
    introduction VARCHAR(500)
);

-- Sample profile record
INSERT INTO Profile
(studentID, name, programme, email, hobbies, introduction)
VALUES
('TEST001', 'Ahmad Ali', 'Computer Science',
 'ahmad@gmail.com', 'Gaming, Football',
 'I enjoy programming and learning new technologies.');


CREATE DATABASE online_examination_system;
USE online_examination_system;

CREATE TABLE institutions (
    institution_id INT PRIMARY KEY AUTO_INCREMENT,
    institution_name VARCHAR(100),
    institution_type VARCHAR(50),
    city VARCHAR(50),
    state_name VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(15)
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    institution_id INT,
    department_name VARCHAR(100),
    department_code VARCHAR(20),
    FOREIGN KEY (institution_id) REFERENCES institutions(institution_id)
);

CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    institution_id INT,
    full_name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    password_hash VARCHAR(255),
    role VARCHAR(20),
    phone VARCHAR(15),
    registered_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (institution_id) REFERENCES institutions(institution_id)
);

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    department_id INT,
    roll_number VARCHAR(30) UNIQUE,
    dob DATE,
    gender VARCHAR(10),
    batch_year INT,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE instructors (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    department_id INT,
    designation VARCHAR(50),
    specialization VARCHAR(100),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    department_id INT,
    instructor_id INT,
    course_name VARCHAR(100),
    course_code VARCHAR(20) UNIQUE,
    credits INT,
    semester INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id)
);

CREATE TABLE student_courses (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

CREATE TABLE question_banks (
    bank_id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT,
    bank_name VARCHAR(100),
    description TEXT,
    created_by INT,
    created_date DATE,
    FOREIGN KEY (course_id) REFERENCES courses(course_id),
    FOREIGN KEY (created_by) REFERENCES instructors(instructor_id)
);

CREATE TABLE questions (
    question_id INT PRIMARY KEY AUTO_INCREMENT,
    bank_id INT,
    question_text TEXT,
    question_type VARCHAR(30),
    difficulty_level VARCHAR(20),
    marks INT,
    FOREIGN KEY (bank_id) REFERENCES question_banks(bank_id)
);

CREATE TABLE answer_options (
    option_id INT PRIMARY KEY AUTO_INCREMENT,
    question_id INT,
    option_text VARCHAR(255),
    is_correct BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (question_id) REFERENCES questions(question_id)
);

CREATE TABLE exams (
    exam_id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT,
    created_by INT,
    exam_title VARCHAR(150),
    exam_type VARCHAR(50),
    total_marks INT,
    pass_marks INT,
    duration_minutes INT,
    start_datetime DATETIME,
    end_datetime DATETIME,
    status VARCHAR(20),
    FOREIGN KEY (course_id) REFERENCES courses(course_id),
    FOREIGN KEY (created_by) REFERENCES instructors(instructor_id)
);

CREATE TABLE exam_questions (
    exam_question_id INT PRIMARY KEY AUTO_INCREMENT,
    exam_id INT,
    question_id INT,
    question_order INT,
    allocated_marks INT,
    FOREIGN KEY (exam_id) REFERENCES exams(exam_id),
    FOREIGN KEY (question_id) REFERENCES questions(question_id)
);

CREATE TABLE exam_attempts (
    attempt_id INT PRIMARY KEY AUTO_INCREMENT,
    exam_id INT,
    student_id INT,
    start_time DATETIME,
    end_time DATETIME,
    total_score DECIMAL(6,2),
    attempt_status VARCHAR(20),
    ip_address VARCHAR(50),
    FOREIGN KEY (exam_id) REFERENCES exams(exam_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

CREATE TABLE student_answers (
    answer_id INT PRIMARY KEY AUTO_INCREMENT,
    attempt_id INT,
    question_id INT,
    selected_option_id INT,
    is_correct BOOLEAN,
    marks_obtained DECIMAL(5,2),
    FOREIGN KEY (attempt_id) REFERENCES exam_attempts(attempt_id),
    FOREIGN KEY (question_id) REFERENCES questions(question_id),
    FOREIGN KEY (selected_option_id) REFERENCES answer_options(option_id)
);

CREATE TABLE results (
    result_id INT PRIMARY KEY AUTO_INCREMENT,
    attempt_id INT,
    student_id INT,
    exam_id INT,
    total_score DECIMAL(6,2),
    percentage DECIMAL(5,2),
    grade VARCHAR(5),
    result_status VARCHAR(20),
    declared_date DATE,
    FOREIGN KEY (attempt_id) REFERENCES exam_attempts(attempt_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (exam_id) REFERENCES exams(exam_id)
);

CREATE TABLE notifications (
    notification_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    title VARCHAR(150),
    message TEXT,
    notification_type VARCHAR(50),
    is_read BOOLEAN DEFAULT FALSE,
    sent_at DATETIME,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE login_logs (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    login_time DATETIME,
    logout_time DATETIME,
    ip_address VARCHAR(50),
    login_status VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE proctoring_logs (
    proctor_log_id INT PRIMARY KEY AUTO_INCREMENT,
    attempt_id INT,
    event_type VARCHAR(100),
    event_time DATETIME,
    severity VARCHAR(20),
    remarks VARCHAR(255),
    FOREIGN KEY (attempt_id) REFERENCES exam_attempts(attempt_id)
);

CREATE TABLE certificates (
    certificate_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    exam_id INT,
    result_id INT,
    certificate_number VARCHAR(50) UNIQUE,
    issued_date DATE,
    certificate_status VARCHAR(30),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (exam_id) REFERENCES exams(exam_id),
    FOREIGN KEY (result_id) REFERENCES results(result_id)
);

CREATE TABLE feedback (
    feedback_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    exam_id INT,
    rating INT,
    comments TEXT,
    submitted_at DATETIME,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (exam_id) REFERENCES exams(exam_id)
);

INSERT INTO institutions (institution_name, institution_type, city, state_name, email, phone) VALUES
('PSV College of Engineering', 'Engineering', 'Krishnagiri', 'Tamil Nadu', 'psv@college.com', '9800000001'),
('Anna University', 'University', 'Chennai', 'Tamil Nadu', 'info@annauniv.edu', '9800000002'),
('IIT Madras', 'IIT', 'Chennai', 'Tamil Nadu', 'contact@iitm.ac.in', '9800000003'),
('NIT Trichy', 'NIT', 'Trichy', 'Tamil Nadu', 'info@nitt.edu', '9800000004'),
('VIT Vellore', 'Deemed University', 'Vellore', 'Tamil Nadu', 'info@vit.ac.in', '9800000005'),
('SRM Institute', 'Deemed University', 'Chennai', 'Tamil Nadu', 'info@srm.edu.in', '9800000006'),
('BITS Pilani', 'Deemed University', 'Pilani', 'Rajasthan', 'bits@pilani.ac.in', '9800000007'),
('IIT Bombay', 'IIT', 'Mumbai', 'Maharashtra', 'contact@iitb.ac.in', '9800000008'),
('IIT Delhi', 'IIT', 'Delhi', 'Delhi', 'contact@iitd.ac.in', '9800000009'),
('Amrita University', 'Deemed University', 'Coimbatore', 'Tamil Nadu', 'info@amrita.edu', '9800000010'),
('Manipal University', 'Deemed University', 'Manipal', 'Karnataka', 'info@manipal.edu', '9800000011'),
('SASTRA University', 'Deemed University', 'Thanjavur', 'Tamil Nadu', 'info@sastra.edu', '9800000012'),
('Karunya University', 'Deemed University', 'Coimbatore', 'Tamil Nadu', 'info@karunya.edu', '9800000013'),
('Panimalar Engineering', 'Engineering', 'Chennai', 'Tamil Nadu', 'info@panimalar.ac.in', '9800000014'),
('SSN College', 'Engineering', 'Chennai', 'Tamil Nadu', 'info@ssn.edu.in', '9800000015'),
('CEG Anna University', 'Engineering', 'Chennai', 'Tamil Nadu', 'info@ceg.annauniv.edu', '9800000016'),
('Bannari Amman College', 'Engineering', 'Erode', 'Tamil Nadu', 'info@bitsathy.ac.in', '9800000017'),
('Kongu Engineering', 'Engineering', 'Erode', 'Tamil Nadu', 'info@kongu.ac.in', '9800000018'),
('CIT Coimbatore', 'Engineering', 'Coimbatore', 'Tamil Nadu', 'info@cit.edu.in', '9800000019'),
('Hindusthan College', 'Engineering', 'Coimbatore', 'Tamil Nadu', 'info@hicetcbe.ac.in', '9800000020'),
('IIT Roorkee', 'IIT', 'Roorkee', 'Uttarakhand', 'contact@iitr.ac.in', '9800000021'),
('IIT Kharagpur', 'IIT', 'Kharagpur', 'West Bengal', 'contact@iitkgp.ac.in', '9800000022'),
('Jadavpur University', 'University', 'Kolkata', 'West Bengal', 'info@jadavpur.edu', '9800000023'),
('Osmania University', 'University', 'Hyderabad', 'Telangana', 'info@osmania.ac.in', '9800000024'),
('JNTU Hyderabad', 'University', 'Hyderabad', 'Telangana', 'info@jntu.ac.in', '9800000025'),
('PES University', 'Deemed University', 'Bangalore', 'Karnataka', 'info@pes.edu', '9800000026'),
('RV College', 'Engineering', 'Bangalore', 'Karnataka', 'info@rvce.edu.in', '9800000027'),
('BMS College', 'Engineering', 'Bangalore', 'Karnataka', 'info@bmsit.in', '9800000028'),
('MSRIT Bangalore', 'Engineering', 'Bangalore', 'Karnataka', 'info@msrit.edu', '9800000029'),
('Christ University', 'Deemed University', 'Bangalore', 'Karnataka', 'info@christuniversity.in', '9800000030'),
('Pune University', 'University', 'Pune', 'Maharashtra', 'info@unipune.ac.in', '9800000031'),
('COEP Pune', 'Engineering', 'Pune', 'Maharashtra', 'info@coep.org.in', '9800000032'),
('NIT Warangal', 'NIT', 'Warangal', 'Telangana', 'info@nitw.ac.in', '9800000033'),
('NIT Calicut', 'NIT', 'Calicut', 'Kerala', 'info@nitc.ac.in', '9800000034'),
('Cochin University', 'University', 'Kochi', 'Kerala', 'info@cusat.ac.in', '9800000035'),
('Government College Madurai', 'Government', 'Madurai', 'Tamil Nadu', 'info@gcm.edu', '9800000036'),
('Thiagarajar College', 'Engineering', 'Madurai', 'Tamil Nadu', 'info@tce.edu', '9800000037'),
('Mepco Schlenk', 'Engineering', 'Sivakasi', 'Tamil Nadu', 'info@mepcoeng.ac.in', '9800000038'),
('National Engineering College', 'Engineering', 'Kovilpatti', 'Tamil Nadu', 'info@nec.edu.in', '9800000039'),
('Vel Tech University', 'Deemed University', 'Chennai', 'Tamil Nadu', 'info@veltech.edu.in', '9800000040'),
('Saveetha University', 'Deemed University', 'Chennai', 'Tamil Nadu', 'info@saveetha.com', '9800000041'),
('Sathyabama University', 'Deemed University', 'Chennai', 'Tamil Nadu', 'info@sathyabama.ac.in', '9800000042'),
('Loyola College', 'Arts & Science', 'Chennai', 'Tamil Nadu', 'info@loyolachennai.edu.in', '9800000043'),
('Madras Christian College', 'Arts & Science', 'Chennai', 'Tamil Nadu', 'info@mcc.edu.in', '9800000044'),
('Presidency College', 'Government', 'Chennai', 'Tamil Nadu', 'info@presidency.edu.in', '9800000045'),
('Bharathidasan University', 'University', 'Trichy', 'Tamil Nadu', 'info@bdu.ac.in', '9800000046'),
('Alagappa University', 'University', 'Karaikudi', 'Tamil Nadu', 'info@alagappauniversity.ac.in', '9800000047'),
('Mother Teresa University', 'University', 'Kodaikanal', 'Tamil Nadu', 'info@mtuniv.edu.in', '9800000048'),
('Periyar University', 'University', 'Salem', 'Tamil Nadu', 'info@periyaruniversity.ac.in', '9800000049'),
('Manonmaniam Sundaranar University', 'University', 'Tirunelveli', 'Tamil Nadu', 'info@msuniv.ac.in', '9800000050');

INSERT INTO departments (institution_id, department_name, department_code) VALUES
(1,'Artificial Intelligence and Data Science','AIDS'),
(1,'Computer Science and Engineering','CSE'),
(1,'Electronics and Communication','ECE'),
(1,'Mechanical Engineering','MECH'),
(1,'Civil Engineering','CIVIL'),
(2,'Information Technology','IT'),
(2,'Electrical Engineering','EEE'),
(2,'Chemical Engineering','CHEM'),
(3,'Computer Science','CS'),
(3,'Aerospace Engineering','AE'),
(4,'Metallurgical Engineering','MET'),
(4,'Production Engineering','PE'),
(5,'Bioinformatics','BIO'),
(5,'Software Engineering','SE'),
(6,'Robotics Engineering','ROB'),
(6,'Cybersecurity','CYBER'),
(7,'Mathematics','MATH'),
(7,'Physics','PHY'),
(8,'Chemical Engineering','CHE'),
(8,'Civil Engineering','CIV'),
(9,'Computer Science','CS'),
(9,'Electrical Engineering','EE'),
(10,'Biotechnology','BT'),
(10,'Food Technology','FT'),
(11,'Architecture','ARCH'),
(11,'Marine Engineering','MAR'),
(12,'Petroleum Engineering','PETRO'),
(12,'Textile Engineering','TEXT'),
(13,'Agricultural Engineering','AGR'),
(13,'Environmental Engineering','ENV'),
(14,'Information Technology','IT'),
(14,'Computer Science and Engineering','CSE'),
(15,'Electronics and Communication','ECE'),
(15,'Mechanical Engineering','MECH'),
(16,'Civil Engineering','CIVIL'),
(16,'Electrical Engineering','EEE'),
(17,'Artificial Intelligence','AI'),
(17,'Data Science','DS'),
(18,'Mechanical Engineering','MECH'),
(18,'Electronics Engineering','EE'),
(19,'Computer Applications','MCA'),
(19,'Business Administration','MBA'),
(20,'Commerce','COM'),
(20,'Economics','ECO'),
(21,'Physics','PHY'),
(21,'Chemistry','CHEM'),
(22,'Instrumentation Engineering','INST'),
(22,'Mining Engineering','MINE'),
(23,'Library Science','LIB'),
(23,'Fine Arts','FA');

INSERT INTO users (institution_id, full_name, email, password_hash, role, phone, registered_date, is_active) VALUES
(1,'Jayashree K','jaya@oes.com','hashed_pw_001','Student','9500000001','2023-06-01',TRUE),
(1,'Muthulakshmi P','muthu@oes.com','hashed_pw_002','Student','9500000002','2023-06-01',TRUE),
(1,'Arun Kumar','arun@oes.com','hashed_pw_003','Student','9500000003','2023-06-02',TRUE),
(1,'Divya R','divya@oes.com','hashed_pw_004','Student','9500000004','2023-06-02',TRUE),
(1,'Karthik S','karthik@oes.com','hashed_pw_005','Student','9500000005','2023-06-03',TRUE),
(1,'Priya M','priya@oes.com','hashed_pw_006','Student','9500000006','2023-06-03',TRUE),
(1,'Suresh B','suresh@oes.com','hashed_pw_007','Student','9500000007','2023-06-04',TRUE),
(1,'Anitha D','anitha@oes.com','hashed_pw_008','Student','9500000008','2023-06-04',TRUE),
(1,'Ravi K','ravi@oes.com','hashed_pw_009','Student','9500000009','2023-06-05',TRUE),
(1,'Meena L','meena@oes.com','hashed_pw_010','Student','9500000010','2023-06-05',TRUE),
(1,'Ajay K','ajay@oes.com','hashed_pw_011','Student','9500000011','2023-06-06',TRUE),
(1,'Sneha R','sneha@oes.com','hashed_pw_012','Student','9500000012','2023-06-06',TRUE),
(1,'Vijay S','vijay@oes.com','hashed_pw_013','Student','9500000013','2023-06-07',TRUE),
(1,'Keerthi N','keerthi@oes.com','hashed_pw_014','Student','9500000014','2023-06-07',TRUE),
(1,'Rahul G','rahul@oes.com','hashed_pw_015','Student','9500000015','2023-06-08',TRUE),
(1,'Deepa J','deepa@oes.com','hashed_pw_016','Student','9500000016','2023-06-08',TRUE),
(1,'Manoj D','manoj@oes.com','hashed_pw_017','Student','9500000017','2023-06-09',TRUE),
(1,'Pooja K','pooja@oes.com','hashed_pw_018','Student','9500000018','2023-06-09',TRUE),
(1,'Ashok M','ashok@oes.com','hashed_pw_019','Student','9500000019','2023-06-10',TRUE),
(1,'Nisha R','nisha@oes.com','hashed_pw_020','Student','9500000020','2023-06-10',TRUE),
(1,'Hari K','hari@oes.com','hashed_pw_021','Student','9500000021','2023-06-11',TRUE),
(1,'Lavanya I','lavanya@oes.com','hashed_pw_022','Student','9500000022','2023-06-11',TRUE),
(1,'Gokul R','gokul@oes.com','hashed_pw_023','Student','9500000023','2023-06-12',TRUE),
(1,'Shalini K','shalini@oes.com','hashed_pw_024','Student','9500000024','2023-06-12',TRUE),
(1,'Vinod P','vinod@oes.com','hashed_pw_025','Student','9500000025','2023-06-13',TRUE),
(1,'Prof. Neelu B','neelu@oes.com','hashed_pw_026','Instructor','9500000026','2022-01-01',TRUE),
(1,'Prof. Ramesh N','ramesh_prof@oes.com','hashed_pw_027','Instructor','9500000027','2022-01-02',TRUE),
(1,'Prof. Suresh V','suresh_prof@oes.com','hashed_pw_028','Instructor','9500000028','2022-01-03',TRUE),
(1,'Prof. Anitha S','anitha_prof@oes.com','hashed_pw_029','Instructor','9500000029','2022-01-04',TRUE),
(1,'Prof. Kumar R','kumar_prof@oes.com','hashed_pw_030','Instructor','9500000030','2022-01-05',TRUE),
(2,'Rekha S','rekha@oes.com','hashed_pw_031','Student','9500000031','2023-07-01',TRUE),
(2,'Surya N','surya@oes.com','hashed_pw_032','Student','9500000032','2023-07-02',TRUE),
(2,'Bhavya R','bhavya@oes.com','hashed_pw_033','Student','9500000033','2023-07-03',TRUE),
(2,'Kiran Y','kiran@oes.com','hashed_pw_034','Student','9500000034','2023-07-04',TRUE),
(2,'Asha M','asha@oes.com','hashed_pw_035','Student','9500000035','2023-07-05',TRUE),
(2,'Naveen K','naveen@oes.com','hashed_pw_036','Student','9500000036','2023-07-06',TRUE),
(2,'Harini S','harini@oes.com','hashed_pw_037','Student','9500000037','2023-07-07',TRUE),
(2,'Arvind P','arvind@oes.com','hashed_pw_038','Student','9500000038','2023-07-08',TRUE),
(2,'Madhavi R','madhavi@oes.com','hashed_pw_039','Student','9500000039','2023-07-09',TRUE),
(2,'Lokesh B','lokesh@oes.com','hashed_pw_040','Student','9500000040','2023-07-10',TRUE),
(2,'Preethi J','preethi@oes.com','hashed_pw_041','Student','9500000041','2023-07-11',TRUE),
(2,'Sanjay V','sanjay@oes.com','hashed_pw_042','Student','9500000042','2023-07-12',TRUE),
(2,'Neha A','neha@oes.com','hashed_pw_043','Student','9500000043','2023-07-13',TRUE),
(2,'Tarun J','tarun@oes.com','hashed_pw_044','Student','9500000044','2023-07-14',TRUE),
(2,'Kavya R','kavya@oes.com','hashed_pw_045','Student','9500000045','2023-07-15',TRUE),
(2,'Prakash R','prakash@oes.com','hashed_pw_046','Student','9500000046','2023-07-16',TRUE),
(2,'Monica D','monica@oes.com','hashed_pw_047','Student','9500000047','2023-07-17',TRUE),
(2,'Senthil K','senthil@oes.com','hashed_pw_048','Student','9500000048','2023-07-18',TRUE),
(2,'Anu T','anu@oes.com','hashed_pw_049','Student','9500000049','2023-07-19',TRUE),
(2,'Admin User','admin@oes.com','hashed_pw_050','Admin','9500000050','2022-01-01',TRUE);

INSERT INTO students (user_id, department_id, roll_number, dob, gender, batch_year) VALUES
(1,1,'611822243016','2001-05-10','Female',2022),
(2,1,'611822243017','2001-06-15','Female',2022),
(3,2,'611822243018','2000-04-12','Male',2022),
(4,2,'611822243019','2002-03-11','Female',2022),
(5,3,'611822243020','1999-01-19','Male',2022),
(6,3,'611822243021','2001-06-21','Female',2022),
(7,4,'611822243022','2000-08-08','Male',2022),
(8,4,'611822243023','2001-11-17','Female',2022),
(9,1,'611822243024','2001-12-25','Male',2022),
(10,2,'611822243025','2000-09-14','Female',2022),
(11,1,'611821243001','2000-04-20','Male',2021),
(12,1,'611821243002','2001-02-12','Female',2021),
(13,2,'611821243003','2000-05-09','Male',2021),
(14,2,'611821243004','2001-07-18','Female',2021),
(15,3,'611821243005','2000-10-11','Male',2021),
(16,3,'611821243006','2000-01-15','Female',2021),
(17,4,'611821243007','2000-03-25','Male',2021),
(18,4,'611821243008','2001-06-30','Female',2021),
(19,1,'611821243009','2000-09-22','Male',2021),
(20,2,'611821243010','2001-11-28','Female',2021),
(21,1,'611820243001','1999-12-18','Male',2020),
(22,1,'611820243002','2000-05-19','Female',2020),
(23,2,'611820243003','1999-08-23','Male',2020),
(24,2,'611820243004','2000-10-01','Female',2020),
(25,3,'611820243005','1999-01-17','Male',2020),
(31,6,'711822243001','2001-03-10','Female',2022),
(32,6,'711822243002','2001-07-22','Male',2022),
(33,7,'711822243003','2000-11-05','Male',2022),
(34,7,'711822243004','2001-01-14','Female',2022),
(35,8,'711822243005','2000-05-30','Female',2022),
(36,8,'711822243006','2001-08-19','Male',2022),
(37,9,'711822243007','2000-10-09','Female',2022),
(38,9,'711822243008','2001-04-28','Male',2022),
(39,10,'711822243009','2000-07-17','Female',2022),
(40,10,'711822243010','2001-02-06','Male',2022),
(41,1,'611822243026','2001-09-01','Female',2022),
(42,1,'611822243027','2000-12-12','Male',2022),
(43,2,'611822243028','2001-03-23','Female',2022),
(44,2,'611822243029','2000-06-14','Male',2022),
(45,3,'611822243030','2001-11-25','Female',2022),
(46,3,'611822243031','2000-08-16','Male',2022),
(47,4,'611822243032','2001-04-07','Female',2022),
(48,4,'611822243033','2000-01-28','Male',2022),
(49,1,'611822243034','2001-10-19','Female',2022),
(50,2,'611822243035','2000-03-10','Male',2022);

INSERT INTO instructors (user_id, department_id, designation, specialization) VALUES
(26,1,'HOD','Artificial Intelligence'),
(27,2,'Professor','Computer Networks'),
(28,3,'Associate Professor','VLSI Design'),
(29,4,'Assistant Professor','Thermodynamics'),
(30,5,'Professor','Structural Engineering'),
(26,6,'Professor','Information Security'),
(27,7,'Associate Professor','Power Systems'),
(28,8,'Assistant Professor','Organic Chemistry'),
(29,9,'Professor','Machine Learning'),
(30,10,'Assistant Professor','Aerodynamics'),
(26,11,'Professor','Material Science'),
(27,12,'Associate Professor','Industrial Engineering'),
(28,13,'HOD','Genetic Engineering'),
(29,14,'Assistant Professor','Software Architecture'),
(30,15,'Professor','Autonomous Systems'),
(26,16,'HOD','Network Security'),
(27,17,'Professor','Linear Algebra'),
(28,18,'Associate Professor','Quantum Physics'),
(29,19,'Assistant Professor','Polymer Chemistry'),
(30,20,'Professor','Geotechnical Engineering'),
(26,21,'Professor','Data Structures'),
(27,22,'Associate Professor','Circuit Theory'),
(28,23,'Assistant Professor','Genetic Engineering'),
(29,24,'HOD','Food Processing'),
(30,25,'Professor','Urban Planning'),
(26,26,'Associate Professor','Naval Architecture'),
(27,27,'Assistant Professor','Drilling Engineering'),
(28,28,'Professor','Textile Chemistry'),
(29,29,'HOD','Irrigation Engineering'),
(30,30,'Associate Professor','Waste Management'),
(26,31,'Professor','Database Systems'),
(27,32,'Assistant Professor','Human Computer Interaction'),
(28,33,'Professor','Signal Processing'),
(29,34,'Associate Professor','Design Manufacturing'),
(30,35,'HOD','Foundation Engineering'),
(26,36,'Professor','Renewable Energy'),
(27,37,'HOD','Deep Learning'),
(28,38,'Assistant Professor','Big Data Analytics'),
(29,39,'Professor','Automobile Engineering'),
(30,40,'Associate Professor','Embedded Systems'),
(26,41,'HOD','Cloud Computing'),
(27,42,'Professor','Operations Management'),
(28,43,'Assistant Professor','Financial Accounting'),
(29,44,'Associate Professor','Microeconomics'),
(30,45,'Professor','Nuclear Physics'),
(26,46,'HOD','Analytical Chemistry'),
(27,47,'Professor','Process Control'),
(28,48,'Assistant Professor','Underground Mining'),
(29,49,'Associate Professor','Library Automation'),
(30,50,'Professor','Sculpture');

INSERT INTO courses (department_id, instructor_id, course_name, course_code, credits, semester) VALUES
(1,1,'Machine Learning','AIDS601',4,6),
(1,1,'Deep Learning','AIDS602',4,6),
(1,1,'Natural Language Processing','AIDS603',3,6),
(1,1,'Computer Vision','AIDS604',3,7),
(1,1,'Data Mining','AIDS605',3,5),
(2,2,'Operating Systems','CSE501',4,5),
(2,2,'Computer Networks','CSE502',4,5),
(2,2,'Database Management Systems','CSE503',4,5),
(2,2,'Software Engineering','CSE504',3,6),
(2,2,'Compiler Design','CSE505',3,6),
(3,3,'VLSI Design','ECE501',4,5),
(3,3,'Digital Signal Processing','ECE502',4,5),
(3,3,'Microprocessors','ECE503',3,6),
(3,3,'Antenna Theory','ECE504',3,7),
(3,3,'Wireless Communication','ECE505',3,7),
(4,4,'Thermodynamics','MECH501',4,5),
(4,4,'Fluid Mechanics','MECH502',4,5),
(4,4,'Manufacturing Processes','MECH503',3,6),
(4,4,'Machine Design','MECH504',3,6),
(4,4,'Heat Transfer','MECH505',3,7),
(5,5,'Structural Analysis','CIVIL501',4,5),
(5,5,'Concrete Technology','CIVIL502',4,6),
(5,5,'Geotechnical Engineering','CIVIL503',3,5),
(5,5,'Environmental Engineering','CIVIL504',3,6),
(5,5,'Transportation Engineering','CIVIL505',3,7),
(6,6,'Cybersecurity Fundamentals','CYBER501',4,5),
(6,6,'Ethical Hacking','CYBER502',3,6),
(6,6,'Network Security','CYBER503',4,5),
(6,6,'Cryptography','CYBER504',3,6),
(6,6,'Cloud Security','CYBER505',3,7),
(7,7,'Circuit Theory','EEE501',4,5),
(7,7,'Power Systems','EEE502',4,5),
(7,7,'Electrical Machines','EEE503',3,6),
(7,7,'Control Systems','EEE504',3,6),
(7,7,'Power Electronics','EEE505',3,7),
(8,8,'Organic Chemistry','CHEM501',4,5),
(8,8,'Inorganic Chemistry','CHEM502',3,5),
(8,8,'Physical Chemistry','CHEM503',4,6),
(8,8,'Analytical Chemistry','CHEM504',3,6),
(8,8,'Industrial Chemistry','CHEM505',3,7),
(9,9,'Data Structures','CS501',4,3),
(9,9,'Algorithms','CS502',4,4),
(9,9,'Artificial Intelligence','CS503',4,5),
(9,9,'Computer Architecture','CS504',3,4),
(9,9,'Theory of Computation','CS505',3,5),
(10,10,'Aerodynamics','AE501',4,5),
(10,10,'Flight Mechanics','AE502',4,6),
(10,10,'Propulsion Systems','AE503',3,5),
(10,10,'Structural Mechanics','AE504',3,6),
(10,10,'Space Technology','AE505',3,7);

INSERT INTO student_courses (student_id, course_id, enrollment_date, status) VALUES
(1,1,'2023-07-01','Active'),
(1,2,'2023-07-01','Active'),
(1,3,'2023-07-01','Active'),
(2,1,'2023-07-01','Active'),
(2,2,'2023-07-01','Active'),
(3,6,'2023-07-01','Active'),
(3,7,'2023-07-01','Active'),
(4,6,'2023-07-01','Active'),
(4,8,'2023-07-01','Active'),
(5,11,'2023-07-01','Active'),
(5,12,'2023-07-01','Active'),
(6,11,'2023-07-01','Active'),
(6,13,'2023-07-01','Active'),
(7,16,'2023-07-01','Active'),
(7,17,'2023-07-01','Active'),
(8,16,'2023-07-01','Active'),
(8,18,'2023-07-01','Active'),
(9,1,'2023-07-01','Active'),
(9,4,'2023-07-01','Active'),
(10,6,'2023-07-01','Active'),
(10,9,'2023-07-01','Active'),
(11,1,'2022-07-01','Active'),
(11,5,'2022-07-01','Active'),
(12,2,'2022-07-01','Active'),
(12,3,'2022-07-01','Active'),
(13,6,'2022-07-01','Active'),
(13,10,'2022-07-01','Active'),
(14,7,'2022-07-01','Completed'),
(14,8,'2022-07-01','Completed'),
(15,11,'2022-07-01','Active'),
(15,15,'2022-07-01','Active'),
(16,12,'2022-07-01','Active'),
(16,13,'2022-07-01','Active'),
(17,16,'2022-07-01','Completed'),
(17,20,'2022-07-01','Completed'),
(18,17,'2022-07-01','Active'),
(18,18,'2022-07-01','Active'),
(19,1,'2022-07-01','Active'),
(19,2,'2022-07-01','Active'),
(20,6,'2022-07-01','Active'),
(20,7,'2022-07-01','Active'),
(21,21,'2021-07-01','Completed'),
(21,22,'2021-07-01','Completed'),
(22,26,'2021-07-01','Completed'),
(22,27,'2021-07-01','Completed'),
(23,31,'2021-07-01','Completed'),
(23,32,'2021-07-01','Completed'),
(24,36,'2021-07-01','Completed'),
(24,37,'2021-07-01','Completed'),
(25,41,'2021-07-01','Completed'),
(25,42,'2021-07-01','Completed');

INSERT INTO question_banks (course_id, bank_name, description, created_by, created_date) VALUES
(1,'ML Unit 1 Bank','Questions on Supervised Learning',1,'2024-01-10'),
(1,'ML Unit 2 Bank','Questions on Unsupervised Learning',1,'2024-01-15'),
(1,'ML Mid Term Bank','Mid Semester Questions',1,'2024-02-01'),
(2,'DL Unit 1 Bank','Neural Networks Basics',1,'2024-01-10'),
(2,'DL Unit 2 Bank','CNN and RNN',1,'2024-01-20'),
(3,'NLP Bank 1','Text Processing and NLP Basics',1,'2024-01-12'),
(4,'CV Bank 1','Image Processing Fundamentals',1,'2024-01-14'),
(5,'DM Bank 1','Data Mining Techniques',1,'2024-01-16'),
(6,'OS Bank 1','Process Management',2,'2024-01-10'),
(6,'OS Bank 2','Memory Management',2,'2024-01-18'),
(7,'CN Bank 1','Network Layers and Protocols',2,'2024-01-10'),
(7,'CN Bank 2','Network Security Basics',2,'2024-01-22'),
(8,'DBMS Bank 1','SQL and Relational Model',2,'2024-01-10'),
(8,'DBMS Bank 2','Normalization and Transactions',2,'2024-01-25'),
(9,'SE Bank 1','SDLC and Methodologies',2,'2024-01-12'),
(10,'CD Bank 1','Lexical Analysis and Parsing',2,'2024-01-14'),
(11,'VLSI Bank 1','Logic Design',3,'2024-01-10'),
(12,'DSP Bank 1','Signals and Systems',3,'2024-01-12'),
(13,'MP Bank 1','8085 and 8086 Processors',3,'2024-01-14'),
(14,'AT Bank 1','Antenna Fundamentals',3,'2024-01-16'),
(15,'WC Bank 1','Wireless Protocols',3,'2024-01-18'),
(16,'Thermo Bank 1','Thermodynamic Laws',4,'2024-01-10'),
(17,'FM Bank 1','Fluid Properties',4,'2024-01-12'),
(18,'MP Bank 1','Manufacturing Methods',4,'2024-01-14'),
(19,'MD Bank 1','Machine Elements Design',4,'2024-01-16'),
(20,'HT Bank 1','Heat Conduction',4,'2024-01-18'),
(21,'SA Bank 1','Trusses and Frames',5,'2024-01-10'),
(22,'CT Bank 1','Concrete Mix Design',5,'2024-01-12'),
(23,'GE Bank 1','Soil Mechanics',5,'2024-01-14'),
(24,'EE Bank 1','Environmental Pollution',5,'2024-01-16'),
(25,'TE Bank 1','Traffic Engineering',5,'2024-01-18'),
(26,'CYBER Bank 1','Cyber Threats',6,'2024-01-10'),
(27,'EH Bank 1','Penetration Testing',6,'2024-01-12'),
(28,'NS Bank 1','Firewall and IDS',6,'2024-01-14'),
(29,'CRYP Bank 1','Symmetric Cryptography',6,'2024-01-16'),
(30,'CS Bank 1','Cloud Models',6,'2024-01-18'),
(31,'CT Bank 1','Kirchhoffs Laws',7,'2024-01-10'),
(32,'PS Bank 1','Power Generation',7,'2024-01-12'),
(33,'EM Bank 1','DC Machines',7,'2024-01-14'),
(34,'CS Bank 1','Open Loop Control',7,'2024-01-16'),
(35,'PE Bank 1','Rectifiers',7,'2024-01-18'),
(36,'OC Bank 1','Hydrocarbons',8,'2024-01-10'),
(37,'IC Bank 1','Periodic Table',8,'2024-01-12'),
(38,'PC Bank 1','Thermochemistry',8,'2024-01-14'),
(39,'AC Bank 1','Titration Methods',8,'2024-01-16'),
(40,'IndChem Bank 1','Industrial Processes',8,'2024-01-18'),
(41,'DS Bank 1','Arrays and Linked Lists',9,'2024-01-10'),
(42,'ALGO Bank 1','Sorting Algorithms',9,'2024-01-12'),
(43,'AI Bank 1','Search Algorithms',9,'2024-01-14'),
(44,'CA Bank 1','CPU Organization',9,'2024-01-16'),
(45,'TOC Bank 1','Automata Theory',9,'2024-01-18');

INSERT INTO questions (bank_id, question_text, question_type, difficulty_level, marks) VALUES
(1,'What is supervised learning?','MCQ','Easy',2),
(1,'Which algorithm is used for classification?','MCQ','Medium',2),
(1,'Explain overfitting in machine learning.','Descriptive','Medium',5),
(1,'What is the bias-variance tradeoff?','MCQ','Hard',3),
(2,'What is clustering?','MCQ','Easy',2),
(2,'Which algorithm is K-Means?','MCQ','Easy',2),
(2,'Explain PCA in dimensionality reduction.','Descriptive','Hard',5),
(3,'What is a neural network?','MCQ','Easy',2),
(3,'What is backpropagation?','MCQ','Medium',3),
(4,'What is a CNN?','MCQ','Medium',2),
(4,'What is an RNN used for?','MCQ','Medium',2),
(5,'What is tokenization in NLP?','MCQ','Easy',2),
(6,'What is edge detection?','MCQ','Medium',2),
(7,'What is the Apriori algorithm?','MCQ','Medium',2),
(9,'What is a process in OS?','MCQ','Easy',2),
(9,'What is deadlock?','MCQ','Medium',3),
(9,'Explain CPU scheduling algorithms.','Descriptive','Hard',5),
(10,'What is paging?','MCQ','Easy',2),
(10,'What is virtual memory?','MCQ','Medium',2),
(11,'What is the OSI model?','MCQ','Easy',2),
(11,'Explain TCP/IP protocol.','Descriptive','Medium',5),
(12,'What is encryption?','MCQ','Easy',2),
(13,'What is SQL?','MCQ','Easy',2),
(13,'Write a SELECT query with JOIN.','Descriptive','Medium',5),
(14,'What is normalization?','MCQ','Medium',2),
(14,'Explain ACID properties.','Descriptive','Hard',5),
(16,'What is lexical analysis?','MCQ','Easy',2),
(17,'What is a logic gate?','MCQ','Easy',2),
(17,'Explain CMOS technology.','Descriptive','Medium',5),
(18,'What is sampling theorem?','MCQ','Medium',2),
(22,'State the First Law of Thermodynamics.','MCQ','Easy',2),
(22,'Explain Carnot cycle.','Descriptive','Medium',5),
(23,'What is viscosity?','MCQ','Easy',2),
(26,'What is a cyber attack?','MCQ','Easy',2),
(26,'What is phishing?','MCQ','Easy',2),
(26,'Explain types of malware.','Descriptive','Medium',5),
(27,'What is penetration testing?','MCQ','Medium',2),
(29,'What is symmetric key encryption?','MCQ','Medium',2),
(32,'What is Ohm\'s Law?','MCQ','Easy',2),
(41,'What is an array?','MCQ','Easy',2),
(41,'Explain linked list vs array.','Descriptive','Medium',5),
(42,'What is bubble sort?','MCQ','Easy',2),
(42,'What is the time complexity of quicksort?','MCQ','Medium',2),
(43,'What is BFS?','MCQ','Easy',2),
(43,'Explain A* algorithm.','Descriptive','Hard',5),
(44,'What is a CPU register?','MCQ','Easy',2),
(45,'What is a finite automaton?','MCQ','Medium',2),
(45,'Explain Turing machine.','Descriptive','Hard',5),
(13,'What is a primary key?','MCQ','Easy',2),
(13,'Explain foreign key constraints.','MCQ','Medium',2);

INSERT INTO answer_options (question_id, option_text, is_correct) VALUES
(1,'Learning with labeled data',TRUE),
(1,'Learning without data',FALSE),
(1,'Learning without labels',FALSE),
(1,'Reinforcement only',FALSE),
(2,'Decision Tree',TRUE),
(2,'K-Means',FALSE),
(2,'DBSCAN',FALSE),
(2,'PCA',FALSE),
(5,'Grouping similar data points',TRUE),
(5,'Labeling data',FALSE),
(6,'K-Means',TRUE),
(6,'Linear Regression',FALSE),
(8,'A model of interconnected neurons',TRUE),
(8,'A single layer perceptron only',FALSE),
(10,'Convolutional Neural Network',TRUE),
(10,'Circular Neural Network',FALSE),
(11,'Sequential data processing',TRUE),
(11,'Image classification',FALSE),
(15,'Independent unit of program execution',TRUE),
(15,'A type of memory',FALSE),
(16,'Two processes wait for each other forever',TRUE),
(16,'A fast scheduling algorithm',FALSE),
(18,'Dividing memory into fixed-size pages',TRUE),
(18,'A type of cache',FALSE),
(19,'Memory that appears larger than physical RAM',TRUE),
(19,'Permanent storage',FALSE),
(20,'7-layer network model',TRUE),
(20,'Protocol for emailing',FALSE),
(22,'Encoding data for security',TRUE),
(22,'Compressing files',FALSE),
(23,'Structured Query Language',TRUE),
(23,'Scripting Query Language',FALSE),
(25,'Organizing data to reduce redundancy',TRUE),
(25,'Increasing data duplication',FALSE),
(27,'Breaking source code into tokens',TRUE),
(27,'Generating machine code',FALSE),
(28,'Electronic switch circuit',TRUE),
(28,'A type of transistor only',FALSE),
(30,'Minimum sampling rate to reconstruct signal',TRUE),
(30,'Rate of data transfer',FALSE),
(31,'Energy is conserved',TRUE),
(31,'Entropy always decreases',FALSE),
(33,'Resistance to flow',TRUE),
(33,'Speed of fluid',FALSE),
(34,'Unauthorized access to systems',TRUE),
(34,'System maintenance',FALSE),
(35,'Fraudulent emails to steal credentials',TRUE),
(35,'A type of firewall',FALSE),
(38,'Same key for encryption and decryption',TRUE),
(38,'Different keys for encryption and decryption',FALSE);

INSERT INTO exams (course_id, created_by, exam_title, exam_type, total_marks, pass_marks, duration_minutes, start_datetime, end_datetime, status) VALUES
(1,1,'ML Internal Test 1','Internal',50,25,60,'2024-02-10 09:00:00','2024-02-10 10:00:00','Completed'),
(1,1,'ML Internal Test 2','Internal',50,25,60,'2024-03-15 09:00:00','2024-03-15 10:00:00','Completed'),
(1,1,'ML Model Exam','Model',100,50,120,'2024-04-20 09:00:00','2024-04-20 11:00:00','Completed'),
(2,1,'DL Internal Test 1','Internal',50,25,60,'2024-02-12 09:00:00','2024-02-12 10:00:00','Completed'),
(2,1,'DL Internal Test 2','Internal',50,25,60,'2024-03-18 09:00:00','2024-03-18 10:00:00','Completed'),
(3,1,'NLP Quiz 1','Quiz',20,10,30,'2024-02-05 10:00:00','2024-02-05 10:30:00','Completed'),
(4,1,'CV Assignment Test','Assignment',30,15,45,'2024-02-08 11:00:00','2024-02-08 11:45:00','Completed'),
(5,1,'DM Internal Test','Internal',50,25,60,'2024-02-14 09:00:00','2024-02-14 10:00:00','Completed'),
(6,2,'OS Internal Test 1','Internal',50,25,60,'2024-02-10 11:00:00','2024-02-10 12:00:00','Completed'),
(6,2,'OS Internal Test 2','Internal',50,25,60,'2024-03-15 11:00:00','2024-03-15 12:00:00','Completed'),
(7,2,'CN Internal Test 1','Internal',50,25,60,'2024-02-11 09:00:00','2024-02-11 10:00:00','Completed'),
(7,2,'CN Model Exam','Model',100,50,120,'2024-04-22 09:00:00','2024-04-22 11:00:00','Completed'),
(8,2,'DBMS Internal Test 1','Internal',50,25,60,'2024-02-12 11:00:00','2024-02-12 12:00:00','Completed'),
(8,2,'DBMS Internal Test 2','Internal',50,25,60,'2024-03-20 11:00:00','2024-03-20 12:00:00','Completed'),
(9,2,'SE Quiz 1','Quiz',20,10,30,'2024-02-06 10:00:00','2024-02-06 10:30:00','Completed'),
(11,3,'VLSI Internal Test','Internal',50,25,60,'2024-02-13 09:00:00','2024-02-13 10:00:00','Completed'),
(12,3,'DSP Internal Test','Internal',50,25,60,'2024-02-14 11:00:00','2024-02-14 12:00:00','Completed'),
(13,3,'MP Internal Test 1','Internal',50,25,60,'2024-02-15 09:00:00','2024-02-15 10:00:00','Completed'),
(16,4,'Thermo Internal Test 1','Internal',50,25,60,'2024-02-16 09:00:00','2024-02-16 10:00:00','Completed'),
(17,4,'FM Internal Test 1','Internal',50,25,60,'2024-02-17 09:00:00','2024-02-17 10:00:00','Completed'),
(1,1,'ML Final Exam','Semester',100,50,180,'2024-05-10 09:00:00','2024-05-10 12:00:00','Completed'),
(2,1,'DL Final Exam','Semester',100,50,180,'2024-05-12 09:00:00','2024-05-12 12:00:00','Completed'),
(6,2,'OS Final Exam','Semester',100,50,180,'2024-05-14 09:00:00','2024-05-14 12:00:00','Completed'),
(8,2,'DBMS Final Exam','Semester',100,50,180,'2024-05-16 09:00:00','2024-05-16 12:00:00','Completed'),
(26,6,'Cyber Security Test 1','Internal',50,25,60,'2024-02-10 09:00:00','2024-02-10 10:00:00','Completed'),
(26,6,'Cyber Security Test 2','Internal',50,25,60,'2024-03-12 09:00:00','2024-03-12 10:00:00','Completed'),
(27,6,'Ethical Hacking Quiz','Quiz',20,10,30,'2024-02-20 10:00:00','2024-02-20 10:30:00','Completed'),
(28,6,'Network Security Test','Internal',50,25,60,'2024-02-22 09:00:00','2024-02-22 10:00:00','Completed'),
(41,9,'DS Internal Test 1','Internal',50,25,60,'2024-02-10 09:00:00','2024-02-10 10:00:00','Completed'),
(42,9,'Algorithms Internal Test','Internal',50,25,60,'2024-02-15 09:00:00','2024-02-15 10:00:00','Completed'),
(1,1,'ML Practice Test','Practice',50,25,60,'2024-06-01 09:00:00','2024-06-01 10:00:00','Upcoming'),
(2,1,'DL Practice Test','Practice',50,25,60,'2024-06-03 09:00:00','2024-06-03 10:00:00','Upcoming'),
(6,2,'OS Practice Test','Practice',50,25,60,'2024-06-05 09:00:00','2024-06-05 10:00:00','Upcoming'),
(8,2,'DBMS Practice Test','Practice',50,25,60,'2024-06-07 09:00:00','2024-06-07 10:00:00','Upcoming'),
(3,1,'NLP Final Exam','Semester',100,50,180,'2024-05-18 09:00:00','2024-05-18 12:00:00','Completed'),
(4,1,'CV Final Exam','Semester',100,50,180,'2024-05-20 09:00:00','2024-05-20 12:00:00','Completed'),
(11,3,'VLSI Final Exam','Semester',100,50,180,'2024-05-22 09:00:00','2024-05-22 12:00:00','Completed'),
(16,4,'Thermo Final Exam','Semester',100,50,180,'2024-05-24 09:00:00','2024-05-24 12:00:00','Completed'),
(26,6,'Cyber Security Final','Semester',100,50,180,'2024-05-26 09:00:00','2024-05-26 12:00:00','Completed'),
(41,9,'DS Final Exam','Semester',100,50,180,'2024-05-28 09:00:00','2024-05-28 12:00:00','Completed'),
(1,1,'ML Surprise Test','Surprise',30,15,40,'2024-03-01 09:00:00','2024-03-01 09:40:00','Completed'),
(6,2,'OS Surprise Test','Surprise',30,15,40,'2024-03-05 09:00:00','2024-03-05 09:40:00','Completed'),
(8,2,'DBMS Surprise Test','Surprise',30,15,40,'2024-03-07 09:00:00','2024-03-07 09:40:00','Completed'),
(26,6,'Cybersecurity Surprise Test','Surprise',30,15,40,'2024-03-10 09:00:00','2024-03-10 09:40:00','Completed'),
(2,1,'DL Surprise Test','Surprise',30,15,40,'2024-03-12 09:00:00','2024-03-12 09:40:00','Completed'),
(7,2,'CN Quiz 1','Quiz',20,10,30,'2024-02-25 10:00:00','2024-02-25 10:30:00','Completed'),
(9,2,'SE Internal Test','Internal',50,25,60,'2024-02-28 09:00:00','2024-02-28 10:00:00','Completed'),
(12,3,'DSP Final Exam','Semester',100,50,180,'2024-05-30 09:00:00','2024-05-30 12:00:00','Completed'),
(42,9,'Algorithms Final Exam','Semester',100,50,180,'2024-06-01 09:00:00','2024-06-01 12:00:00','Completed'),
(43,9,'AI Internal Test','Internal',50,25,60,'2024-02-18 09:00:00','2024-02-18 10:00:00','Completed');

INSERT INTO exam_questions (exam_id, question_id, question_order, allocated_marks) VALUES
(1,1,1,2),(1,2,2,2),(1,4,3,3),(1,5,4,2),(1,8,5,2),
(2,6,1,2),(2,7,2,5),(2,9,3,3),(2,10,4,2),(2,11,5,2),
(3,1,1,5),(3,2,2,5),(3,3,3,10),(3,4,4,5),(3,5,5,5),
(4,8,1,2),(4,9,2,3),(4,10,3,2),(4,11,4,2),(4,12,5,2),
(5,13,1,2),(5,14,2,2),(5,6,3,2),(5,7,4,5),(5,5,5,2),
(6,12,1,2),(6,15,2,2),(6,19,3,2),(6,20,4,2),(6,21,5,5),
(7,13,1,2),(7,14,2,2),(7,22,3,2),(7,23,4,5),(7,24,5,2),
(8,25,1,2),(8,26,2,5),(8,27,3,2),(8,28,4,2),(8,29,5,2),
(9,15,1,2),(9,16,2,3),(9,17,3,5),(9,18,4,2),(9,19,5,2),
(10,18,1,2),(10,19,2,2),(10,20,3,2),(10,16,4,3),(10,17,5,5);

INSERT INTO exam_attempts (exam_id, student_id, start_time, end_time, total_score, attempt_status, ip_address) VALUES
(1,1,'2024-02-10 09:00:00','2024-02-10 09:55:00',40,'Completed','192.168.1.1'),
(1,2,'2024-02-10 09:01:00','2024-02-10 09:58:00',35,'Completed','192.168.1.2'),
(1,3,'2024-02-10 09:02:00','2024-02-10 09:59:00',30,'Completed','192.168.1.3'),
(1,4,'2024-02-10 09:03:00','2024-02-10 09:57:00',25,'Completed','192.168.1.4'),
(1,5,'2024-02-10 09:04:00','2024-02-10 09:56:00',45,'Completed','192.168.1.5'),
(2,1,'2024-03-15 09:00:00','2024-03-15 09:55:00',42,'Completed','192.168.1.1'),
(2,2,'2024-03-15 09:01:00','2024-03-15 09:58:00',38,'Completed','192.168.1.2'),
(2,3,'2024-03-15 09:02:00','2024-03-15 09:59:00',32,'Completed','192.168.1.3'),
(3,1,'2024-04-20 09:00:00','2024-04-20 10:55:00',82,'Completed','192.168.1.1'),
(3,2,'2024-04-20 09:01:00','2024-04-20 10:58:00',75,'Completed','192.168.1.2'),
(4,9,'2024-02-12 09:00:00','2024-02-12 09:55:00',38,'Completed','192.168.1.9'),
(5,9,'2024-03-18 09:00:00','2024-03-18 09:58:00',40,'Completed','192.168.1.9'),
(6,1,'2024-02-05 10:00:00','2024-02-05 10:28:00',16,'Completed','192.168.1.1'),
(6,2,'2024-02-05 10:01:00','2024-02-05 10:29:00',18,'Completed','192.168.1.2'),
(9,6,'2024-02-10 11:00:00','2024-02-10 11:55:00',35,'Completed','192.168.1.6'),
(9,7,'2024-02-10 11:01:00','2024-02-10 11:57:00',28,'Completed','192.168.1.7'),
(9,8,'2024-02-10 11:02:00','2024-02-10 11:59:00',40,'Completed','192.168.1.8'),
(10,6,'2024-03-15 11:00:00','2024-03-15 11:56:00',37,'Completed','192.168.1.6'),
(13,10,'2024-02-12 11:00:00','2024-02-12 11:55:00',41,'Completed','192.168.1.10'),
(13,11,'2024-02-12 11:01:00','2024-02-12 11:57:00',33,'Completed','192.168.1.11'),
(21,1,'2024-05-10 09:00:00','2024-05-10 11:45:00',85,'Completed','192.168.1.1'),
(21,2,'2024-05-10 09:01:00','2024-05-10 11:50:00',78,'Completed','192.168.1.2'),
(21,9,'2024-05-10 09:02:00','2024-05-10 11:55:00',72,'Completed','192.168.1.9'),
(22,9,'2024-05-12 09:00:00','2024-05-12 11:50:00',80,'Completed','192.168.1.9'),
(25,1,'2024-02-10 09:00:00','2024-02-10 09:55:00',44,'Completed','192.168.1.1'),
(25,2,'2024-02-10 09:01:00','2024-02-10 09:57:00',40,'Completed','192.168.1.2'),
(29,21,'2024-02-10 09:00:00','2024-02-10 09:55:00',38,'Completed','192.168.1.21'),
(29,22,'2024-02-10 09:01:00','2024-02-10 09:58:00',42,'Completed','192.168.1.22'),
(30,23,'2024-02-15 09:00:00','2024-02-15 09:55:00',35,'Completed','192.168.1.23'),
(30,24,'2024-02-15 09:01:00','2024-02-15 09:57:00',30,'Completed','192.168.1.24'),
(1,6,'2024-02-10 09:05:00','2024-02-10 09:58:00',20,'Completed','192.168.1.6'),
(1,7,'2024-02-10 09:06:00','2024-02-10 09:59:00',22,'Completed','192.168.1.7'),
(1,8,'2024-02-10 09:07:00','2024-02-10 09:57:00',27,'Completed','192.168.1.8'),
(1,9,'2024-02-10 09:08:00','2024-02-10 09:55:00',43,'Completed','192.168.1.9'),
(1,10,'2024-02-10 09:09:00','2024-02-10 09:56:00',38,'Completed','192.168.1.10'),
(3,3,'2024-04-20 09:02:00','2024-04-20 10:50:00',68,'Completed','192.168.1.3'),
(3,4,'2024-04-20 09:03:00','2024-04-20 10:52:00',55,'Completed','192.168.1.4'),
(3,5,'2024-04-20 09:04:00','2024-04-20 10:54:00',91,'Completed','192.168.1.5'),
(21,3,'2024-05-10 09:03:00','2024-05-10 11:48:00',60,'Completed','192.168.1.3'),
(21,4,'2024-05-10 09:04:00','2024-05-10 11:52:00',52,'Completed','192.168.1.4'),
(21,5,'2024-05-10 09:05:00','2024-05-10 11:55:00',90,'Completed','192.168.1.5'),
(25,3,'2024-02-10 09:02:00','2024-02-10 09:58:00',35,'Completed','192.168.1.3'),
(25,4,'2024-02-10 09:03:00','2024-02-10 09:59:00',28,'Completed','192.168.1.4'),
(13,12,'2024-02-12 11:02:00','2024-02-12 11:58:00',45,'Completed','192.168.1.12'),
(13,13,'2024-02-12 11:03:00','2024-02-12 11:59:00',22,'Completed','192.168.1.13'),
(9,9,'2024-02-10 11:03:00','2024-02-10 11:58:00',32,'Completed','192.168.1.9'),
(2,4,'2024-03-15 09:03:00','2024-03-15 09:59:00',29,'Completed','192.168.1.4'),
(2,5,'2024-03-15 09:04:00','2024-03-15 09:58:00',48,'Completed','192.168.1.5'),
(6,3,'2024-02-05 10:02:00','2024-02-05 10:29:00',14,'Completed','192.168.1.3'),
(6,4,'2024-02-05 10:03:00','2024-02-05 10:29:00',10,'Completed','192.168.1.4');

INSERT INTO student_answers (attempt_id, question_id, selected_option_id, is_correct, marks_obtained) VALUES
(1,1,1,TRUE,2),(1,2,5,TRUE,2),(1,4,7,FALSE,0),(1,5,9,TRUE,2),(1,8,13,TRUE,2),
(2,1,1,TRUE,2),(2,2,6,FALSE,0),(2,4,8,FALSE,0),(2,5,9,TRUE,2),(2,8,14,FALSE,0),
(3,1,2,FALSE,0),(3,2,5,TRUE,2),(3,4,7,FALSE,0),(3,5,9,TRUE,2),(3,8,13,TRUE,2),
(4,1,1,TRUE,2),(4,2,5,TRUE,2),(4,4,8,FALSE,0),(4,5,10,FALSE,0),(4,8,13,TRUE,2),
(5,1,1,TRUE,2),(5,2,5,TRUE,2),(5,4,7,FALSE,0),(5,5,9,TRUE,2),(5,8,13,TRUE,2),
(6,1,1,TRUE,2),(6,2,5,TRUE,2),(6,5,9,TRUE,2),(6,8,13,TRUE,2),(6,9,15,TRUE,3),
(7,1,1,TRUE,2),(7,2,6,FALSE,0),(7,5,10,FALSE,0),(7,8,13,TRUE,2),(7,9,15,TRUE,3),
(8,1,2,FALSE,0),(8,2,5,TRUE,2),(8,5,9,TRUE,2),(8,8,13,TRUE,2),(8,9,16,FALSE,0),
(9,1,1,TRUE,2),(9,2,5,TRUE,2),(9,4,7,FALSE,0),(9,5,9,TRUE,2),(9,8,13,TRUE,2),
(10,1,1,TRUE,2),(10,2,5,TRUE,2),(10,4,8,FALSE,0),(10,5,9,TRUE,2),(10,8,14,FALSE,0);

INSERT INTO results (attempt_id, student_id, exam_id, total_score, percentage, grade, result_status, declared_date) VALUES
(1,1,1,40,80.00,'A','Pass','2024-02-12'),
(2,2,1,35,70.00,'B','Pass','2024-02-12'),
(3,3,1,30,60.00,'C','Pass','2024-02-12'),
(4,4,1,25,50.00,'D','Pass','2024-02-12'),
(5,5,1,45,90.00,'A+','Pass','2024-02-12'),
(6,1,2,42,84.00,'A','Pass','2024-03-17'),
(7,2,2,38,76.00,'B','Pass','2024-03-17'),
(8,3,2,32,64.00,'C','Pass','2024-03-17'),
(9,1,3,82,82.00,'A','Pass','2024-04-22'),
(10,2,3,75,75.00,'B','Pass','2024-04-22'),
(11,9,4,38,76.00,'B','Pass','2024-02-14'),
(12,9,5,40,80.00,'A','Pass','2024-03-20'),
(13,1,6,16,80.00,'A','Pass','2024-02-07'),
(14,2,6,18,90.00,'A+','Pass','2024-02-07'),
(15,6,9,35,70.00,'B','Pass','2024-02-12'),
(16,7,9,28,56.00,'D','Pass','2024-02-12'),
(17,8,9,40,80.00,'A','Pass','2024-02-12'),
(18,6,10,37,74.00,'B','Pass','2024-03-17'),
(19,10,13,41,82.00,'A','Pass','2024-02-14'),
(20,11,13,33,66.00,'C','Pass','2024-02-14'),
(21,1,21,85,85.00,'A','Pass','2024-05-12'),
(22,2,21,78,78.00,'B+','Pass','2024-05-12'),
(23,9,21,72,72.00,'B','Pass','2024-05-12'),
(24,9,22,80,80.00,'A','Pass','2024-05-14'),
(25,1,25,44,88.00,'A','Pass','2024-02-12'),
(26,2,25,40,80.00,'A','Pass','2024-02-12'),
(27,21,29,38,76.00,'B','Pass','2024-02-12'),
(28,22,29,42,84.00,'A','Pass','2024-02-12'),
(29,23,30,35,70.00,'B','Pass','2024-02-17'),
(30,24,30,30,60.00,'C','Pass','2024-02-17'),
(31,6,1,20,40.00,'F','Fail','2024-02-12'),
(32,7,1,22,44.00,'F','Fail','2024-02-12'),
(33,8,1,27,54.00,'D','Pass','2024-02-12'),
(34,9,1,43,86.00,'A','Pass','2024-02-12'),
(35,10,1,38,76.00,'B','Pass','2024-02-12'),
(36,3,3,68,68.00,'C','Pass','2024-04-22'),
(37,4,3,55,55.00,'D','Pass','2024-04-22'),
(38,5,3,91,91.00,'A+','Pass','2024-04-22'),
(39,3,21,60,60.00,'C','Pass','2024-05-12'),
(40,4,21,52,52.00,'D','Pass','2024-05-12'),
(41,5,21,90,90.00,'A+','Pass','2024-05-12'),
(42,3,25,35,70.00,'B','Pass','2024-02-12'),
(43,4,25,28,56.00,'D','Pass','2024-02-12'),
(44,12,13,45,90.00,'A+','Pass','2024-02-14'),
(45,13,13,22,44.00,'F','Fail','2024-02-14'),
(46,9,9,32,64.00,'C','Pass','2024-02-12'),
(47,4,2,29,58.00,'D','Pass','2024-03-17'),
(48,5,2,48,96.00,'A+','Pass','2024-03-17'),
(49,3,6,14,70.00,'B','Pass','2024-02-07'),
(50,4,6,10,50.00,'D','Pass','2024-02-07');

INSERT INTO notifications (user_id, title, message, notification_type, is_read, sent_at) VALUES
(1,'Exam Scheduled','ML Internal Test 1 on Feb 10','Exam',TRUE,'2024-02-05 10:00:00'),
(2,'Exam Scheduled','ML Internal Test 1 on Feb 10','Exam',TRUE,'2024-02-05 10:00:00'),
(1,'Result Published','ML Internal Test 1 result is out','Result',TRUE,'2024-02-12 09:00:00'),
(2,'Result Published','ML Internal Test 1 result is out','Result',TRUE,'2024-02-12 09:00:00'),
(3,'Exam Reminder','OS Internal Test tomorrow','Reminder',TRUE,'2024-02-09 18:00:00'),
(4,'Exam Reminder','OS Internal Test tomorrow','Reminder',TRUE,'2024-02-09 18:00:00'),
(1,'Certificate Issued','Certificate for ML Final Exam issued','Certificate',FALSE,'2024-05-15 10:00:00'),
(2,'Certificate Issued','Certificate for ML Final Exam issued','Certificate',FALSE,'2024-05-15 10:00:00'),
(5,'Exam Scheduled','DL Internal Test on Feb 12','Exam',TRUE,'2024-02-08 10:00:00'),
(9,'Result Published','DL Internal Test 1 result is out','Result',TRUE,'2024-02-14 09:00:00'),
(6,'Exam Scheduled','OS Internal Test 1 on Feb 10','Exam',TRUE,'2024-02-05 10:00:00'),
(7,'Low Score Alert','You scored below pass marks in OS','Alert',TRUE,'2024-02-12 10:00:00'),
(8,'Result Published','OS Internal Test 1 result is out','Result',TRUE,'2024-02-12 09:00:00'),
(10,'Exam Scheduled','DBMS Internal Test on Feb 12','Exam',TRUE,'2024-02-07 10:00:00'),
(11,'Result Published','DBMS Internal Test result is out','Result',TRUE,'2024-02-14 09:00:00'),
(1,'Exam Upcoming','ML Model Exam on Apr 20','Reminder',TRUE,'2024-04-17 10:00:00'),
(2,'Exam Upcoming','ML Model Exam on Apr 20','Reminder',TRUE,'2024-04-17 10:00:00'),
(1,'Result Published','ML Model Exam result is out','Result',TRUE,'2024-04-22 09:00:00'),
(3,'Exam Scheduled','NLP Quiz on Feb 5','Exam',TRUE,'2024-02-03 10:00:00'),
(4,'Exam Scheduled','NLP Quiz on Feb 5','Exam',TRUE,'2024-02-03 10:00:00'),
(21,'Exam Scheduled','Data Structures Test on Feb 10','Exam',TRUE,'2024-02-07 10:00:00'),
(22,'Exam Scheduled','Algorithms Test on Feb 15','Exam',TRUE,'2024-02-12 10:00:00'),
(1,'Cybersecurity Alert','Suspicious login detected','Security',TRUE,'2024-02-08 08:30:00'),
(26,'New Students','10 new students enrolled','Admin',FALSE,'2024-07-01 10:00:00'),
(27,'Exam Created','ML Internal Test 1 created','Admin',TRUE,'2024-01-30 10:00:00'),
(1,'Grade Updated','Your ML grade has been updated','Grade',FALSE,'2024-05-13 09:00:00'),
(5,'Top Scorer','Congratulations! Highest score in ML','Achievement',FALSE,'2024-04-22 10:00:00'),
(12,'Fail Alert','You failed DBMS Internal Test','Alert',TRUE,'2024-02-14 09:00:00'),
(31,'Exam Scheduled','IT Internal Test on Feb 12','Exam',FALSE,'2024-02-08 10:00:00'),
(32,'Result Published','IT result is out','Result',FALSE,'2024-02-14 10:00:00'),
(3,'Exam Reminder','ML Final Exam on May 10','Reminder',TRUE,'2024-05-07 10:00:00'),
(4,'Exam Reminder','ML Final Exam on May 10','Reminder',TRUE,'2024-05-07 10:00:00'),
(9,'Certificate Issued','DL Final Exam certificate issued','Certificate',FALSE,'2024-05-16 10:00:00'),
(6,'Result Published','Cyber Security Test 1 result','Result',TRUE,'2024-02-12 09:00:00'),
(23,'Result Published','DS Test result is out','Result',TRUE,'2024-02-17 09:00:00'),
(24,'Low Score Alert','You scored below average in Algorithms','Alert',FALSE,'2024-02-17 10:00:00'),
(1,'Exam Scheduled','ML Surprise Test on Mar 1','Exam',TRUE,'2024-02-29 09:00:00'),
(2,'Exam Scheduled','ML Surprise Test on Mar 1','Exam',TRUE,'2024-02-29 09:00:00'),
(26,'Exam Report','ML Internal Test 1 report available','Report',FALSE,'2024-02-13 10:00:00'),
(27,'Exam Report','CN Internal Test 1 report available','Report',FALSE,'2024-02-13 10:00:00'),
(13,'Exam Scheduled','DBMS Test on Feb 12','Exam',TRUE,'2024-02-08 10:00:00'),
(14,'Result Published','DBMS Test result is out','Result',TRUE,'2024-02-14 09:00:00'),
(15,'Exam Reminder','OS Test tomorrow','Reminder',TRUE,'2024-02-09 18:00:00'),
(16,'Low Score Alert','Scored below pass in OS','Alert',FALSE,'2024-02-12 10:00:00'),
(17,'Result Published','Thermo Test result is out','Result',FALSE,'2024-02-18 09:00:00'),
(18,'Certificate Issued','Cybersecurity Final certificate','Certificate',FALSE,'2024-05-28 10:00:00'),
(19,'Exam Scheduled','VLSI Test on Feb 13','Exam',TRUE,'2024-02-10 10:00:00'),
(20,'Exam Reminder','DSP Test tomorrow','Reminder',FALSE,'2024-02-13 10:00:00'),
(25,'Top Scorer','Highest score in DS exam','Achievement',FALSE,'2024-02-17 10:00:00'),
(50,'System Update','Platform updated to v2.0','System',FALSE,'2024-01-01 08:00:00');

INSERT INTO login_logs (user_id, login_time, logout_time, ip_address, login_status) VALUES
(1,'2024-02-10 08:50:00','2024-02-10 10:10:00','192.168.1.1','Success'),
(2,'2024-02-10 08:55:00','2024-02-10 10:05:00','192.168.1.2','Success'),
(3,'2024-02-10 08:58:00','2024-02-10 12:30:00','192.168.1.3','Success'),
(4,'2024-02-10 09:00:00','2024-02-10 12:00:00','192.168.1.4','Success'),
(5,'2024-02-10 08:45:00','2024-02-10 11:00:00','192.168.1.5','Success'),
(6,'2024-02-10 10:55:00','2024-02-10 12:10:00','192.168.1.6','Success'),
(7,'2024-02-10 10:58:00','2024-02-10 12:05:00','192.168.1.7','Success'),
(8,'2024-02-10 10:50:00','2024-02-10 12:00:00','192.168.1.8','Success'),
(9,'2024-02-12 08:55:00','2024-02-12 10:10:00','192.168.1.9','Success'),
(10,'2024-02-12 10:55:00','2024-02-12 12:10:00','192.168.1.10','Success'),
(1,'2024-02-05 09:55:00','2024-02-05 10:40:00','192.168.1.1','Success'),
(2,'2024-02-05 09:58:00','2024-02-05 10:38:00','192.168.1.2','Success'),
(3,'2024-02-05 09:57:00','2024-02-05 10:35:00','192.168.1.3','Success'),
(4,'2024-02-05 09:59:00','2024-02-05 10:35:00','192.168.1.4','Success'),
(11,'2024-02-12 10:58:00','2024-02-12 12:08:00','192.168.1.11','Success'),
(12,'2024-02-12 10:55:00','2024-02-12 12:05:00','192.168.1.12','Success'),
(13,'2024-02-12 10:50:00','2024-02-12 12:00:00','192.168.1.13','Success'),
(21,'2024-02-10 08:55:00','2024-02-10 10:05:00','192.168.1.21','Success'),
(22,'2024-02-10 08:58:00','2024-02-10 10:08:00','192.168.1.22','Success'),
(23,'2024-02-15 08:55:00','2024-02-15 10:05:00','192.168.1.23','Success'),
(24,'2024-02-15 08:58:00','2024-02-15 10:07:00','192.168.1.24','Success'),
(25,'2024-02-15 08:53:00','2024-02-15 10:03:00','192.168.1.25','Success'),
(1,'2024-04-20 08:50:00','2024-04-20 12:05:00','192.168.1.1','Success'),
(2,'2024-04-20 08:55:00','2024-04-20 12:02:00','192.168.1.2','Success'),
(3,'2024-04-20 08:58:00','2024-04-20 11:58:00','192.168.1.3','Success'),
(4,'2024-04-20 09:00:00','2024-04-20 12:00:00','192.168.1.4','Success'),
(5,'2024-04-20 08:47:00','2024-04-20 12:03:00','192.168.1.5','Success'),
(1,'2024-05-10 08:50:00','2024-05-10 12:05:00','192.168.1.1','Success'),
(2,'2024-05-10 08:53:00','2024-05-10 12:02:00','192.168.1.2','Success'),
(9,'2024-05-10 08:58:00','2024-05-10 12:00:00','192.168.1.9','Success'),
(26,'2024-02-01 08:00:00','2024-02-01 17:00:00','192.168.10.1','Success'),
(27,'2024-02-01 08:05:00','2024-02-01 17:05:00','192.168.10.2','Success'),
(28,'2024-02-01 08:10:00','2024-02-01 17:10:00','192.168.10.3','Success'),
(29,'2024-02-01 08:15:00','2024-02-01 17:15:00','192.168.10.4','Success'),
(30,'2024-02-01 08:20:00','2024-02-01 17:20:00','192.168.10.5','Success'),
(6,'2024-02-10 08:00:00','2024-02-10 08:30:00','10.0.0.1','Failed'),
(7,'2024-02-10 08:05:00','2024-02-10 08:10:00','10.0.0.2','Failed'),
(50,'2024-02-01 07:55:00','2024-02-01 18:00:00','192.168.10.10','Success'),
(14,'2024-02-12 10:57:00','2024-02-12 12:10:00','192.168.1.14','Success'),
(15,'2024-02-10 10:55:00','2024-02-10 12:05:00','192.168.1.15','Success'),
(16,'2024-02-10 10:53:00','2024-02-10 12:00:00','192.168.1.16','Success'),
(17,'2024-02-10 10:58:00','2024-02-10 12:08:00','192.168.1.17','Success'),
(18,'2024-02-10 10:50:00','2024-02-10 12:00:00','192.168.1.18','Success'),
(19,'2024-02-13 08:55:00','2024-02-13 10:05:00','192.168.1.19','Success'),
(20,'2024-02-14 10:55:00','2024-02-14 12:05:00','192.168.1.20','Success'),
(31,'2024-02-10 08:55:00','2024-02-10 10:10:00','192.168.2.1','Success'),
(32,'2024-02-10 08:53:00','2024-02-10 10:05:00','192.168.2.2','Success'),
(33,'2024-02-15 08:58:00','2024-02-15 10:08:00','192.168.2.3','Success'),
(8,'2024-02-10 07:50:00','2024-02-10 07:55:00','10.0.0.3','Failed'),
(10,'2024-02-12 10:52:00','2024-02-12 12:10:00','192.168.1.10','Success');

INSERT INTO proctoring_logs (attempt_id, event_type, event_time, severity, remarks) VALUES
(1,'Tab Switch Detected','2024-02-10 09:15:00','Low','Student switched tab once'),
(2,'Copy Paste Detected','2024-02-10 09:20:00','High','Ctrl+C detected'),
(3,'Window Minimized','2024-02-10 09:30:00','Medium','Window minimized during exam'),
(4,'Idle Timeout Warning','2024-02-10 09:40:00','Low','No activity for 5 min'),
(5,'Right Click Blocked','2024-02-10 09:10:00','Low','Right click attempted'),
(6,'Multiple Faces Detected','2024-03-15 09:25:00','High','Camera detected 2 faces'),
(7,'Tab Switch Detected','2024-03-15 09:15:00','Low','Tab switched once'),
(8,'Copy Paste Detected','2024-03-15 09:20:00','High','Paste action detected'),
(9,'Exam Started','2024-04-20 09:00:00','Info','Student started exam'),
(10,'Exam Completed','2024-04-20 10:55:00','Info','Student submitted on time'),
(11,'Keyboard Shortcut Blocked','2024-02-12 09:10:00','Low','Alt+Tab blocked'),
(12,'Tab Switch Detected','2024-03-18 09:15:00','Low','Brief tab switch'),
(13,'Exam Started','2024-02-05 10:00:00','Info','Quiz started'),
(14,'Exam Completed','2024-02-05 10:28:00','Info','Quiz submitted'),
(15,'No Face Detected','2024-02-10 11:10:00','High','Student moved away from camera'),
(16,'Window Minimized','2024-02-10 11:20:00','Medium','Window minimized'),
(17,'Exam Completed','2024-02-10 11:59:00','Info','Exam submitted on time'),
(18,'Tab Switch Detected','2024-03-15 11:10:00','Low','Switched once'),
(19,'Exam Started','2024-02-12 11:00:00','Info','DBMS exam started'),
(20,'Idle Timeout Warning','2024-02-12 11:30:00','Low','Idle for 4 min'),
(21,'Exam Started','2024-05-10 09:00:00','Info','Final exam started'),
(22,'Exam Completed','2024-05-10 11:50:00','Info','Submitted before time'),
(23,'Tab Switch Detected','2024-05-10 09:45:00','Low','Brief tab switch'),
(24,'Exam Completed','2024-05-12 11:50:00','Info','DL exam submitted'),
(25,'Exam Started','2024-02-10 09:00:00','Info','Cyber exam started'),
(26,'Right Click Blocked','2024-02-10 09:20:00','Low','Attempt to right click'),
(27,'Exam Started','2024-02-10 09:00:00','Info','DS test started'),
(28,'Exam Completed','2024-02-10 09:55:00','Info','DS submitted on time'),
(29,'Copy Paste Detected','2024-02-15 09:20:00','High','Paste detected in answer'),
(30,'Tab Switch Detected','2024-02-15 09:30:00','Low','Tab briefly switched'),
(31,'No Face Detected','2024-02-10 09:25:00','High','Camera obstructed'),
(32,'Window Minimized','2024-02-10 09:28:00','Medium','Minimized briefly'),
(33,'Exam Completed','2024-02-10 09:57:00','Info','Submitted on time'),
(34,'Exam Started','2024-02-10 09:08:00','Info','Exam started'),
(35,'Exam Completed','2024-02-10 09:56:00','Info','Submitted'),
(36,'Keyboard Shortcut Blocked','2024-04-20 09:20:00','Low','Print Screen blocked'),
(37,'Idle Timeout Warning','2024-04-20 09:50:00','Low','Idle briefly'),
(38,'Exam Completed','2024-04-20 10:54:00','Info','Submitted early'),
(39,'Tab Switch Detected','2024-05-10 09:30:00','Low','One tab switch'),
(40,'No Face Detected','2024-05-10 09:50:00','Medium','Face briefly off camera'),
(41,'Exam Completed','2024-05-10 11:55:00','Info','Submitted on time'),
(42,'Right Click Blocked','2024-02-10 09:15:00','Low','Right click blocked'),
(43,'Window Minimized','2024-02-10 09:22:00','Medium','Minimized during test'),
(44,'Exam Completed','2024-02-12 11:58:00','Info','DBMS submitted'),
(45,'Multiple Faces Detected','2024-02-12 11:30:00','High','Two faces visible'),
(46,'Tab Switch Detected','2024-02-10 11:20:00','Low','Brief switch'),
(47,'Exam Completed','2024-03-15 09:59:00','Info','Submitted on time'),
(48,'Exam Started','2024-03-15 09:04:00','Info','DL test started'),
(49,'Right Click Blocked','2024-02-05 10:10:00','Low','Attempted right click'),
(50,'Idle Timeout Warning','2024-02-05 10:20:00','Low','Idle for 3 min');

INSERT INTO certificates (student_id, exam_id, result_id, certificate_number, issued_date, certificate_status) VALUES
(1,21,21,'CERT-2024-ML-001','2024-05-15','Issued'),
(2,21,22,'CERT-2024-ML-002','2024-05-15','Issued'),
(9,21,23,'CERT-2024-ML-003','2024-05-15','Issued'),
(9,22,24,'CERT-2024-DL-001','2024-05-16','Issued'),
(1,25,25,'CERT-2024-CYB-001','2024-02-15','Issued'),
(2,25,26,'CERT-2024-CYB-002','2024-02-15','Issued'),
(3,1,3,'CERT-2024-ML-INT-001','2024-02-15','Issued'),
(4,1,4,'CERT-2024-ML-INT-002','2024-02-15','Issued'),
(5,1,5,'CERT-2024-ML-INT-003','2024-02-15','Issued'),
(1,1,1,'CERT-2024-ML-INT-004','2024-02-15','Issued'),
(2,1,2,'CERT-2024-ML-INT-005','2024-02-15','Issued'),
(5,3,38,'CERT-2024-ML-MDL-001','2024-04-25','Issued'),
(1,3,9,'CERT-2024-ML-MDL-002','2024-04-25','Issued'),
(2,3,10,'CERT-2024-ML-MDL-003','2024-04-25','Issued'),
(3,3,36,'CERT-2024-ML-MDL-004','2024-04-25','Issued'),
(21,29,27,'CERT-2024-DS-001','2024-02-20','Issued'),
(22,29,28,'CERT-2024-DS-002','2024-02-20','Issued'),
(23,30,29,'CERT-2024-ALGO-001','2024-02-20','Issued'),
(24,30,30,'CERT-2024-ALGO-002','2024-02-20','Issued'),
(1,2,6,'CERT-2024-DL-INT-001','2024-03-20','Issued'),
(2,2,7,'CERT-2024-DL-INT-002','2024-03-20','Issued'),
(3,2,8,'CERT-2024-DL-INT-003','2024-03-20','Issued'),
(9,4,11,'CERT-2024-DLTEST-001','2024-02-18','Issued'),
(9,5,12,'CERT-2024-DLTEST-002','2024-03-22','Issued'),
(1,6,13,'CERT-2024-NLP-001','2024-02-10','Issued'),
(2,6,14,'CERT-2024-NLP-002','2024-02-10','Issued'),
(6,9,15,'CERT-2024-OS-001','2024-02-15','Issued'),
(8,9,17,'CERT-2024-OS-002','2024-02-15','Issued'),
(6,10,18,'CERT-2024-OS-003','2024-03-20','Issued'),
(10,13,19,'CERT-2024-DBMS-001','2024-02-18','Issued'),
(11,13,20,'CERT-2024-DBMS-002','2024-02-18','Issued'),
(12,13,44,'CERT-2024-DBMS-003','2024-02-18','Issued'),
(5,21,41,'CERT-2024-ML-FIN-001','2024-05-15','Issued'),
(3,21,39,'CERT-2024-ML-FIN-002','2024-05-15','Issued'),
(4,21,40,'CERT-2024-ML-FIN-003','2024-05-15','Issued'),
(4,2,47,'CERT-2024-DL-004','2024-03-20','Issued'),
(5,2,48,'CERT-2024-DL-005','2024-03-20','Issued'),
(3,25,42,'CERT-2024-CYB-003','2024-02-15','Issued'),
(9,9,46,'CERT-2024-OS-004','2024-02-15','Issued'),
(6,2,7,'CERT-2024-DL-006','2024-03-20','Issued'),
(1,25,25,'CERT-2024-CYB-004','2024-02-15','Duplicate'),
(10,1,35,'CERT-2024-ML-INT-006','2024-02-15','Issued'),
(9,1,34,'CERT-2024-ML-INT-007','2024-02-15','Issued'),
(8,1,33,'CERT-2024-ML-INT-008','2024-02-15','Issued'),
(3,6,49,'CERT-2024-NLP-003','2024-02-10','Issued'),
(4,6,50,'CERT-2024-NLP-004','2024-02-10','Issued'),
(23,29,27,'CERT-2024-DS-003','2024-02-20','Pending'),
(22,30,28,'CERT-2024-ALGO-003','2024-02-20','Pending'),
(25,30,29,'CERT-2024-ALGO-004','2024-02-20','Pending'),
(1,22,21,'CERT-2024-DL-FIN-001','2024-05-16','Issued');

INSERT INTO feedback (student_id, exam_id, rating, comments, submitted_at) VALUES
(1,1,4,'Good exam, questions were relevant','2024-02-10 10:05:00'),
(2,1,3,'Some questions were unclear','2024-02-10 10:08:00'),
(3,1,5,'Excellent exam experience','2024-02-10 10:02:00'),
(4,1,2,'Too many hard questions','2024-02-10 10:10:00'),
(5,1,5,'Perfect difficulty level','2024-02-10 10:06:00'),
(1,2,4,'Well structured questions','2024-03-15 10:00:00'),
(2,2,3,'Some MCQs were ambiguous','2024-03-15 10:05:00'),
(3,2,4,'Good variety of questions','2024-03-15 10:03:00'),
(9,4,5,'DL test was very well made','2024-02-12 10:00:00'),
(9,5,4,'Good coverage of topics','2024-03-18 10:00:00'),
(1,3,5,'Model exam was comprehensive','2024-04-20 11:00:00'),
(2,3,4,'Good questions overall','2024-04-20 11:05:00'),
(3,3,3,'Time was insufficient','2024-04-20 11:03:00'),
(4,3,4,'Nice exam format','2024-04-20 11:07:00'),
(5,3,5,'Excellent exam','2024-04-20 11:02:00'),
(6,9,4,'OS questions were good','2024-02-10 12:05:00'),
(7,9,2,'Exam was too tough','2024-02-10 12:08:00'),
(8,9,5,'Well balanced exam','2024-02-10 12:02:00'),
(6,10,4,'Good revision questions','2024-03-15 12:00:00'),
(10,13,5,'DBMS exam was excellent','2024-02-12 12:05:00'),
(11,13,3,'Some questions were vague','2024-02-12 12:08:00'),
(12,13,4,'Well prepared exam','2024-02-12 12:03:00'),
(1,21,5,'Excellent final exam','2024-05-10 12:10:00'),
(2,21,4,'Good question coverage','2024-05-10 12:12:00'),
(3,21,3,'Difficult but fair','2024-05-10 12:15:00'),
(4,21,4,'Well structured','2024-05-10 12:11:00'),
(5,21,5,'Best exam of semester','2024-05-10 12:08:00'),
(9,21,4,'Good exam','2024-05-10 12:13:00'),
(9,22,5,'DL final was great','2024-05-12 12:10:00'),
(1,25,5,'Cybersecurity test was good','2024-02-10 10:00:00'),
(2,25,4,'Well covered topics','2024-02-10 10:05:00'),
(3,25,3,'Some tricky questions','2024-02-10 10:07:00'),
(21,29,4,'DS test was fair','2024-02-10 10:00:00'),
(22,29,5,'Excellent DS exam','2024-02-10 10:02:00'),
(23,30,4,'Algorithms exam was good','2024-02-15 10:00:00'),
(24,30,3,'Some questions were hard','2024-02-15 10:05:00'),
(25,30,4,'Good exam','2024-02-15 10:03:00'),
(1,6,5,'NLP quiz was well made','2024-02-05 10:35:00'),
(2,6,4,'Good NLP quiz','2024-02-05 10:37:00'),
(3,6,3,'Some questions were unclear','2024-02-05 10:36:00'),
(9,9,4,'OS test was comprehensive','2024-02-10 12:05:00'),
(4,2,3,'DL test was okay','2024-03-15 10:05:00'),
(5,2,5,'Excellent DL test','2024-03-15 10:03:00'),
(13,13,1,'Exam was very difficult','2024-02-12 12:10:00'),
(14,13,3,'Average exam experience','2024-02-12 12:05:00'),
(10,1,4,'Good ML test','2024-02-10 10:00:00'),
(8,1,3,'Some questions were repetitive','2024-02-10 10:08:00'),
(3,2,4,'DL internal was good','2024-03-15 10:06:00'),
(4,3,2,'Model exam was too long','2024-04-20 11:10:00'),
(6,25,4,'Cybersecurity test was useful','2024-02-10 10:05:00');

SELECT * FROM students LIMIT5;

SELECT exam_title, total_marks From exams LIMIT 10;

SELECT * FROM students LIMIT 5 OFFSET 5;

SELECT exam_title, status FROM exams LIMIT 10 OFFSET 10;

SELECT full_name, email 
FROM users WHERE is_active = TRUE;

SELECT exam_title, total_marks 
FROM exams WHERE status = 'completed';

SELECT COUNT(*) AS total_students
 FROM students;

SELECT COUNT(*) AS completed_exams FROM exams WHERE status= 'completed';

SELECT gender, COUNT(*) AS total FROM students GROUP BY gender;

SELECT semester, count(*) AS total_courses FROM courses GROUP BY semester;

SELECT full_name FROM users ORDER BY full_name ASC;

SELECT exam_title, total_marks FROM exams ORDER BY total_marks DESC;

SELECT AVG(total_score) AS average_score FROM exam_attempts;

SELECT MAX(total_score) AS highest_score, MIN(total_score) AS lowest_score FROM exam_attempts;


SELECT s.roll_number, u.full_name, d.department_name
FROM students s
JOIN users u ON s.user_id = u.user_id
JOIN departments d ON s.department_id = d.department_id;

SELECT d.department_name, COUNT(s.student_id) AS total_students
FROM departments d
JOIN students s ON d.department_id = s.department_id
GROUP BY d.department_name;

SELECT e.exam_title, e.exam_type, e.start_datetime, e.total_marks
FROM exams e
JOIN courses c ON e.course_id = c.course_id
WHERE c.course_name = 'Machine Learning';

SELECT u.full_name, e.exam_title, r.total_score, r.result_status
FROM results r
JOIN students s ON r.student_id = s.student_id
JOIN users u ON s.user_id = u.user_id
JOIN exams e ON r.exam_id = e.exam_id
WHERE r.result_status = 'Fail';

SELECT u.full_name, e.exam_title, r.total_score, r.percentage, r.grade
FROM results r
JOIN students s ON r.student_id = s.student_id
JOIN users u ON s.user_id = u.user_id
JOIN exams e ON r.exam_id = e.exam_id
ORDER BY r.percentage DESC
LIMIT 5;

SELECT u.full_name, COUNT(*) AS failed_logins
FROM login_logs l
JOIN users u ON l.user_id = u.user_id
WHERE l.login_status = 'Failed'
GROUP BY u.full_name;

SELECT p.event_type, p.event_time, p.remarks, u.full_name
FROM proctoring_logs p
JOIN exam_attempts a ON p.attempt_id = a.attempt_id
JOIN students s ON a.student_id = s.student_id
JOIN users u ON s.user_id = u.user_id
WHERE p.severity = 'High';

SELECT e.exam_title, AVG(r.total_score) AS avg_score, MAX(r.total_score) AS highest, MIN(r.total_score) AS lowest
FROM results r
JOIN exams e ON r.exam_id = e.exam_id
GROUP BY e.exam_title;

SELECT u.full_name, e.exam_title, r.total_score,
       RANK() OVER (PARTITION BY r.exam_id ORDER BY r.total_score DESC) AS rank_no
FROM results r
JOIN students s ON r.student_id = s.student_id
JOIN users u ON s.user_id = u.user_id
JOIN exams e ON r.exam_id = e.exam_id;

SELECT u.full_name, e.exam_title, r.total_score,
       SUM(r.total_score) OVER (PARTITION BY r.student_id ORDER BY r.result_id) AS running_total
FROM results r
JOIN students s ON r.student_id = s.student_id
JOIN users u ON s.user_id = u.user_id
JOIN exams e ON r.exam_id = e.exam_id;

SELECT u.full_name, n.title, n.notification_type, n.sent_at
FROM notifications n
JOIN users u ON n.user_id = u.user_id
WHERE n.is_read = FALSE;

SELECT e.exam_title, COUNT(c.certificate_id) AS total_certificates
FROM certificates c
JOIN exams e ON c.exam_id = e.exam_id
GROUP BY e.exam_title;

SELECT e.exam_title, AVG(f.rating) AS avg_rating, COUNT(f.feedback_id) AS total_feedback
FROM feedback f
JOIN exams e ON f.exam_id = e.exam_id
GROUP BY e.exam_title
ORDER BY avg_rating DESC;

SELECT u.full_name, r.total_score,
       LAG(r.total_score) OVER (PARTITION BY r.student_id ORDER BY r.result_id) AS prev_score,
       LEAD(r.total_score) OVER (PARTITION BY r.student_id ORDER BY r.result_id) AS next_score
FROM results r
JOIN students s ON r.student_id = s.student_id
JOIN users u ON s.user_id = u.user_id;

SELECT u.full_name, r.percentage,
       DENSE_RANK() OVER (ORDER BY r.percentage DESC) AS dense_rank_no
FROM results r
JOIN students s ON r.student_id = s.student_id
JOIN users u ON s.user_id = u.user_id;

CREATE INDEX idx_exam_attempt_student ON exam_attempts(student_id);

CREATE VIEW student_result_summary AS
SELECT u.full_name, s.roll_number, e.exam_title,
       r.total_score, r.percentage, r.grade, r.result_status
FROM results r
JOIN students s ON r.student_id = s.student_id
JOIN users u ON s.user_id = u.user_id
JOIN exams e ON r.exam_id = e.exam_id;

SELECT * FROM student_result_summary;

CREATE VIEW exam_overview AS
SELECT e.exam_title, c.course_name, e.exam_type,
       e.total_marks, e.duration_minutes, e.status
FROM exams e
JOIN courses c ON e.course_id = c.course_id;

SELECT * FROM exam_overview WHERE status = 'Completed';

SELECT * FROM student_result_summary
WHERE grade IN ('A+', 'A')
ORDER BY percentage DESC;

SELECT c.course_name, COUNT(sc.student_id) AS enrolled_students
FROM student_courses sc
JOIN courses c ON sc.course_id = c.course_id
GROUP BY c.course_name
ORDER BY enrolled_students DESC;

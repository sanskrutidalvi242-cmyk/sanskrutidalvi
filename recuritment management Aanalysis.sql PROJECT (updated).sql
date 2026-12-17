CREATE DATABASE Recuritment_Mangement_System;
use Recuritment_Mangement_System;

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50)
);

SELECT*
from Departments;

INSERT INTO Departments VALUES
(1,'HR'),
(2,'IT'),
(3,'Finance'),
(4,'Marketing'),
(5,'Sales');


CREATE TABLE Candidates (
    CandidateID INT PRIMARY KEY,
    CandidateName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    Qualification VARCHAR(50),
    Experience INT
);

INSERT INTO Candidates
(CandidateID, CandidateName, Email, Phone, Qualification, Experience)
VALUES
(1,'Aarav Sharma','aarav1@gmail.com','9000000001','MBA HR',2),
(2,'Diya Patel','diya2@gmail.com','9000000002','B.Tech',3),
(3,'Rohan Verma','rohan3@gmail.com','9000000003','B.Com',1),
(4,'Sneha Joshi','sneha4@gmail.com','9000000004','MBA Marketing',4),
(5,'Aditya Singh','aditya5@gmail.com','9000000005','BBA',2),
(6,'Priya Mehta','priya6@gmail.com','9000000006','M.Com',5),
(7,'Rahul Gupta','rahul7@gmail.com','9000000007','B.Tech',3),
(8,'Neha Kapoor','neha8@gmail.com','9000000008','MBA Finance',4),
(9,'Vikas Yadav','vikas9@gmail.com','9000000009','B.Sc IT',2),
(10,'Anjali Nair','anjali10@gmail.com','9000000010','BCA',1),
(11,'Karan Shah','karan11@gmail.com','9000000011','MBA HR',5),
(12,'Meera Iyer','meera12@gmail.com','9000000012','B.Com',2),
(13,'Arjun Rao','arjun13@gmail.com','9000000013','B.Tech',3),
(14,'Pooja Kulkarni','pooja14@gmail.com','9000000014','MBA Finance',4),
(15,'Sahil Jain','sahil15@gmail.com','9000000015','BBA',1),
(16,'Nisha Desai','nisha16@gmail.com','9000000016','MBA HR',2),
(17,'Yash Patil','yash17@gmail.com','9000000017','BCA',3),
(18,'Kavya Reddy','kavya18@gmail.com','9000000018','B.Sc IT',1),
(19,'Aman Malhotra','aman19@gmail.com','9000000019','MBA Marketing',4),
(20,'Isha Sharma','isha20@gmail.com','9000000020','B.Com',2),
(21,'Ritika Singh','ritika21@gmail.com','9000000021','MBA HR',5),
(22,'Mohit Kumar','mohit22@gmail.com','9000000022','B.Tech',2),
(23,'Tanvi Joshi','tanvi23@gmail.com','9000000023','M.Com',3),
(24,'Dev Patel','dev24@gmail.com','9000000024','BBA',1),
(25,'Simran Kaur','simran25@gmail.com','9000000025','MBA Finance',4),
(26,'Akash Gupta','akash26@gmail.com','9000000026','BCA',2),
(27,'Riya Shah','riya27@gmail.com','9000000027','MBA HR',3),
(28,'Harsh Verma','harsh28@gmail.com','9000000028','B.Tech',1),
(29,'Muskan Jain','muskan29@gmail.com','9000000029','MBA Marketing',5),
(30,'Nikhil Patil','nikhil30@gmail.com','9000000030','B.Sc IT',2),
(31,'Aditi Rao','aditi31@gmail.com','9000000031','MBA HR',3),
(32,'Varun Nair','varun32@gmail.com','9000000032','B.Com',1),
(33,'Khushi Mehta','khushi33@gmail.com','9000000033','MBA Finance',2),
(34,'Manav Kapoor','manav34@gmail.com','9000000034','B.Tech',4),
(35,'Ruchi Sharma','ruchi35@gmail.com','9000000035','BBA',2),
(36,'Gaurav Singh','gaurav36@gmail.com','9000000036','MBA Marketing',5),
(37,'Payal Patel','payal37@gmail.com','9000000037','BCA',1),
(38,'Deepak Joshi','deepak38@gmail.com','9000000038','MBA HR',3),
(39,'Komal Verma','komal39@gmail.com','9000000039','M.Com',2),
(40,'Saurabh Jain','saurabh40@gmail.com','9000000040','B.Tech',4),
(41,'Shreya Kulkarni','shreya41@gmail.com','9000000041','MBA Finance',3),
(42,'Ritesh Shah','ritesh42@gmail.com','9000000042','B.Com',2),
(43,'Pallavi Desai','pallavi43@gmail.com','9000000043','MBA HR',1),
(44,'Abhishek Gupta','abhishek44@gmail.com','9000000044','BCA',5),
(45,'Nidhi Rao','nidhi45@gmail.com','9000000045','MBA Marketing',4),
(46,'Ankit Yadav','ankit46@gmail.com','9000000046','B.Tech',2),
(47,'Sakshi Patil','sakshi47@gmail.com','9000000047','MBA Finance',3),
(48,'Rohan Kulkarni','rohan48@gmail.com','9000000048','BBA',1),
(49,'Mansi Sharma','mansi49@gmail.com','9000000049','MBA HR',4),
(50,'Tushar Verma','tushar50@gmail.com','9000000050','B.Sc IT',2),
(51,'Aisha Khan','aisha51@gmail.com','9000000051','MBA HR',2),
(52,'Rajat Sharma','rajat52@gmail.com','9000000052','B.Tech',4),
(53,'Nikita Shah','nikita53@gmail.com','9000000053','B.Com',3),
(54,'Hemant Joshi','hemant54@gmail.com','9000000054','MBA Finance',5),
(55,'Divya Patel','divya55@gmail.com','9000000055','BCA',1),
(56,'Parth Mehta','parth56@gmail.com','9000000056','MBA Marketing',2),
(57,'Ishita Singh','ishita57@gmail.com','9000000057','BBA',3),
(58,'Rakesh Kumar','rakesh58@gmail.com','9000000058','M.Com',4),
(59,'Bhavna Nair','bhavna59@gmail.com','9000000059','MBA HR',2),
(60,'Nitin Gupta','nitin60@gmail.com','9000000060','B.Tech',5),
(61,'Aarohi Patil','aarohi61@gmail.com','9000000061','MBA Finance',1),
(62,'Siddharth Rao','siddharth62@gmail.com','9000000062','B.Sc IT',2),
(63,'Poonam Jain','poonam63@gmail.com','9000000063','MBA Marketing',4),
(64,'Harshita Kapoor','harshita64@gmail.com','9000000064','B.Com',3),
(65,'Rohit Verma','rohit65@gmail.com','9000000065','B.Tech',2),
(66,'Ananya Sharma','ananya66@gmail.com','9000000066','MBA HR',5),
(67,'Kunal Shah','kunal67@gmail.com','9000000067','BCA',1),
(68,'Prachi Joshi','prachi68@gmail.com','9000000068','MBA Finance',2),
(69,'Aryan Patel','aryan69@gmail.com','9000000069','BBA',3),
(70,'Sanya Mehta','sanya70@gmail.com','9000000070','MBA Marketing',4),
(71,'Omkar Kulkarni','omkar71@gmail.com','9000000071','B.Tech',2),
(72,'Rupal Desai','rupal72@gmail.com','9000000072','MBA HR',3),
(73,'Chetan Gupta','chetan73@gmail.com','9000000073','M.Com',5),
(74,'Tanisha Nair','tanisha74@gmail.com','9000000074','BCA',1),
(75,'Viraj Shah','viraj75@gmail.com','9000000075','MBA Finance',4),
(76,'Rhea Kapoor','rhea76@gmail.com','9000000076','B.Sc IT',2),
(77,'Kishore Singh','kishore77@gmail.com','9000000077','MBA HR',3),
(78,'Palak Jain','palak78@gmail.com','9000000078','B.Com',2),
(79,'Sumit Verma','sumit79@gmail.com','9000000079','B.Tech',5),
(80,'Nandini Rao','nandini80@gmail.com','9000000080','MBA Marketing',4),
(81,'Lakshay Sharma','lakshay81@gmail.com','9000000081','MBA HR',2),
(82,'Ira Patel','ira82@gmail.com','9000000082','BCA',1),
(83,'Raghav Gupta','raghav83@gmail.com','9000000083','MBA Finance',3),
(84,'Vidhi Mehta','vidhi84@gmail.com','9000000084','BBA',2),
(85,'Yuvraj Singh','yuvraj85@gmail.com','9000000085','B.Tech',5),
(86,'Sonal Joshi','sonal86@gmail.com','9000000086','MBA Marketing',4),
(87,'Dhruv Shah','dhruv87@gmail.com','9000000087','B.Sc IT',2),
(88,'Preeti Kulkarni','preeti88@gmail.com','9000000088','MBA HR',3),
(89,'Ajay Verma','ajay89@gmail.com','9000000089','B.Com',1),
(90,'Shruti Nair','shruti90@gmail.com','9000000090','MBA Finance',4),
(91,'Vivek Kumar','vivek91@gmail.com','9000000091','B.Tech',3),
(92,'Rashi Jain','rashi92@gmail.com','9000000092','MBA HR',2),
(93,'Mayank Patel','mayank93@gmail.com','9000000093','BCA',5),
(94,'Kritika Singh','kritika94@gmail.com','9000000094','MBA Marketing',1),
(95,'Ashwin Rao','ashwin95@gmail.com','9000000095','BBA',2),
(96,'Monika Gupta','monika96@gmail.com','9000000096','MBA Finance',3),
(97,'Tarun Sharma','tarun97@gmail.com','9000000097','B.Tech',4),
(98,'Srishti Kapoor','srishti98@gmail.com','9000000098','M.Com',2),
(99,'Naveen Joshi','naveen99@gmail.com','9000000099','MBA HR',1),
(100,'Anushka Mehta','anushka100@gmail.com','9000000100','B.Sc IT',5);

CREATE TABLE Recuritment (
    RecuriterID INT PRIMARY KEY,
    RecuriterName VARCHAR(50),
    Email VARCHAR(100),
    Phone VARCHAR(15)
);


INSERT INTO recuritment (RecuriterID, RecuriterName, Email, Phone) VALUES
(1,'Amit Sharma','amit1@company.com','9100000001'),
(2,'Priya Patel','priya2@company.com','9100000002'),
(3,'Rahul Verma','rahul3@company.com','9100000003'),
(4,'Neha Joshi','neha4@company.com','9100000004'),
(5,'Karan Shah','karan5@company.com','9100000005'),
(6,'Pooja Mehta','pooja6@company.com','9100000006'),
(7,'Rohan Gupta','rohan7@company.com','9100000007'),
(8,'Sneha Kulkarni','sneha8@company.com','9100000008'),
(9,'Aditya Singh','aditya9@company.com','9100000009'),
(10,'Anjali Nair','anjali10@company.com','9100000010'),
(11,'Vikas Patil','vikas11@company.com','9100000011'),
(12,'Meera Rao','meera12@company.com','9100000012'),
(13,'Arjun Jain','arjun13@company.com','9100000013'),
(14,'Nisha Kapoor','nisha14@company.com','9100000014'),
(15,'Sahil Yadav','sahil15@company.com','9100000015'),
(16,'Komal Desai','komal16@company.com','9100000016'),
(17,'Deepak Kumar','deepak17@company.com','9100000017'),
(18,'Ritika Sharma','ritika18@company.com','9100000018'),
(19,'Harsh Patel','harsh19@company.com','9100000019'),
(20,'Isha Verma','isha20@company.com','9100000020'),
(21,'Mohit Shah','mohit21@company.com','9100000021'),
(22,'Payal Gupta','payal22@company.com','9100000022'),
(23,'Akash Singh','akash23@company.com','9100000023'),
(24,'Tanvi Mehta','tanvi24@company.com','9100000024'),
(25,'Yash Patil','yash25@company.com','9100000025'),
(26,'Kavya Rao','kavya26@company.com','9100000026'),
(27,'Aman Joshi','aman27@company.com','9100000027'),
(28,'Muskan Jain','muskan28@company.com','9100000028'),
(29,'Nikhil Sharma','nikhil29@company.com','9100000029'),
(30,'Divya Kapoor','divya30@company.com','9100000030'),
(31,'Rakesh Gupta','rakesh31@company.com','9100000031'),
(32,'Shreya Singh','shreya32@company.com','9100000032'),
(33,'Manav Patel','manav33@company.com','9100000033'),
(34,'Ruchi Verma','ruchi34@company.com','9100000034'),
(35,'Gaurav Nair','gaurav35@company.com','9100000035'),
(36,'Aditi Shah','aditi36@company.com','9100000036'),
(37,'Abhishek Rao','abhishek37@company.com','9100000037'),
(38,'Nidhi Sharma','nidhi38@company.com','9100000038'),
(39,'Ankit Jain','ankit39@company.com','9100000039'),
(40,'Sakshi Gupta','sakshi40@company.com','9100000040'),
(41,'Tushar Patel','tushar41@company.com','9100000041'),
(42,'Mansi Singh','mansi42@company.com','9100000042'),
(43,'Rohit Kapoor','rohit43@company.com','9100000043'),
(44,'Simran Joshi','simran44@company.com','9100000044'),
(45,'Kunal Mehta','kunal45@company.com','9100000045'),
(46,'Pallavi Verma','pallavi46@company.com','9100000046'),
(47,'Varun Desai','varun47@company.com','9100000047'),
(48,'Bhavna Shah','bhavna48@company.com','9100000048'),
(49,'Saurabh Gupta','saurabh49@company.com','9100000049'),
(50,'Ananya Sharma','ananya50@company.com','9100000050'),
(51,'Rajat Kumar','rajat51@company.com','9100000051'),
(52,'Nikita Patel','nikita52@company.com','9100000052'),
(53,'Hemant Rao','hemant53@company.com','9100000053'),
(54,'Prachi Shah','prachi54@company.com','9100000054'),
(55,'Parth Mehta','parth55@company.com','9100000055'),
(56,'Ishita Singh','ishita56@company.com','9100000056'),
(57,'Rupal Desai','rupal57@company.com','9100000057'),
(58,'Chetan Gupta','chetan58@company.com','9100000058'),
(59,'Tanisha Kapoor','tanisha59@company.com','9100000059'),
(60,'Viraj Patel','viraj60@company.com','9100000060'),
(61,'Rhea Sharma','rhea61@company.com','9100000061'),
(62,'Omkar Joshi','omkar62@company.com','9100000062'),
(63,'Preeti Nair','preeti63@company.com','9100000063'),
(64,'Ajay Kumar','ajay64@company.com','9100000064'),
(65,'Shruti Shah','shruti65@company.com','9100000065'),
(66,'Vivek Gupta','vivek66@company.com','9100000066'),
(67,'Rashi Jain','rashi67@company.com','9100000067'),
(68,'Mayank Singh','mayank68@company.com','9100000068'),
(69,'Kritika Patel','kritika69@company.com','9100000069'),
(70,'Ashwin Rao','ashwin70@company.com','9100000070'),
(71,'Monika Sharma','monika71@company.com','9100000071'),
(72,'Tarun Kapoor','tarun72@company.com','9100000072'),
(73,'Srishti Mehta','srishti73@company.com','9100000073'),
(74,'Naveen Gupta','naveen74@company.com','9100000074'),
(75,'Aarohi Shah','aarohi75@company.com','9100000075'),
(76,'Dhruv Patel','dhruv76@company.com','9100000076'),
(77,'Palak Singh','palak77@company.com','9100000077'),
(78,'Lakshay Verma','lakshay78@company.com','9100000078'),
(79,'Vidhi Sharma','vidhi79@company.com','9100000079'),
(80,'Yuvraj Joshi','yuvraj80@company.com','9100000080'),
(81,'Sonal Mehta','sonal81@company.com','9100000081'),
(82,'Raghav Gupta','raghav82@company.com','9100000082'),
(83,'Ira Kapoor','ira83@company.com','9100000083'),
(84,'Kishore Patel','kishore84@company.com','9100000084'),
(85,'Poonam Shah','poonam85@company.com','9100000085'),
(86,'Harshit Singh','harshit86@company.com','9100000086'),
(87,'Jyoti Sharma','jyoti87@company.com','9100000087'),
(88,'Devansh Rao','devansh88@company.com','9100000088'),
(89,'Reema Gupta','reema89@company.com','9100000089'),
(90,'Nitin Verma','nitin90@company.com','9100000090'),
(91,'Swati Kapoor','swati91@company.com','9100000091'),
(92,'Arnav Shah','arnav92@company.com','9100000092'),
(93,'Krupa Patel','krupa93@company.com','9100000093'),
(94,'Rohan Nair','rohan94@company.com','9100000094'),
(95,'Deepa Sharma','deepa95@company.com','9100000095'),
(96,'Siddharth Gupta','siddharth96@company.com','9100000096'),
(97,'Namrata Jain','namrata97@company.com','9100000097'),
(98,'Aakash Singh','aakash98@company.com','9100000098'),
(99,'Rekha Joshi','rekha99@company.com','9100000099'),
(100,'Sanjay Patil','sanjay100@company.com','9100000100');

CREATE TABLE departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL
);

INSERT INTO departments (DepartmentID, DepartmentName) VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance'),
(4, 'Marketing'),
(5, 'Operations');

CREATE TABLE JobPositions (
    JobID INT PRIMARY KEY,
    JobTitle VARCHAR(100) NOT NULL,
    DepartmentID INT NOT NULL,
    Vacancies INT NOT NULL,
    Salary DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (DepartmentID) REFERENCES departments(DepartmentID)
);

INSERT INTO JobPositions (JobID, JobTitle, DepartmentID, Vacancies, Salary) VALUES
(101, 'HR Executive', 1, 2, 35000.00),
(102, 'HR Manager', 1, 1, 60000.00),
(103, 'HR Recruiter', 1, 3, 40000.00),
(104, 'HR Coordinator', 1, 2, 32000.00),
(105, 'Talent Acquisition Specialist', 1, 1, 45000.00),
(106, 'Software Engineer', 2, 5, 70000.00),
(107, 'Senior Software Engineer', 2, 2, 95000.00),
(108, 'Frontend Developer', 2, 3, 65000.00),
(109, 'Backend Developer', 2, 3, 75000.00),
(110, 'Database Administrator', 2, 1, 80000.00),
(111, 'Accountant', 3, 2, 42000.00),
(112, 'Finance Manager', 3, 1, 85000.00),
(113, 'Tax Consultant', 3, 1, 55000.00),
(114, 'Marketing Executive', 4, 4, 38000.00),
(115, 'Digital Marketing Manager', 4, 1, 65000.00),
(116, 'Content Writer', 4, 2, 30000.00),
(117, 'Social Media Manager', 4, 1, 50000.00),
(118, 'Operations Manager', 5, 1, 70000.00),
(119, 'Logistics Coordinator', 5, 3, 35000.00),
(120, 'Operations Executive', 5, 4, 40000.00);

CREATE TABLE Applications (
    ApplicationID INT PRIMARY KEY,
    CandidateID INT,
    JobID INT,
    RecruiterID INT,
    ApplicationDate DATE,
    Status VARCHAR(20),
    FOREIGN KEY (CandidateID) REFERENCES Candidates(CandidateID),
    FOREIGN KEY (JobID) REFERENCES JobPositions(JobID),
    FOREIGN KEY (RecruiterID) REFERENCES Recuritment(RecuriterID)
);

SELECT*
FROM applications;
 
 SELECT*
 FROM candidate;
 
 INSERT INTO Applications
(ApplicationID, CandidateID, JobID, RecruiterID, ApplicationDate, Status)
VALUES
(1,1,101,1,'2026-01-02','Selected'),
(2,2,102,2,'2026-01-03','Interview'),
(3,3,103,3,'2026-01-04','Rejected'),
(4,4,104,4,'2026-01-05','Selected'),
(5,5,105,5,'2026-01-06','Pending'),
(6,6,106,6,'2026-01-07','Interview'),
(7,7,107,7,'2026-01-08','Selected'),
(8,8,108,8,'2026-01-09','Rejected'),
(9,9,109,9,'2026-01-10','Pending'),
(10,10,110,10,'2026-01-11','Selected'),

(11,11,111,11,'2026-01-12','Interview'),
(12,12,112,12,'2026-01-13','Selected'),
(13,13,113,13,'2026-01-14','Rejected'),
(14,14,114,14,'2026-01-15','Pending'),
(15,15,115,15,'2026-01-16','Interview'),
(16,16,116,16,'2026-01-17','Selected'),
(17,17,117,17,'2026-01-18','Rejected'),
(18,18,118,18,'2026-01-19','Pending'),
(19,19,119,19,'2026-01-20','Selected'),
(20,20,120,20,'2026-01-21','Interview'),

(21,21,101,21,'2026-01-22','Pending'),
(22,22,102,22,'2026-01-23','Rejected'),
(23,23,103,23,'2026-01-24','Selected'),
(24,24,104,24,'2026-01-25','Interview'),
(25,25,105,25,'2026-01-26','Pending'),
(26,26,106,26,'2026-01-27','Selected'),
(27,27,107,27,'2026-01-28','Rejected'),
(28,28,108,28,'2026-01-29','Interview'),
(29,29,109,29,'2026-01-30','Selected'),
(30,30,110,30,'2026-01-31','Pending'),

(31,31,111,31,'2026-02-01','Interview'),
(32,32,112,32,'2026-02-02','Selected'),
(33,33,113,33,'2026-02-03','Rejected'),
(34,34,114,34,'2026-02-04','Pending'),
(35,35,115,35,'2026-02-05','Interview'),
(36,36,116,36,'2026-02-06','Selected'),
(37,37,117,37,'2026-02-07','Rejected'),
(38,38,118,38,'2026-02-08','Pending'),
(39,39,119,39,'2026-02-09','Selected'),
(40,40,120,40,'2026-02-10','Interview'),

(41,41,101,41,'2026-02-11','Pending'),
(42,42,102,42,'2026-02-12','Rejected'),
(43,43,103,43,'2026-02-13','Selected'),
(44,44,104,44,'2026-02-14','Interview'),
(45,45,105,45,'2026-02-15','Pending'),
(46,46,106,46,'2026-02-16','Selected'),
(47,47,107,47,'2026-02-17','Rejected'),
(48,48,108,48,'2026-02-18','Interview'),
(49,49,109,49,'2026-02-19','Selected'),
(50,50,110,50,'2026-02-20','Pending'),

(51,51,111,51,'2026-02-21','Interview'),
(52,52,112,52,'2026-02-22','Selected'),
(53,53,113,53,'2026-02-23','Rejected'),
(54,54,114,54,'2026-02-24','Pending'),
(55,55,115,55,'2026-02-25','Interview'),
(56,56,116,56,'2026-02-26','Selected'),
(57,57,117,57,'2026-02-27','Rejected'),
(58,58,118,58,'2026-02-28','Pending'),
(59,59,119,59,'2026-03-01','Selected'),
(60,60,120,60,'2026-03-02','Interview'),

(61,61,101,61,'2026-03-03','Pending'),
(62,62,102,62,'2026-03-04','Rejected'),
(63,63,103,63,'2026-03-05','Selected'),
(64,64,104,64,'2026-03-06','Interview'),
(65,65,105,65,'2026-03-07','Pending'),
(66,66,106,66,'2026-03-08','Selected'),
(67,67,107,67,'2026-03-09','Rejected'),
(68,68,108,68,'2026-03-10','Interview'),
(69,69,109,69,'2026-03-11','Selected'),
(70,70,110,70,'2026-03-12','Pending'),

(71,71,111,71,'2026-03-13','Interview'),
(72,72,112,72,'2026-03-14','Selected'),
(73,73,113,73,'2026-03-15','Rejected'),
(74,74,114,74,'2026-03-16','Pending'),
(75,75,115,75,'2026-03-17','Interview'),
(76,76,116,76,'2026-03-18','Selected'),
(77,77,117,77,'2026-03-19','Rejected'),
(78,78,118,78,'2026-03-20','Pending'),
(79,79,119,79,'2026-03-21','Selected'),
(80,80,120,80,'2026-03-22','Interview'),

(81,81,101,81,'2026-03-23','Pending'),
(82,82,102,82,'2026-03-24','Rejected'),
(83,83,103,83,'2026-03-25','Selected'),
(84,84,104,84,'2026-03-26','Interview'),
(85,85,105,85,'2026-03-27','Pending'),
(86,86,106,86,'2026-03-28','Selected'),
(87,87,107,87,'2026-03-29','Rejected'),
(88,88,108,88,'2026-03-30','Interview'),
(89,89,109,89,'2026-03-31','Selected'),
(90,90,110,90,'2026-04-01','Pending'),

(91,91,111,91,'2026-04-02','Interview'),
(92,92,112,92,'2026-04-03','Selected'),
(93,93,113,93,'2026-04-04','Rejected'),
(94,94,114,94,'2026-04-05','Pending'),
(95,95,115,95,'2026-04-06','Interview'),
(96,96,116,96,'2026-04-07','Selected'),
(97,97,117,97,'2026-04-08','Rejected'),
(98,98,118,98,'2026-04-09','Pending'),
(99,99,119,99,'2026-04-10','Selected'),
(100,100,120,100,'2026-04-11','Interview');

SELECT * FROM Departments;

SELECT * FROM JobPositions;

SELECT * FROM Candidates;

SELECT * FROM Recruitment;

SELECT * FROM Applications;

SELECT
    A.ApplicationID,
    C.CandidateName,
    J.JobTitle,
    R.RecruiterName,
    A.ApplicationDate,
    A.Status
FROM Applications A
INNER JOIN Candidates C
    ON A.CandidateID = C.CandidateID
INNER JOIN JobPositions J
    ON A.JobID = J.JobID
INNER JOIN Recruitment R
    ON A.RecruiterID = R.RecruiterID;

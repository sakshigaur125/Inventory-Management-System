CREATE DATABASE library_resource_acquisition;

USE library_resource_acquisition; 

CREATE TABLE Departments(
    Department_ID INT PRIMARY KEY,
    Department_Name VARCHAR (50)
);

ALTER TABLE Departments
ALTER COLUMN Department_Name VARCHAR(50) NOT NULL;

INSERT INTO Departments (Department_ID, Department_Name) VALUES 
(1, 'B.tech'),
(2, 'Architecture'),
(3, 'Design'),
(4, 'Mass Media');

INSERT INTO Departments (Department_ID, Department_Name) VALUES
(5, 'Master of Architecture'),
(6, 'Master of Planning'),
(7, 'PG Diploma');

SELECT * FROM Departments;

CREATE TABLE Sub_Departments (
    Sub_Department_ID INT PRIMARY KEY,
    Sub_Department_Name VARCHAR(50) NOT NULL,
    Department_ID INT,
    FOREIGN KEY (Department_ID) REFERENCES Departments(Department_ID)
); 

INSERT INTO Sub_Departments (Sub_Department_ID, Sub_Department_Name, Department_ID) VALUES
(101, 'Artificial Intelligence & Machine Learning', 1),
(102, 'Artificial Intelligence & Data Science', 1),
(103, 'Automation Robotics', 1),
(104, 'Industrial Internet of Things', 1),
(301, 'Industrial Design', 3),
(302, 'Interaction Design', 3),
(303, 'Interior Design', 3),
(501, 'Urban Design', 5),
(601, 'Urban & Regional Planning', 6),
(701, 'Cyber Security,Disaster and BlockChain Technology', 7);

INSERT INTO Sub_Departments (Sub_Department_ID, Sub_Department_Name, Department_ID) VALUES
 (201, 'Structural Architecture', 2),
 (202, 'Sustainable / Green Architecture', 2),
 (401, 'Journalism', 4),
 (402, 'Mass Communication', 4),
 (403, 'Film Making', 4);

SELECT * FROM Sub_Departments;

CREATE TABLE Faculty (
    Faculty_ID INT PRIMARY KEY,
    Faculty_Name VARCHAR(50) NOT NULL,
    Designation VARCHAR (50),
    Email VARCHAR (60),
    Department_ID INT,
    FOREIGN KEY (Department_ID) REFERENCES Departments(Department_ID),
    Sub_Department_ID INT,
    FOREIGN KEY (Sub_Department_ID) REFERENCES Sub_Departments(Sub_Department_ID)
);
SELECT * FROM Faculty;

ALTER TABLE Faculty 
ALTER COLUMN Faculty_ID INT NOT NULL;

ALTER TABLE Faculty
ADD CONSTRAINT PK_Faculty
PRIMARY KEY (Faculty_ID);

SELECT CONSTRAINT_NAME 
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS 
WHERE TABLE_NAME = 'FACULTY' AND CONSTRAINT_TYPE = 'PRIMARY KEY';

INSERT INTO Faculty (Faculty_ID, Faculty_Name, Designation, Email, Department_ID, Sub_Department_ID) VALUES
(111, 'Abhijit Banerjee', 'Professor', 'abhijit.banerjee@university.edu', 1, 101),
(112, 'Amit Sharma', 'Professor', 'amit.sharma@university.edu', 1, 101),
(113, 'Neha Verma', 'Assistant Professor', 'neha.verma@university.edu', 1, 102),
(114, 'Rohit Mehta', 'Associate Professor', 'rohit.mehta@university.edu', 1, 103),
(115, 'Pooja Singh', 'Lecturer', 'pooja.singh@university.edu', 1, 104),
(116, 'Anjali Kapoor', 'Professor', 'anjali.kapoor@university.edu', 7, 701),
(117, 'Vikram Malhotra', 'Assistant Professor', 'vikram.malhotra@university.edu', 3, 301),
(118, 'Sana Khan', 'Lecturer', 'sana.khan@university.edu', 3, 302),
(119, 'Meera Joshi', 'Associate Professor', 'meera.joshi@university.edu', 4, 401),
(120, 'Karan Bhatia', 'Professor', 'karan.bhatia@university.edu', 1, 101),
(121, 'Ritika Saini', 'Assistant Professor', 'ritika.saini@university.edu', 1, 102),
(122, 'Deepak Arora', 'Lecturer', 'deepak.arora@university.edu', 3, 302),
(123, 'Nidhi Kapoor', 'Associate Professor', 'nidhi.kapoor@university.edu', 1, 104),
(124, 'Arjun Malhotra', 'Professor', 'arjun.malhotra@university.edu', 2, 201),
(125, 'Simran Kaur', 'Assistant Professor', 'simran.kaur@university.edu', 3, 303),
(126, 'Yashika Jain', 'Lecturer', 'yashika.jain@university.edu', 4, 402),
(127, 'Harsh Vardhan', 'Associate Professor', 'harsh.vardhan@university.edu', 2, 202),
(128, 'Priya Nanda', 'Professor', 'priya.nanda@university.edu', 5, 501),
(129, 'Manish Gupta', 'Assistant Professor', 'manish.gupta@university.edu', 6, 601),
(130, 'Tanya Arora', 'Lecturer', 'tanya.arora@university.edu', 5, 501),
(131, 'Saurabh Khanna', 'Associate Professor', 'saurabh.khanna@university.edu', 7, 701),
(132, 'Isha Bansal', 'Professor', 'isha.bansal@university.edu', 7, 701),
(133, 'Mohit Sethi', 'Assistant Professor', 'mohit.sethi@university.edu', 2, 202),
(134, 'Rhea Malhotra', 'Lecturer', 'rhea.malhotra@university.edu', 3, 301),
(135, 'Kabir Anand', 'Associate Professor', 'kabir.anand@university.edu', 3, 302),
(136, 'Sneha Oberoi', 'Professor', 'sneha.oberoi@university.edu', 5, 501),
(137, 'Dev Chaudhary', 'Assistant Professor', 'dev.chaudhary@university.edu', 4, 403),
(138, 'Aarav Mehta', 'Professor', 'aarav.mehta@university.edu', 1, 101),
(139, 'Naina Khurana', 'Assistant Professor', 'naina.khurana@university.edu', 3, 303),
(140, 'Rahul Sood', 'Lecturer', 'rahul.sood@university.edu', 2, 202);

SELECT * FROM Faculty;



CREATE TABLE Recommendation_Forms (
    Form_ID INT PRIMARY KEY,
    Faculty_ID INT,
    Department_ID INT,
    Sub_Department_ID INT,
    School_Name VARCHAR(50),
    Course_Name VARCHAR(50),
    Semester VARCHAR(20),
    Person_Type VARCHAR(20),
    FOREIGN KEY (Faculty_ID) REFERENCES Faculty(Faculty_ID),
    FOREIGN KEY (Department_ID) REFERENCES Departments (Department_ID),
    FOREIGN KEY (Sub_Department_ID) REFERENCES Sub_Departments (Sub_Department_ID)
);

ALTER TABLE Recommendation_Forms
ADD CONSTRAINT FK_Recommendation_Forms_Faculty 
FOREIGN KEY (Faculty_ID) 
REFERENCES Faculty(Faculty_ID);

SELECT CONSTRAINT_NAME 
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS 
WHERE TABLE_NAME = 'Recommendation_Forms' AND CONSTRAINT_TYPE = 'FOREIGN KEY';

INSERT INTO Recommendation_Forms 
(Form_ID, Faculty_ID, Department_ID, Sub_Department_ID, School_Name, Course_Name, Semester, Person_Type)
VALUES
(1001, 111, 1, 101, 'School of Engineering', 'Artificial Intelligence & Machine Learning', 'Semester 1', 'Faculty'),
(2002, 112, 1, 101, 'School of Engineering', 'Artificial Intelligence & Machine Learning', 'Semester 3', 'Faculty'),
(3003, 113, 1, 102, 'School of Engineering', 'Artificial Intelligence & Data Science', 'Semester 2', 'Faculty'),
(4004, 114, 1, 103, 'School of Engineering', 'Automation Robotics', 'Semester 5', 'Faculty'),
(5005, 115, 1, 104, 'School of Engineering', 'Industrial Internet of Things', 'Semester 2', 'Faculty'),
(6006, 116, 7, 701, 'PHD', 'Cyber Security,Disaster and BlockChain Technology', 'Semester 4', 'Faculty'),
(7007, 117, 3, 301, 'School of Design', 'Industrial Design', 'Semester 1', 'Faculty'),
(8008, 118, 3, 302, 'School of Design', 'Interaction Design', 'Semester 3', 'Faculty'),
(9009, 119, 4, 401, 'School of Media Studies', 'Journalism', 'Semester 6', 'Faculty'),
(1010, 120, 1, 101, 'School of Engineering', 'Artificial Intelligence & Machine Learning', 'Semester 2', 'Faculty'),
(1011, 121, 1, 102, 'School of Engineering', 'Artificial Intelligence & Data Science', 'Semester 1', 'Faculty'),
(1012, 122, 3, 302, 'School of Design', 'Interaction Design', 'Semester 3', 'Faculty'),
(1013, 123, 1, 104, 'School of Engineering', 'Industrial Internet of Things', 'Semester 2', 'Faculty'),
(1014, 124, 2, 201, 'School of Architecture', 'Structural Architecture', 'Semester 5', 'Faculty'),
(1015, 125, 3, 303, 'School of Design', 'Interior Design', 'Semester 2', 'Faculty'),
(1016, 126, 4, 402, 'School of Media Studies', 'Mass Communication', 'Semester 4', 'Faculty'),
(1017, 127, 2, 202, 'School of Architecture', 'Sustainable / Green Architecture', 'Semester 1', 'Faculty'),
(1018, 128, 5, 501, 'School of Planning', 'Urban Design', 'Semester 3', 'Faculty'),
(1019, 129, 6, 601, 'School of Planning', 'Urban & Regional Planning', 'Semester 6', 'Faculty'),
(1020, 130, 5, 501, 'School of Planning', 'Urban Design', 'Semester 2', 'Faculty'),
(1021, 131, 1, 101, 'School of Engineering', 'Artificial Intelligence & Machine Learning', 'Semester 1', 'Faculty'),
(1022, 132, 1, 102, 'School of Engineering', 'Artificial Intelligence & Data Science', 'Semester 3', 'Faculty'),
(1023, 133, 2, 202, 'School of Architecture', 'Sustainable / Green Architecture', 'Semester 2', 'Faculty'),
(1024, 134, 3, 301, 'School of Design', 'Industrial Design', 'Semester 5', 'Faculty'),
(1025, 135, 3, 302, 'School of Design', 'Interaction Design', 'Semester 2', 'Faculty'),
(1026, 136, 5, 501, 'School of Planning', 'Urban Design', 'Semester 4', 'Faculty'),
(1027, 137, 4, 403, 'School of Media Studies', 'Film Making', 'Semester 1', 'Faculty'),
(1028, 138, 1, 101, 'School of Engineering', 'Artificial Intelligence & Machine Learning', 'Semester 3', 'Faculty'),
(1029, 139, 3, 303, 'School of Design', 'Interior Design', 'Semester 6', 'Faculty'),
(1030, 140, 2, 201, 'School of Architecture', 'Structural Architecture', 'Semester 2', 'Faculty');

CREATE TABLE Recommended_Books (
    Book_ID INT PRIMARY KEY,
    Form_ID INT,
    Author_Name VARCHAR(100),
    Book_Title VARCHAR(250) NOT NULL,
    Publisher VARCHAR(150),
    Year_Of_Publication INT,
    ISBN VARCHAR(20),
    Price_Per_Copy DECIMAL(10,2),
    No_Of_Copies INT,
    FOREIGN KEY (Form_ID) REFERENCES Recommendation_Forms(Form_ID)
);

ALTER TABLE Recommended_Books 
ALTER COLUMN Book_Title VARCHAR(250) NOT NULL;

EXEC sp_rename 'Recommended_Books.Title', 'Book_Title', 'COLUMN';

SELECT * FROM Recommended_Books;

INSERT INTO Recommended_Books
(Book_ID, Form_ID, Author_Name, Book_Title, Publisher, Year_Of_Publication, ISBN, Price_Per_Copy, No_Of_Copies)
VALUES
(1031, 1001, 'Stuart Russell', 'Artificial Intelligence: A Modern Approach', 'Pearson', 2021, '9780134610993', 1250.00, 2),
(1032, 1001, 'Tom M. Mitchell', 'Machine Learning', 'McGraw Hill', 1997, '9781259096952', 980.00, 1),
(1033, 1001, 'Andrew Ng', 'Machine Learning Yearning', 'DeepLearning.AI', 2018, '9780999576026', 760.00, 1),
(1034, 1001, 'Aurélien Géron', 'Hands-On Machine Learning', 'OReilly', 2022, '9781098125974', 1450.00, 2),
(1035, 1001, 'Ian Goodfellow', 'Deep Learning', 'MIT Press', 2016, '9780262035613', 1600.00, 1),
(1036, 2002, 'Sebastian Raschka', 'Machine Learning with PyTorch and Scikit-Learn', 'Packt', 2022, '9781801819312', 1320.00, 2),
(1037, 2002, 'Chip Huyen', 'Designing Machine Learning Systems', 'OReilly', 2022, '9781098107968', 1500.00, 1),
(1038, 2002, 'Andrew Ng', 'Machine Learning Yearning', 'DeepLearning.AI', 2018, '9780999576026', 760.00, 1),
(1039, 2002, 'Francois Chollet', 'Deep Learning with Python', 'Manning', 2021, '9781617296864', 1380.00, 2),
(1040, 2002, 'John D. Kelleher', 'Fundamentals of Machine Learning for Predictive Data Analytics', 'MIT Press', 2020, '9780262044691', 1280.00, 1),
(1041, 3003, 'William F. Riley', 'Mechanics of Materials', 'Wiley', 2019, '9781119457927', 1150.00, 2),
(1042, 3003, 'S. Timoshenko', 'Engineering Mechanics', 'McGraw Hill', 2017, '9780073398249', 990.00, 1),
(1043, 3003, 'Russell C. Hibbeler', 'Structural Analysis', 'Pearson', 2021, '9780134610672', 1400.00, 1),
(1044, 3003, 'Thomas H. Cormen', 'Introduction to Algorithms', 'MIT Press', 2022, '9780262046305', 1650.00, 2),
(1045, 3003, 'A. K. Jain', 'Building Materials', 'Khanna Publishers', 2018, '9789387472429', 850.00, 1),
(1046, 4004, 'James Wines', 'Green Architecture', 'McGraw Hill', 2019, '9780071792209', 1325.00, 1),
(1047, 4004, 'Bill Maclay', 'The New Net Zero', 'Island Press', 2020, '9781642830719', 1490.00, 2),
(1048, 4004, 'David Johnston', 'Green From The Ground Up', 'Taunton Press', 2018, '9781561589735', 1180.00, 1),
(1049, 4004, 'Terence Conran', 'Eco-House Book', 'Conran Octopus', 2017, '9781840912747', 990.00, 1),
(1050, 4004, 'Peter Buchanan', 'Ten Shades of Green', 'Architectural Press', 2016, '9781856175675', 1550.00, 2),
(1051, 5005, 'Bill Kovach', 'The Elements of Journalism', 'Crown', 2014, '9780804139290', 880.00, 2),
(1052, 5005, 'Walter Lippmann', 'Public Opinion', 'Free Press', 2004, '9780029191302', 750.00, 1),
(1053, 5005, 'Carl Bernstein', 'All the President Men', 'Simon & Schuster', 2014, '9781451651101', 960.00, 1),
(1054, 5005, 'Ryszard Kapuscinski', 'Another Day of Life', 'Penguin', 2015, '9780141391735', 840.00, 2),
(1055, 5005, 'John Hersey', 'Hiroshima', 'Vintage', 2019, '9780525564337', 700.00, 1),
(1056, 6006, 'James Wines', 'Green Architecture', 'McGraw Hill', 2019, '9780071792209', 1325.00, 1),
(1057, 6006, 'Bill Maclay', 'The New Net Zero', 'Island Press', 2020, '9781642830719', 1490.00, 1),
(1058, 6006, 'Terence Conran', 'Eco-House Book', 'Conran Octopus', 2017, '9781840912747', 990.00, 2),
(1059, 6006, 'David Johnston', 'Green From The Ground Up', 'Taunton Press', 2018, '9781561589735', 1180.00, 1),
(1060, 6006, 'Peter Buchanan', 'Ten Shades of Green', 'Architectural Press', 2016, '9781856175675', 1550.00, 1),
(1061, 7007, 'Bill Kovach', 'The Elements of Journalism', 'Crown', 2014, '9780804139290', 880.00, 1),
(1062, 7007, 'Walter Lippmann', 'Public Opinion', 'Free Press', 2004, '9780029191302', 750.00, 2),
(1063, 7007, 'Carl Bernstein', 'All the President Men', 'Simon & Schuster', 2014, '9781451651101', 960.00, 1),
(1064, 7007, 'John Hersey', 'Hiroshima', 'Vintage', 2019, '9780525564337', 700.00, 2),
(1065, 7007, 'Ryszard Kapuscinski', 'Another Day of Life', 'Penguin', 2015, '9780141391735', 840.00, 1),
(1066, 8008, 'Stuart Russell', 'Artificial Intelligence: A Modern Approach', 'Pearson', 2021, '9780134610993', 1250.00, 1),
(1067, 8008, 'Aurélien Géron', 'Hands-On Machine Learning', 'OReilly', 2022, '9781098125974', 1450.00, 1),
(1068, 8008, 'Chip Huyen', 'Designing Machine Learning Systems', 'OReilly', 2022, '9781098107968', 1500.00, 2),
(1069, 8008, 'Francois Chollet', 'Deep Learning with Python', 'Manning', 2021, '9781617296864', 1380.00, 1),
(1070, 8008, 'Ian Goodfellow', 'Deep Learning', 'MIT Press', 2016, '9780262035613', 1600.00, 1),
(1071, 9009, 'Elizabeth Ott', 'Journalism Next', 'CQ Press', 2018, '9781506363878', 920.00, 1),
(1072, 9009, 'Benedict Anderson', 'Imagined Communities', 'Verso', 2016, '9781784786755', 860.00, 1),
(1073, 9009, 'Nick Davies', 'Flat Earth News', 'Chatto', 2008, '9780701183013', 770.00, 2),
(1074, 9009, 'John Hersey', 'Hiroshima', 'Vintage', 2019, '9780525564337', 700.00, 1),
(1075, 9009, 'Bill Kovach', 'The Elements of Journalism', 'Crown', 2014, '9780804139290', 880.00, 1),
(1076, 1010, 'Stuart Russell', 'Artificial Intelligence: A Modern Approach', 'Pearson', 2021, '9780134610993', 1250.00, 1),
(1077, 1010, 'Tom M. Mitchell', 'Machine Learning', 'McGraw Hill', 1997, '9781259096952', 980.00, 1),
(1078, 1010, 'Sebastian Raschka', 'Machine Learning with PyTorch and Scikit-Learn', 'Packt', 2022, '9781801819312', 1320.00, 2),
(1079, 1010, 'Chip Huyen', 'Designing Machine Learning Systems', 'OReilly', 2022, '9781098107968', 1500.00, 1),
(1080, 1010, 'Francois Chollet', 'Deep Learning with Python', 'Manning', 2021, '9781617296864', 1380.00, 1),
(1081, 1011, 'Elizabeth Ott', 'Journalism Next', 'CQ Press', 2018, '9781506363878', 920.00, 1),
(1082, 1011, 'Benedict Anderson', 'Imagined Communities', 'Verso', 2016, '9781784786755', 860.00, 1),
(1083, 1011, 'Nick Davies', 'Flat Earth News', 'Chatto', 2008, '9780701183013', 770.00, 2),
(1084, 1011, 'John Hersey', 'Hiroshima', 'Vintage', 2019, '9780525564337', 700.00, 1),
(1085, 1011, 'Bill Kovach', 'The Elements of Journalism', 'Crown', 2014, '9780804139290', 880.00, 1),
(1086, 1012, 'Stuart Russell', 'Artificial Intelligence: A Modern Approach', 'Pearson', 2021, '9780134610993', 1250.00, 1),
(1087, 1012, 'Tom M. Mitchell', 'Machine Learning', 'McGraw Hill', 1997, '9781259096952', 980.00, 1),
(1088, 1012, 'Andrew Ng', 'Machine Learning Yearning', 'DeepLearning.AI', 2018, '9780999576026', 760.00, 2),
(1089, 1012, 'Aurélien Géron', 'Hands-On Machine Learning', 'OReilly', 2022, '9781098125974', 1450.00, 1),
(1090, 1012, 'Ian Goodfellow', 'Deep Learning', 'MIT Press', 2016, '9780262035613', 1600.00, 1),
(1091, 1013, 'William F. Riley', 'Mechanics of Materials', 'Wiley', 2019, '9781119457927', 1150.00, 2),
(1092, 1013, 'S. Timoshenko', 'Engineering Mechanics', 'McGraw Hill', 2017, '9780073398249', 990.00, 1),
(1093, 1013, 'Russell C. Hibbeler', 'Structural Analysis', 'Pearson', 2021, '9780134610672', 1400.00, 1),
(1094, 1013, 'Thomas H. Cormen', 'Introduction to Algorithms', 'MIT Press', 2022, '9780262046305', 1650.00, 2),
(1095, 1013, 'A. K. Jain', 'Building Materials', 'Khanna Publishers', 2018, '9789387472429', 850.00, 1),
(1096, 1014, 'James Wines', 'Green Architecture', 'McGraw Hill', 2019, '9780071792209', 1325.00, 1),
(1097, 1014, 'Bill Maclay', 'The New Net Zero', 'Island Press', 2020, '9781642830719', 1490.00, 2),
(1098, 1014, 'David Johnston', 'Green From The Ground Up', 'Taunton Press', 2018, '9781561589735', 1180.00, 1),
(1099, 1014, 'Terence Conran', 'Eco-House Book', 'Conran Octopus', 2017, '9781840912747', 990.00, 1),
(1100, 1014, 'Peter Buchanan', 'Ten Shades of Green', 'Architectural Press', 2016, '9781856175675', 1550.00, 2),
(1101, 1015, 'Bill Kovach', 'The Elements of Journalism', 'Crown', 2014, '9780804139290', 880.00, 2),
(1102, 1015, 'Walter Lippmann', 'Public Opinion', 'Free Press', 2004, '9780029191302', 750.00, 1),
(1103, 1015, 'Carl Bernstein', 'All the President Men', 'Simon & Schuster', 2014, '9781451651101', 960.00, 1),
(1104, 1015, 'Ryszard Kapuscinski', 'Another Day of Life', 'Penguin', 2015, '9780141391735', 840.00, 2),
(1105, 1015, 'John Hersey', 'Hiroshima', 'Vintage', 2019, '9780525564337', 700.00, 1),
(1106, 1016, 'James Wines', 'Green Architecture', 'McGraw Hill', 2019, '9780071792209', 1325.00, 1),
(1107, 1016, 'Bill Maclay', 'The New Net Zero', 'Island Press', 2020, '9781642830719', 1490.00, 1),
(1108, 1016, 'Terence Conran', 'Eco-House Book', 'Conran Octopus', 2017, '9781840912747', 990.00, 2),
(1109, 1016, 'David Johnston', 'Green From The Ground Up', 'Taunton Press', 2018, '9781561589735', 1180.00, 1),
(1110, 1016, 'Peter Buchanan', 'Ten Shades of Green', 'Architectural Press', 2016, '9781856175675', 1550.00, 1),
(1111, 1017, 'Bill Kovach', 'The Elements of Journalism', 'Crown', 2014, '9780804139290', 880.00, 1),
(1112, 1017, 'Walter Lippmann', 'Public Opinion', 'Free Press', 2004, '9780029191302', 750.00, 2),
(1113, 1017, 'Carl Bernstein', 'All the President Men', 'Simon & Schuster', 2014, '9781451651101', 960.00, 1),
(1114, 1017, 'John Hersey', 'Hiroshima', 'Vintage', 2019, '9780525564337', 700.00, 2),
(1115, 1017, 'Ryszard Kapuscinski', 'Another Day of Life', 'Penguin', 2015, '9780141391735', 840.00, 1),
(1116, 1018, 'Stuart Russell', 'Artificial Intelligence: A Modern Approach', 'Pearson', 2021, '9780134610993', 1250.00, 1),
(1117, 1018, 'Aurélien Géron', 'Hands-On Machine Learning', 'OReilly', 2022, '9781098125974', 1450.00, 1),
(1118, 1018, 'Chip Huyen', 'Designing Machine Learning Systems', 'OReilly', 2022, '9781098107968', 1500.00, 2),
(1119, 1018, 'Francois Chollet', 'Deep Learning with Python', 'Manning', 2021, '9781617296864', 1380.00, 1),
(1120, 1018, 'Ian Goodfellow', 'Deep Learning', 'MIT Press', 2016, '9780262035613', 1600.00, 1),
(1121, 1019, 'Bill Kovach', 'The Elements of Journalism', 'Crown', 2014, '9780804139290', 880.00, 1),
(1122, 1019, 'Walter Lippmann', 'Public Opinion', 'Free Press', 2004, '9780029191302', 750.00, 1),
(1123, 1019, 'Nick Davies', 'Flat Earth News', 'Chatto', 2008, '9780701183013', 770.00, 2),
(1124, 1019, 'John Hersey', 'Hiroshima', 'Vintage', 2019, '9780525564337', 700.00, 1),
(1125, 1019, 'Ryszard Kapuscinski', 'Another Day of Life', 'Penguin', 2015, '9780141391735', 840.00, 1),
(1126, 1020, 'Stuart Russell', 'Artificial Intelligence: A Modern Approach', 'Pearson', 2021, '9780134610993', 1250.00, 1),
(1127, 1020, 'Tom M. Mitchell', 'Machine Learning', 'McGraw Hill', 1997, '9781259096952', 980.00, 1),
(1128, 1020, 'Sebastian Raschka', 'Machine Learning with PyTorch and Scikit-Learn', 'Packt', 2022, '9781801819312', 1320.00, 2),
(1129, 1020, 'Chip Huyen', 'Designing Machine Learning Systems', 'OReilly', 2022, '9781098107968', 1500.00, 1),
(1130, 1020, 'Francois Chollet', 'Deep Learning with Python', 'Manning', 2021, '9781617296864', 1380.00, 1),
(1131, 1021, 'Elizabeth Ott', 'Journalism Next', 'CQ Press', 2018, '9781506363878', 920.00, 1),
(1132, 1021, 'Benedict Anderson', 'Imagined Communities', 'Verso', 2016, '9781784786755', 860.00, 1),
(1133, 1021, 'Nick Davies', 'Flat Earth News', 'Chatto', 2008, '9780701183013', 770.00, 2),
(1134, 1021, 'John Hersey', 'Hiroshima', 'Vintage', 2019, '9780525564337', 700.00, 1),
(1135, 1021, 'Bill Kovach', 'The Elements of Journalism', 'Crown', 2014, '9780804139290', 880.00, 1),
(1136, 1022, 'Stuart Russell', 'Artificial Intelligence: A Modern Approach', 'Pearson', 2021, '9780134610993', 1250.00, 1),
(1137, 1022, 'Tom M. Mitchell', 'Machine Learning', 'McGraw Hill', 1997, '9781259096952', 980.00, 1),
(1138, 1022, 'Andrew Ng', 'Machine Learning Yearning', 'DeepLearning.AI', 2018, '9780999576026', 760.00, 2),
(1139, 1022, 'Aurélien Géron', 'Hands-On Machine Learning', 'OReilly', 2022, '9781098125974', 1450.00, 1),
(1140, 1022, 'Ian Goodfellow', 'Deep Learning', 'MIT Press', 2016, '9780262035613', 1600.00, 1),
(1141, 1023, 'William F. Riley', 'Mechanics of Materials', 'Wiley', 2019, '9781119457927', 1150.00, 2),
(1142, 1023, 'S. Timoshenko', 'Engineering Mechanics', 'McGraw Hill', 2017, '9780073398249', 990.00, 1),
(1143, 1023, 'Russell C. Hibbeler', 'Structural Analysis', 'Pearson', 2021, '9780134610672', 1400.00, 1),
(1144, 1023, 'Thomas H. Cormen', 'Introduction to Algorithms', 'MIT Press', 2022, '9780262046305', 1650.00, 2),
(1145, 1023, 'A. K. Jain', 'Building Materials', 'Khanna Publishers', 2018, '9789387472429', 850.00, 1),
(1146, 1024, 'James Wines', 'Green Architecture', 'McGraw Hill', 2019, '9780071792209', 1325.00, 1),
(1147, 1024, 'Bill Maclay', 'The New Net Zero', 'Island Press', 2020, '9781642830719', 1490.00, 2),
(1148, 1024, 'David Johnston', 'Green From The Ground Up', 'Taunton Press', 2018, '9781561589735', 1180.00, 1),
(1149, 1024, 'Terence Conran', 'Eco-House Book', 'Conran Octopus', 2017, '9781840912747', 990.00, 1),
(1150, 1024, 'Peter Buchanan', 'Ten Shades of Green', 'Architectural Press', 2016, '9781856175675', 1550.00, 2),
(1151, 1025, 'Bill Kovach', 'The Elements of Journalism', 'Crown', 2014, '9780804139290', 880.00, 2),
(1152, 1025, 'Walter Lippmann', 'Public Opinion', 'Free Press', 2004, '9780029191302', 750.00, 1),
(1153, 1025, 'Carl Bernstein', 'All the President Men', 'Simon & Schuster', 2014, '9781451651101', 960.00, 1),
(1154, 1025, 'Ryszard Kapuscinski', 'Another Day of Life', 'Penguin', 2015, '9780141391735', 840.00, 2),
(1155, 1025, 'John Hersey', 'Hiroshima', 'Vintage', 2019, '9780525564337', 700.00, 1),
(1156, 1026, 'James Wines', 'Green Architecture', 'McGraw Hill', 2019, '9780071792209', 1325.00, 1),
(1157, 1026, 'Bill Maclay', 'The New Net Zero', 'Island Press', 2020, '9781642830719', 1490.00, 1),
(1158, 1026, 'Terence Conran', 'Eco-House Book', 'Conran Octopus', 2017, '9781840912747', 990.00, 2),
(1159, 1026, 'David Johnston', 'Green From The Ground Up', 'Taunton Press', 2018, '9781561589735', 1180.00, 1),
(1160, 1026, 'Peter Buchanan', 'Ten Shades of Green', 'Architectural Press', 2016, '9781856175675', 1550.00, 1),
(1161, 1027, 'Bill Kovach', 'The Elements of Journalism', 'Crown', 2014, '9780804139290', 880.00, 1),
(1162, 1027, 'Walter Lippmann', 'Public Opinion', 'Free Press', 2004, '9780029191302', 750.00, 2),
(1163, 1027, 'Carl Bernstein', 'All the President Men', 'Simon & Schuster', 2014, '9781451651101', 960.00, 1),
(1164, 1027, 'John Hersey', 'Hiroshima', 'Vintage', 2019, '9780525564337', 700.00, 1),
(1165, 1027, 'Ryszard Kapuscinski', 'Another Day of Life', 'Penguin', 2015, '9780141391735', 840.00, 2),
(1166, 1028, 'Stuart Russell', 'Artificial Intelligence: A Modern Approach', 'Pearson', 2021, '9780134610993', 1250.00, 1),
(1167, 1028, 'Aurélien Géron', 'Hands-On Machine Learning', 'OReilly', 2022, '9781098125974', 1450.00, 1),
(1168, 1028, 'Chip Huyen', 'Designing Machine Learning Systems', 'OReilly', 2022, '9781098107968', 1500.00, 2),
(1169, 1028, 'Francois Chollet', 'Deep Learning with Python', 'Manning', 2021, '9781617296864', 1380.00, 1),
(1170, 1028, 'Ian Goodfellow', 'Deep Learning', 'MIT Press', 2016, '9780262035613', 1600.00, 1),
(1171, 1029, 'Bill Kovach', 'The Elements of Journalism', 'Crown', 2014, '9780804139290', 880.00, 1),
(1172, 1029, 'Walter Lippmann', 'Public Opinion', 'Free Press', 2004, '9780029191302', 750.00, 1),
(1173, 1029, 'Nick Davies', 'Flat Earth News', 'Chatto', 2008, '9780701183013', 770.00, 2),
(1174, 1029, 'John Hersey', 'Hiroshima', 'Vintage', 2019, '9780525564337', 700.00, 1),
(1175, 1029, 'Ryszard Kapuscinski', 'Another Day of Life', 'Penguin', 2015, '9780141391735', 840.00, 1),
(1176, 1030, 'Stuart Russell', 'Artificial Intelligence: A Modern Approach', 'Pearson', 2021, '9780134610993', 1250.00, 1),
(1177, 1030, 'Tom M. Mitchell', 'Machine Learning', 'McGraw Hill', 1997, '9781259096952', 980.00, 1),
(1178, 1030, 'Sebastian Raschka', 'Machine Learning with PyTorch and Scikit-Learn', 'Packt', 2022, '9781801819312', 1320.00, 2),
(1179, 1030, 'Chip Huyen', 'Designing Machine Learning Systems', 'OReilly', 2022, '9781098107968', 1500.00, 1),
(1180, 1030, 'Francois Chollet', 'Deep Learning with Python', 'Manning', 2021, '9781617296864', 1380.00, 1),
(1181, 1020, 'Elizabeth Ott', 'Journalism Next', 'CQ Press', 2018, '9781506363878', 920.00, 1),
(1182, 1020, 'Benedict Anderson', 'Imagined Communities', 'Verso', 2016, '9781784786755', 860.00, 1),
(1183, 1020, 'Nick Davies', 'Flat Earth News', 'Chatto', 2008, '9780701183013', 770.00, 2),
(1184, 1020, 'John Hersey', 'Hiroshima', 'Vintage', 2019, '9780525564337', 700.00, 1),
(1185, 1020, 'Bill Kovach', 'The Elements of Journalism', 'Crown', 2014, '9780804139290', 880.00, 1),
(1186, 1020, 'Stuart Russell', 'Artificial Intelligence: A Modern Approach', 'Pearson', 2021, '9780134610993', 1250.00, 1),
(1187, 1020, 'Tom M. Mitchell', 'Machine Learning', 'McGraw Hill', 1997, '9781259096952', 980.00, 1),
(1188, 1022, 'Andrew Ng', 'Machine Learning Yearning', 'DeepLearning.AI', 2018, '9780999576026', 760.00, 2),
(1189, 1022, 'Aurélien Géron', 'Hands-On Machine Learning', 'OReilly', 2022, '9781098125974', 1450.00, 1),
(1190, 1022, 'Ian Goodfellow', 'Deep Learning', 'MIT Press', 2016, '9780262035613', 1600.00, 1),
(1191, 1022, 'William F. Riley', 'Mechanics of Materials', 'Wiley', 2019, '9781119457927', 1150.00, 2),
(1192, 1022, 'S. Timoshenko', 'Engineering Mechanics', 'McGraw Hill', 2017, '9780073398249', 990.00, 1),
(1193, 9009, 'Russell C. Hibbeler', 'Structural Analysis', 'Pearson', 2021, '9780134610672', 1400.00, 1),
(1194, 9009, 'Thomas H. Cormen', 'Introduction to Algorithms', 'MIT Press', 2022, '9780262046305', 1650.00, 2),
(1195, 9009, 'A. K. Jain', 'Building Materials', 'Khanna Publishers', 2018, '9789387472429', 850.00, 1),
(1196, 9009, 'James Wines', 'Green Architecture', 'McGraw Hill', 2019, '9780071792209', 1325.00, 1),
(1197, 1028, 'Bill Maclay', 'The New Net Zero', 'Island Press', 2020, '9781642830719', 1490.00, 2),
(1198, 1028, 'David Johnston', 'Green From The Ground Up', 'Taunton Press', 2018, '9781561589735', 1180.00, 1),
(1199, 1028, 'Terence Conran', 'Eco-House Book', 'Conran Octopus', 2017, '9781840912747', 990.00, 1),
(1200, 1028, 'Peter Buchanan', 'Ten Shades of Green', 'Architectural Press', 2016, '9781856175675', 1550.00, 2);

SELECT * FROM Recommended_Books;

CREATE TABLE Budget (
    Budget_ID INT PRIMARY KEY,
    Department_ID INT,
    Academic_Year INT,
    Allocated_Amount DECIMAL(10,2),
    Used_Amount DECIMAL(10,2),
    Remaining_Amount DECIMAL(10,2),
    FOREIGN KEY (Department_ID) REFERENCES Departments (Department_ID)
);

INSERT INTO Budget (Budget_ID, Department_ID, Academic_Year, Allocated_Amount, Used_Amount, Remaining_Amount) VALUES
(801, 1,  2025, 500000.00, 420000.00, 80000.00),
(802, 6,  2025, 300000.00, 250000.00, 50000.00),
(803, 4,  2025, 450000.00, 390000.00, 60000.00),
(804, 3,  2025, 600000.00, 550000.00, 50000.00),
(805, 2,  2025, 200000.00, 180000.00, 20000.00),
(806, 5,  2024, 520000.00, 300000.00, 220000.00),
(807, 4,  2024, 320000.00, 150000.00, 170000.00),
(808, 2,  2024, 480000.00, 250000.00, 230000.00),
(809, 3,  2025, 650000.00, 400000.00, 250000.00),
(810, 7,  2024, 220000.00, 120000.00, 100000.00);

SELECT * FROM  Budget;

CREATE TABLE Vendors (
    Vendor_ID INT PRIMARY KEY,
    Vendor_Name VARCHAR(60) NOT NULL,
    Contact_Person VARCHAR(40),
    Phone VARCHAR(15),
    Email VARCHAR(40),
    City VARCHAR(20)
);

INSERT INTO Vendors (Vendor_ID, Vendor_Name, Contact_Person, Phone, Email, City) VALUES
(100, 'Aakar Books', 'Anupam Saxena', '+91-11-22795505', 'info@aakarbooks.com', 'New Delhi'),
(200, 'Aditya Books Pvt. Ltd.', 'Chander Dutt Tewari', '+91-120-2484152', 'sales@adityabooks.in', 'Noida'),
(300, 'Atlantic Publishers & Distributors', NULL, '+91-11-23272062', 'contact@atlanticbooks.com', 'New Delhi'),
(400, 'CBS Publishers & Distributors', NULL, '+91-11-23289259', 'orders@cbspd.com', 'New Delhi'),
(500, 'Capital Book Pvt. Ltd.', NULL, '+91-11-23264180', 'capitalbookdelhi@gmail.com', 'New Delhi'),
(600, 'Jain Book Agency', 'Pradeep Kumar', '+91-11-27345678', 'jba_delhi@yahoo.com', 'Delhi'),
(700, 'Adam Publishers & Distributors', 'Ram Janm Pal', '+91-11-23282550', 'apd1542@gmail.com', 'New Delhi'),
(800, 'Academic Foundation', 'Raj Kapila', '+91-11-23245001', 'booksaf@gmail.com', 'Gurugram'),
(900, 'Shankar Book Agency Pvt. Ltd.', NULL, '+91-11-23284740', 'info@shankarsbooks.com', 'New Delhi'),
(1000, 'Metro Books','Dilip Anand', '+91-11-22327183', 'metrobooksdwarka@gmail.com', 'New Delhi');

SELECT * FROM Vendors;

CREATE TABLE Purchases (
    Purchase_ID INT PRIMARY KEY,
    Form_ID INT,
    Book_ID INT,
    Book_Title VARCHAR(250) NOT NULL,
    Vendor_ID INT,
    Purchase_Date DATE,
    Quantity INT,
    Unit_Price DECIMAL(10,2),
    Total_Amount DECIMAL(10,2),
    FOREIGN KEY (Form_ID) REFERENCES Recommendation_Forms(Form_ID)
        ON UPDATE CASCADE,
    FOREIGN KEY (Book_ID) REFERENCES Recommended_Books(Book_ID)
        ON UPDATE CASCADE,
    FOREIGN KEY (Vendor_ID) REFERENCES Vendors(Vendor_ID)
        ON UPDATE CASCADE
);
INSERT INTO Purchases
(Purchase_ID, Form_ID, Book_ID, Book_Title, Vendor_ID, Purchase_Date, Quantity, Unit_Price, Total_Amount)
VALUES
(1, 1001, 1031, 'Artificial Intelligence: A Modern Approach', 100, '2024-05-03', 2, 1250.00, 2500.00),
(2, 1001, 1032, 'Machine Learning', 200, '2024-05-03', 1, 980.00, 980.00),
(3, 1001, 1033, 'Machine Learning Yearning', 300, '2024-05-04', 1, 760.00, 760.00),
(4, 1001, 1034, 'Hands-On Machine Learning', 400, '2024-05-04', 2, 1450.00, 2900.00),
(5, 1001, 1035, 'Deep Learning', 500, '2024-05-05', 1, 1600.00, 1600.00),
(6, 2002, 1036, 'Machine Learning with PyTorch and Scikit-Learn', 600, '2024-05-05', 2, 1320.00, 2640.00),
(7, 2002, 1037, 'Designing Machine Learning Systems', 700, '2024-05-06', 1, 1500.00, 1500.00),
(8, 2002, 1038, 'Machine Learning Yearning', 800, '2024-05-06', 1, 760.00, 760.00),
(9, 2002, 1039, 'Deep Learning with Python', 900, '2024-05-07', 2, 1380.00, 2760.00),
(10, 2002, 1040, 'Fundamentals of Machine Learning for Predictive Data Analytics', 1000, '2024-05-07', 1, 1280.00, 1280.00),
(11, 3003, 1041, 'Mechanics of Materials', 100, '2024-05-08', 2, 1150.00, 2300.00),
(12, 3003, 1042, 'Engineering Mechanics', 200, '2024-05-08', 1, 990.00, 990.00),
(13, 3003, 1043, 'Structural Analysis', 300, '2024-05-09', 1, 1400.00, 1400.00),
(14, 3003, 1044, 'Introduction to Algorithms', 400, '2024-05-09', 2, 1650.00, 3300.00),
(15, 3003, 1045, 'Building Materials', 500, '2024-05-10', 1, 850.00, 850.00),
(16, 4004, 1046, 'Green Architecture', 600, '2024-05-10', 1, 1325.00, 1325.00),
(17, 4004, 1047, 'The New Net Zero', 700, '2024-05-11', 2, 1490.00, 2980.00),
(18, 4004, 1048, 'Green From The Ground Up', 800, '2024-05-11', 1, 1180.00, 1180.00),
(19, 4004, 1049, 'Eco-House Book', 900, '2024-05-12', 1, 990.00, 990.00),
(20, 4004, 1050, 'Ten Shades of Green', 1000, '2024-05-12', 2, 1550.00, 3100.00),
(21, 5005, 1051, 'The Elements of Journalism', 100, '2024-05-13', 2, 880.00, 1760.00),
(22, 5005, 1052, 'Public Opinion', 200, '2024-05-13', 1, 750.00, 750.00),
(23, 5005, 1053, 'All the President Men', 300, '2024-05-14', 1, 960.00, 960.00),
(24, 5005, 1054, 'Another Day of Life', 400, '2024-05-14', 2, 840.00, 1680.00),
(25, 5005, 1055, 'Hiroshima', 500, '2024-05-15', 1, 700.00, 700.00),
(26, 6006, 1056, 'Green Architecture', 600, '2024-05-15', 1, 1325.00, 1325.00),
(27, 6006, 1057, 'The New Net Zero', 700, '2024-05-16', 1, 1490.00, 1490.00),
(28, 6006, 1058, 'Eco-House Book', 800, '2024-05-16', 2, 990.00, 1980.00),
(29, 6006, 1059, 'Green From The Ground Up', 900, '2024-05-17', 1, 1180.00, 1180.00),
(30, 6006, 1060, 'Ten Shades of Green', 1000, '2024-05-17', 1, 1550.00, 1550.00),
(31, 7007, 1061, 'The Elements of Journalism', 100, '2024-05-18', 1, 880.00, 880.00),
(32, 7007, 1062, 'Public Opinion', 200, '2024-05-18', 2, 750.00, 1500.00),
(33, 7007, 1063, 'All the President Men', 300, '2024-05-19', 1, 960.00, 960.00),
(34, 7007, 1064, 'Hiroshima', 400, '2024-05-19', 2, 700.00, 1400.00),
(35, 7007, 1065, 'Another Day of Life', 500, '2024-05-20', 1, 840.00, 840.00),
(36, 8008, 1066, 'Artificial Intelligence: A Modern Approach', 600, '2024-05-20', 1, 1250.00, 1250.00),
(37, 8008, 1067, 'Hands-On Machine Learning', 700, '2024-05-21', 1, 1450.00, 1450.00),
(38, 8008, 1068, 'Designing Machine Learning Systems', 800, '2024-05-21', 2, 1500.00, 3000.00),
(39, 8008, 1069, 'Deep Learning with Python', 900, '2024-05-22', 1, 1380.00, 1380.00),
(40, 8008, 1070, 'Deep Learning', 1000, '2024-05-22', 1, 1600.00, 1600.00),
(41, 9009, 1071, 'Journalism Next', 100, '2024-05-23', 1, 920.00, 920.00),
(42, 9009, 1072, 'Imagined Communities', 200, '2024-05-23', 1, 860.00, 860.00),
(43, 9009, 1073, 'Flat Earth News', 300, '2024-05-24', 2, 770.00, 1540.00),
(44, 9009, 1074, 'Hiroshima', 400, '2024-05-24', 1, 700.00, 700.00),
(45, 9009, 1075, 'The Elements of Journalism', 500, '2024-05-25', 1, 880.00, 880.00),
(46, 1010, 1076, 'Artificial Intelligence: A Modern Approach', 600, '2024-05-25', 1, 1250.00, 1250.00),
(47, 1010, 1077, 'Machine Learning', 700, '2024-05-26', 1, 980.00, 980.00),
(48, 1010, 1078, 'Machine Learning with PyTorch and Scikit-Learn', 800, '2024-05-26', 2, 1320.00, 2640.00),
(49, 1010, 1079, 'Designing Machine Learning Systems', 900, '2024-05-27', 1, 1500.00, 1500.00),
(50, 1010, 1080, 'Deep Learning with Python', 1000, '2024-05-27', 1, 1380.00, 1380.00),
(51, 1001, 1081, 'Artificial Intelligence: A Modern Approach', 100, '2024-05-28', 1, 1250.00, 1250.00),
(52, 1001, 1082, 'Hands-On Machine Learning', 200, '2024-05-28', 2, 1450.00, 2900.00),
(53, 1001, 1083, 'Deep Learning', 300, '2024-05-29', 1, 1600.00, 1600.00),
(54, 1001, 1084, 'Machine Learning', 400, '2024-05-29', 1, 980.00, 980.00),
(55, 1001, 1085, 'Designing Machine Learning Systems', 500, '2024-05-30', 2, 1500.00, 3000.00),
(56, 2002, 1086, 'Machine Learning Yearning', 600, '2024-05-30', 1, 760.00, 760.00),
(57, 2002, 1087, 'Deep Learning with Python', 700, '2024-05-31', 2, 1380.00, 2760.00),
(58, 2002, 1088, 'Machine Learning with PyTorch and Scikit-Learn', 800, '2024-05-31', 1, 1320.00, 1320.00),
(59, 2002, 1089, 'Fundamentals of Machine Learning for Predictive Data Analytics', 900, '2024-06-01', 1, 1280.00, 1280.00),
(60, 2002, 1090, 'Introduction to Algorithms', 1000, '2024-06-01', 2, 1650.00, 3300.00),
(61, 3003, 1091, 'Mechanics of Materials', 100, '2024-06-02', 1, 1150.00, 1150.00),
(62, 3003, 1092, 'Engineering Mechanics', 200, '2024-06-02', 1, 990.00, 990.00),
(63, 3003, 1093, 'Structural Analysis', 300, '2024-06-03', 2, 1400.00, 2800.00),
(64, 3003, 1094, 'Building Materials', 400, '2024-06-03', 1, 850.00, 850.00),
(65, 3003, 1095, 'Green Architecture', 500, '2024-06-04', 1, 1325.00, 1325.00),
(66, 4004, 1096, 'The New Net Zero', 600, '2024-06-04', 2, 1490.00, 2980.00),
(67, 4004, 1097, 'Eco-House Book', 700, '2024-06-05', 1, 990.00, 990.00),
(68, 4004, 1098, 'Green From The Ground Up', 800, '2024-06-05', 1, 1180.00, 1180.00),
(69, 4004, 1099, 'Ten Shades of Green', 900, '2024-06-06', 2, 1550.00, 3100.00),
(70, 4004, 1100, 'Public Opinion', 1000, '2024-06-06', 1, 750.00, 750.00),
(71, 5005, 1101, 'The Elements of Journalism', 100, '2024-06-07', 1, 880.00, 880.00),
(72, 5005, 1102, 'All the President Men', 200, '2024-06-07', 2, 960.00, 1920.00),
(73, 5005, 1103, 'Another Day of Life', 300, '2024-06-08', 1, 840.00, 840.00),
(74, 5005, 1104, 'Hiroshima', 400, '2024-06-08', 1, 700.00, 700.00),
(75, 5005, 1105, 'Journalism Next', 500, '2024-06-09', 2, 920.00, 1840.00),
(76, 6006, 1106, 'Imagined Communities', 600, '2024-06-09', 1, 860.00, 860.00),
(77, 6006, 1107, 'Flat Earth News', 700, '2024-06-10', 1, 770.00, 770.00),
(78, 6006, 1108, 'The Elements of Journalism', 800, '2024-06-10', 2, 880.00, 1760.00),
(79, 6006, 1109, 'Artificial Intelligence: A Modern Approach', 900, '2024-06-11', 1, 1250.00, 1250.00),
(80, 6006, 1110, 'Deep Learning with Python', 1000, '2024-06-11', 1, 1380.00, 1380.00),
(81, 7007, 1111, 'Hands-On Machine Learning', 100, '2024-06-12', 1, 1450.00, 1450.00),
(82, 7007, 1112, 'Machine Learning', 200, '2024-06-12', 2, 980.00, 1960.00),
(83, 7007, 1113, 'Designing Machine Learning Systems', 300, '2024-06-13', 1, 1500.00, 1500.00),
(84, 7007, 1114, 'Machine Learning Yearning', 400, '2024-06-13', 1, 760.00, 760.00),
(85, 7007, 1115, 'Machine Learning with PyTorch and Scikit-Learn', 500, '2024-06-14', 2, 1320.00, 2640.00),
(86, 8008, 1116, 'Deep Learning', 600, '2024-06-14', 1, 1600.00, 1600.00),
(87, 8008, 1117, 'Fundamentals of Machine Learning for Predictive Data Analytics', 700, '2024-06-15', 1, 1280.00, 1280.00),
(88, 8008, 1118, 'Introduction to Algorithms', 800, '2024-06-15', 2, 1650.00, 3300.00),
(89, 8008, 1119, 'Engineering Mechanics', 900, '2024-06-16', 1, 990.00, 990.00),
(90, 8008, 1120, 'Mechanics of Materials', 1000, '2024-06-16', 1, 1150.00, 1150.00),
(91, 9009, 1121, 'Green Architecture', 100, '2024-06-17', 1, 1325.00, 1325.00),
(92, 9009, 1122, 'Eco-House Book', 200, '2024-06-17', 2, 990.00, 1980.00),
(93, 9009, 1123, 'The New Net Zero', 300, '2024-06-18', 1, 1490.00, 1490.00),
(94, 9009, 1124, 'Ten Shades of Green', 400, '2024-06-18', 1, 1550.00, 1550.00),
(95, 9009, 1125, 'Green From The Ground Up', 500, '2024-06-19', 2, 1180.00, 2360.00),
(96, 1010, 1126, 'Hiroshima', 600, '2024-06-19', 1, 700.00, 700.00),
(97, 1010, 1127, 'Another Day of Life', 700, '2024-06-20', 1, 840.00, 840.00),
(98, 1010, 1128, 'All the President Men', 800, '2024-06-20', 2, 960.00, 1920.00),
(99, 1010, 1129, 'Public Opinion', 900, '2024-06-21', 1, 750.00, 750.00),
(100, 1010, 1130, 'The Elements of Journalism', 1000, '2024-06-21', 1, 880.00, 880.00);

SELECT * FROM Purchases;


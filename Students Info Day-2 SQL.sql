CREATE TABLE studentsinfo(
   studentid INT PRIMARY KEY,
   Name VARCHAR(50) NOT NULL,
   Studentmail VARCHAR(100) UNIQUE,
   Course VARCHAR(50),
   Age INT CHECK(AGE>=18),
   Joineddate DATE
);

INSERT INTO studentsinfo
VALUES ('0001','Alice','user1@example.com','Data science','19','06-12-2026');

INSERT INTO studentsinfo
VALUES ('0002','Alexa','user2@example.com','Data analytics','20','06-12-2026');

INSERT INTO studentsinfo
VALUES ('0003','Emma','user3@example.com','Python','19','06-12-2026');

INSERT INTO studentsinfo
VALUES ('0004','Edwin','user4@example.com','SQL','20','06-12-2026');

INSERT INTO studentsinfo
VALUES ('0005','Alice','user5@example.com','Data science','24','06-12-2026');

INSERT INTO studentsinfo
VALUES ('0006','Alex','user6@example.com','Numpy','28','06-12-2026');

INSERT INTO studentsinfo
VALUES ('0007','William','user7@example.com','AI','20','06-12-2026');

INSERT INTO studentsinfo
VALUES ('0008','James','user8@example.com','Canva','27','06-12-2026');

INSERT INTO studentsinfo
VALUES ('0009','Taehyung','user9@example.com','PowerBI','32','06-12-2026');

INSERT INTO studentsinfo
VALUES ('0010','Jackson','user10@example.com','Pandas','22','06-12-2026');

INSERT INTO studentsinfo
VALUES ('00011','Kim','user11@example.com','Canva','26','06-12-2026');

SELECT * FROM studentsinfo;

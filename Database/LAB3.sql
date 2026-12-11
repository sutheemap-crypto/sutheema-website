SET linesize 180;



UPDATE Student SET TCode = 'T09' WHERE StdID = '683380101-9';
UPDATE Student SET TCode = 'T01' WHERE StdID = '683380662-9';
UPDATE Student SET TCode = 'T02' WHERE StdID = '683380102-7';
UPDATE Student SET TCode = 'T03' WHERE StdID = '683380092-4';


ALTER TABLE Student
ADD (TCode	CHAR(3),
	CONSTRAINTS Teacher_std_fk FOREIGN KEY (TCode) REFERENCES Teacher(TCode));

INSERT INTO Teacher VALUES('T01','พุธษดี ','ศิริแสงตระกูล','F01','D03');
INSERT INTO Teacher VALUES('T02','สมจิตร ','อาจอินทร์','F01','D03');
INSERT INTO Teacher VALUES('T03','สันติ ','ทินตะนัย','F01','D03');
INSERT INTO Teacher VALUES('T04','อภิศักดิ์ ','พัฒนจักร','F01','D03');
INSERT INTO Teacher VALUES('T05','สมชัย ','อัษฎายุทธ','F01','D03');
INSERT INTO Teacher VALUES('T06','บุญส่ง ','วัฒนกิจ','F01','D03');
INSERT INTO Teacher VALUES('T07','งามนิจ ','อาจอินทร์','F01','D03');
INSERT INTO Teacher VALUES('T08','ไกรสร ','วงษ์พราวมาศ','F01','D03');
INSERT INTO Teacher VALUES('T09','อุรฉัตร  ','โคแก้ว','F01','D03');
INSERT INTO Teacher VALUES('T10','ปัญญาพล  ','หอระตะ','F01','D03');

CREATE TABLE Teacher (
    TCode CHAR(3),
    TFName VARCHAR2(80),
    TLName VARCHAR2(80),
    FCode CHAR(3),
    DCode CHAR(3),
    CONSTRAINT Teacher_Pk PRIMARY KEY (TCode),
    CONSTRAINT Teacher_Fact_Fk FOREIGN KEY (FCode) REFERENCES Fact(FCode),
    CONSTRAINT Teacher_Dept_Fk FOREIGN KEY (FCode, DCode) REFERENCES Dept(FCode, DCode)
);

INSERT INTO Subject VALUES('000103','ภาษาอังกฤษทางวิชาการ 2','English II','3','ภาษาอังกฤษทางวิชาการ 2','English II');
INSERT INTO Subject VALUES('000171','ชีวิตสุขภาพ','Healthy life','3','ชีวิตสุขภาพ','Healthy life');
INSERT INTO Subject VALUES('314125','แคลคูลัส','Calculus','3','แคลคูลัส','Calculus');
INSERT INTO Subject VALUES('316201','สถิติขั้นต้น','Intro to statistics','3','สถิติขั้นต้น','Intro to statistics');
INSERT INTO Subject VALUES('322212','โครงสร้างข้อมูล ','Data structures','3','โครงสร้างข้อมูล ','Data structures');
INSERT INTO Subject VALUES('322336','ระบบฐานข้อมูล
และการออกแบบ','Database systems','3','ระบบฐานข้อมูล
และการออกแบบ ','Database systems');

CREATE TABLE Subject (
	SubjCode CHAR(6),
	Name_Tha VARCHAR2(80),
	Name_Eng VARCHAR2(80),
	Credit NUMBER(2),
	Desc_Tha VARCHAR2(80), 
	Desc_Eng VARCHAR2(80),
	CONSTRAINT  Subject_Pk PRIMARY KEY (SubjCode)
);

INSERT INTO Register VALUES ('683380101-9', '000103', 2568, 1, 4.0);
INSERT INTO Register VALUES ('683380101-9', '000171', 2568, 1, 4.0);
INSERT INTO Register VALUES ('683380101-9', '314125', 2568, 1, 3.5);
INSERT INTO Register VALUES ('683380101-9', '316201', 2568, 2, 2.5);
INSERT INTO Register VALUES ('683380101-9', '322212', 2568, 2, 4.0);
INSERT INTO Register VALUES ('683380101-9', '322336', 2568, 2, 4.0);

INSERT INTO Register VALUES ('683380662-9', '000103', 2568, 1, 3.5);
INSERT INTO Register VALUES ('683380662-9', '000171', 2568, 1, 3.0);
INSERT INTO Register VALUES ('683380662-9', '314125', 2568, 1, 3.0);
INSERT INTO Register VALUES ('683380662-9', '316201', 2568, 2, 3.5);
INSERT INTO Register VALUES ('683380662-9', '322212', 2568, 2, 3.0);
INSERT INTO Register VALUES ('683380662-9', '322336', 2568, 2, 4.0);

INSERT INTO Register VALUES ('683380102-7', '000103', 2568, 1, 3.0);
INSERT INTO Register VALUES ('683380102-7', '000171', 2568, 1, 2.0);
INSERT INTO Register VALUES ('683380102-7', '314125', 2568, 1, 1.5);
INSERT INTO Register VALUES ('683380102-7', '316201', 2568, 2, 3.5);
INSERT INTO Register VALUES ('683380102-7', '322212', 2568, 2, 2.0);
INSERT INTO Register VALUES ('683380102-7', '322336', 2568, 2, 2.0);

INSERT INTO Register VALUES ('683380092-4', '000103', 2568, 1, 1.0);
INSERT INTO Register VALUES ('683380092-4', '000171', 2568, 1, 2.5);
INSERT INTO Register VALUES ('683380092-4', '314125', 2568, 1, 2.5);
INSERT INTO Register VALUES ('683380092-4', '316201', 2568, 2, 3.0);
INSERT INTO Register VALUES ('683380092-4', '322212', 2568, 2, 2.5);
INSERT INTO Register VALUES ('683380092-4', '322336', 2568, 2, 2.5);

CREATE TABLE Register (
	StdID		CHAR(3),
	SubjCode	CHAR(6),
	Year 		NUMBER(4),
	Semester 	NUMBER(1),
	Grade NUMBER(4,2),
	CONSTRAINT Register_pk PRIMARY KEY (StdID,SubjCode,Year),
    CONSTRAINT Register_student_fk FOREIGN KEY (StdID) REFERENCES Student(StdID),
    CONSTRAINT Register_Subject_Fk FOREIGN KEY (SubjCode) REFERENCES Subject(SubjCode)
);	

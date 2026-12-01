SET linesize 180

Student(
	StdID(Pk)	Char(11),
	StdFName	VARCHAR2(40),
	StdLName	VARCHAR2(40),
	StdAddress	VARCHAR2(80),
	FCode(fk)	Char(3),
	DCode(fk)	Char(3)
)

Fact(
	FCode(Pk)	Char(3),
	FName_Tha	VARCHAR2(80),
	FName_Eng	VARCHAR(80)
)

Dept(
	FCode(Pk)	Char(3),
	DCode		CHAR(3),
	DName_Tha	VARCHAR2(80),
	DName_Eng	VARCHAR2(80)
)

INSERT INTO Student Values('683380101-9','สุธีมา ภาษา','Sutheema Phasa','วิทยาการคอมพิวเตอร์','F01','D01');
INSERT INTO Student Values('683380662-9','ปิยเชษฐ์ แสนชาติ','Piyachet Saenchat','วิทยาการคอมพิวเตอร์','F02',D02');
INSERT INTO Student Values('683380102-7','สุริยะ นาคเสน','Suriya Naksen','วิทยาการคอมพิวเตอร์','F03','D03');
INSERT INTO Student Values('683380092-4','ภูมิพัฒน์ เหม','Phumiphat Hem','วิทยาการคอมพิวเตอร์','F04','D04');
INSERT INTO Student Values('683380074-6','ณัฐฏากร ศรีชน','Nadtakron Srichon','วิทยาการคอมพิวเตอร์','F05','D05');

CREATE TABLE Student
(	StdID		Char(11),
	StdFName	VARCHAR2(40),
	StdLName	VARCHAR2(40),
	StdAddress	VARCHAR2(80),
	FCode		Char(3),
	DCode		Char(3),
	CONSTRAINTS student_pk PRIMARY KEY(StdID),
	CONSTRAINTS student_fk FOREIGN KEY(FCode)
		REFERENCES Fact(FCode),
	CONSTRAINTS std_fk_dept FOREIGN KEY(FCode,DCode)
		REFERENCES Dept(FCode,DCode)
);

INSERT INTO Fact VALUES('F01','คณะวิทยาศาสตร์','Science');
INSERT INTO Fact VALUES('F02','คณะิศวกรรมศาสตร์ ','Engineer');
INSERT INTO Fact VALUES('F03','คณะเทคโนโลยี','Technology');
INSERT INTO Fact VALUES('F04','คณะมนุษยศาสตร์และสังคมศาสตร','Humanities and Social Science');
INSERT INTO Fact VALUES('F05','คณะศึกษาศาสตร','Education');


CREATE TABLE Fact
(	FCode		Char(3),
	FName_Tha	VARCHAR2(80),
	FName_Eng	VARCHAR(80),
	CONSTRAINTS fact_pk PRIMARY KEY(FCode)
);

INSERT INTO Dept VALUES('F01','D01','คณิตศาสตร์ ','Mathematics');
INSERT INTO Dept VALUES('F01','D02','สถิติ','Mathematics');
INSERT INTO Dept VALUES('F01','D03','วิทยาการคอมพิวเตอร์','Computer Science');
INSERT INTO Dept VALUES('F02','D01','วิศวกรรมคอมพิวเตอร์','Computer Engineer');
INSERT INTO Dept VALUES('F03','D01','เทคโนโลยีการอาหาร','Food Technology');

CREATE TABLE Dept
(	FCode		Char(3),
	DCode		CHAR(3),
	DName_Tha	VARCHAR2(80),
	DName_Eng	VARCHAR2(80),
	CONSTRAINTS dept_pk PRIMARY KEY(FCode,DCode),
	CONSTRAINTS dept_fk FOREIGN KEY(FCode)
		REFERENCES	Fact(FCode)
);
	

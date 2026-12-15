SET linesize 200

LAB4

CREATE VIEW LAB4_Student
AS SELECT StdID, StdFName, StdLname, StdAddress FROM Student
ORDER BY STDID ASC;

CREATE VIEW LAB4_Subject
AS SELECT SubjCode, Name_tha, credit FROM Subject
ORDER BY Name_tha ASC;

CREATE VIEW LAB4_Fact AS
SELECT StdID, StdFName, StdLname,Fname_tha,Fname_eng 
FROM Student,Fact
WHERE Student.fcode = fact.fcode
ORDER BY Fact.Fcode ASC;

CREATE VIEW LAB4_Adviser AS
SELECT StdID, StdFName, StdLname, TFName, TLname
FROM Student, Teacher
WHERE Student.tcode = Teacher.tcode
ORDER BY Teacher.TFName ASC;

CREATE VIEW LAB4_REG_322212 AS
SELECT subject.SubjCode,
	   subject.name_tha,
	   Student.StdID,
	   Student.StdFName,
	   Student.StdLname,
	   Grade
FROM Subject, Student, Register
WHERE Register.StdID = Student.StdID
AND Register.SubjCode = Subject.SubjCode
AND Subject.SubjCode = '322212'
ORDER BY Student.StdFName ASC;

_______________________________________

DROP VIEW proL01;

CREATE VIEW proL01 AS 
SELECT * from PRODUCT WHERE lid = 'L01';

CREATE VIEW proAll AS
SELECT Pid, Pname, Price, Product.Tid, Tname,
	   Product.Lid,
	   Lname
FROM product, location, Product_type
WHERE Product.lid = location.lid
	AND product.tid = product_type.tid;


select * from Product
WHERE Price > 50 OR Lid = 'L01';

SELECT Pid, Pname, Price, Product.Tid, Tname,
	   Product.Lid,
	   Location.Lid,
	   Lname
FROM product, location, Product_type
WHERE Product.lid = location.lid
	AND product.tid = product_type.tid
	AND (Price > 50 OR Product.lid = 'L01'); //ใส่วงเล็บนำ
	
	
SELECT Pid, Pname, Price, Product.Tid, Tname,
	   Product.Lid,
	   Location.Lid,
	   Lname
FROM product, location, Product_type
WHERE Product.lid = location.lid
	AND product.tid = product_type.tid
	AND Price > 50;
	
	

SELECT Pid, Pname, Price, Product.Tid, Tname,
	   Product.Lid,
	   Location.Lid,
	   Lname
FROM product, location, Product_type
WHERE Product.lid = location.lid
	AND product.tid = product_type.tid;
	
	

SELECT Pid, Pname, Price, Tid, 
	   Product.Lid, Location.Lid, Lname
FROM product, location 
WHERE Product.lid = location.lid;

SELECT * FROM product, location WHERE Product.lid = location.lid;
//จับคู่ไม่เจอไม่เอามา

SELECT * FROM product, location;

Product(Pid(Pk), Pname, Price, Tid(fk),Lid(fk))
locationion(Lid(Pk), Lname)

SELECT Lid, Pid, Pname, Price, Tid FROM product
ORDER BY Lid ASC, Pid;

SELECT * FROM product
ORDER BY Lid DESC, price; //เรียงจาก Location ถ้า id เดียวกัน filter price

SELECT * FROM product
ORDER BY price DESC; //เรียงจากมากไปน้อย

SELECT * FROM product
ORDER BY price ASC; //เรียงจากน้อยไปมาก

SELECT * FROM product;

SELECT C1, C2, C3 C4 FROM T1, T2
WHERE col op col/val
ORDER BY C3, C4;

SELECT ColList FROM tabList
WHERE cond
ORDER BY ColList;



SELECT * FROM tab;
DESC product
SELECT * FROM product;
SELECT * FROM location;
SELECT * FROM product_type;

SQL> select * from  sales WHERE StdID = '683380101-9';
select Pid,Pname from Product;




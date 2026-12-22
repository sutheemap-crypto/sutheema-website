SET LINESIZE 200

Lab5


CREATE VIEW LAB5_Credit AS
SELECT student.Stdid, Stdfname, Stdlname,
	   sum(credit) TotalCredit
FROM student, subject, register
where student.stdid = register.stdid
and subject.subjcode = register.subjcode
GROUP by student.Stdid, Stdfname, Stdlname
order by Stdid asc;



CREATE VIEW LAB5_RegFee AS
SELECT Student.Stdid, Stdfname, Stdlname ,
	   Year, Semester,
	   SUM(credit) TotalCredit,
	   SUM(credit) * 1000 RegFee
FROM student, subject, register
WHERE Student.Stdid = Register.Stdid
AND Subject.Subjcode = Register.Subjcode
GROUP by Student.Stdid, Stdfname, Stdlname, Year, Semester
ORDER BY Stdid asc;


CREATE VIEW LAB5_GPA AS
SELECT Student.Stdid, Stdfname, Stdlname,
	   SUM(grade * credit)/ SUM(credit) GPA
FROM Student, Register, Subject
WHERE Student.Stdid = Register.Stdid
AND Subject.subjcode = Register.subjcode
GROUP BY Student.Stdid, Stdfname, Stdlname
ORDER BY SUM(grade * credit)/ SUM(credit) asc;


INSERT INTO Student (StdID, StdFName, StdLName, StdAddress, FCode, DCode, Tcode) 
Values('563020197-5','กฤษดา','โสมายัง','123 จ.ขอนแก่น','F01','D03', 'T01');

INSERT INTO Student (StdID, StdFName, StdLName, StdAddress, FCode, DCode, Tcode) 
Values('563020200-2','ขวัญข้าว','เสียงเลิศ','11 จ.ขอนแก่น','F01','D03', NULL);

INSERT INTO Student (StdID, StdFName, StdLName, StdAddress, FCode, DCode, Tcode) 
Values('563020205-2','ชนนิกา','ปัญจันทร์ สิงห์ ','15 จ.ขอนแก่น','F01','D03', NULL);

INSERT INTO Student (StdID, StdFName, StdLName, StdAddress, FCode, DCode, Tcode) 
Values('563020206-0','ชนัญชิดา','อินทะสร้อย ','16 จ.ขอนแก่น','F01','D03', NULL);


CREATE VIEW LAB5_GPA_Outer AS
SELECT Student.Stdid, Stdfname, Stdlname,
	   SUM(grade * credit)/ SUM(credit) GPA
FROM Student, Register, Subject
WHERE Student.Stdid = Register.Stdid(+)
AND Subject.subjcode = Register.subjcode(+)
GROUP BY Student.Stdid, Stdfname, Stdlname
ORDER BY SUM(grade * credit)/ SUM(credit) asc;


CREATE VIEW LAB5_Teacher_Outer AS
SELECT Student.Stdid, Stdfname, Stdlname,
	   Teacher.Tcode, Tfname, Tlname
FROM Student, Teacher
WHERE Student.Tcode = Teacher.TCode (+)
GROUP BY Student.Stdid, Stdfname, Stdlname,
		 Teacher.Tcode, Tfname, Tlname
ORDER BY Tcode asc;
_____________________________________________________

Product (Pid(pk), Pname, price, Tid(fk), Lid(fk))
Location(Lid(Pk), Lname)
Product_type(Tid(pk), Tname)

CREATE view new_price as
select pid, pname, price Cur_price,
		price * 0.1 Inc_money,
		price * 1.1 new_price
from product;



select pid, pname, price,
		price * 0.1, price * 1.1 //ขึ้น 10 % 100%
from product;




select	product.lid,lname,
		AVG(price), sum(price), max(price), min(price),
		count(*)
from   product, location
where product.lid = location.lid(+)
GROUP by product.lid, lname
having sum(price) > 1000
order by lid;




select AVG(price), sum(price), max(price), min(price)
from   product;

//alter join (+) เอามาหมด
select pid, pname , price,
	   product.lid, lname,
	   Product.tid, tname
FROM   Product, location, Product_type
where  product.lid = location.lid(+)
and    product.tid = Product_type.tid(+);
	   

select pid, pname ,price ,
	   product.lid, lname
FROM   Product, location
where  product.lid = location.lid;

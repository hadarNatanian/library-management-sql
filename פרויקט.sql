USE MASTER
GO
create database library collate hebrew_100_ci_as
use library
go
create table customer(
customerId int identity not null,
firstName varchar(20) not null,
lastName varchar(30) not null,
email varchar(40) unique not null,
phone varchar(15) null
constraint pk_customer primary key(customerId)
)
create table category(
categoryID int identity not null,
categoryName varchar(20) not null
constraint pk_category primary key(categoryID)
)
create table books(
bookId int identity not null,
bookName varchar(50) not null,
author varchar(20) not null,
copies int not null CHECK(copies>=0),
categoryID int not null
constraint pk_books primary key(bookId),
 CONSTRAINT fk_books_category FOREIGN KEY (categoryID) 
 REFERENCES category(categoryID) ON DELETE CASCADE
)
create table librarians(
librarianId int identity not null,
firstName varchar(20) not null,
lastName varchar(30) not null,
email varchar(40) unique not null,
phone varchar(15) null,
hoursPerDay int null,
constraint pk_librarians primary key(librarianId)
)
create table Borrowing(
BorrowingId int identity not null,
customerId int not null,
bookId int not null,
BorrowDate date not null,
ReturnDate date null DEFAULT GETDATE(),
librarianId int not null
constraint pk_Borrowing primary key(BorrowingId),
 CONSTRAINT fk_Borrowing_customer FOREIGN KEY (customerId) REFERENCES customer(customerId) ON DELETE CASCADE,
 CONSTRAINT fk_Borrowing_book FOREIGN KEY (bookId) REFERENCES books(bookId) ON DELETE CASCADE,
 CONSTRAINT fk_Borrowing_librarian FOREIGN KEY (librarianId) REFERENCES librarians(librarianId) ON DELETE CASCADE
)
create table Reviews(
ReviewId int identity not null,
customerId int not null,
bookId int not null,
Rating int not null CHECK (Rating BETWEEN 1 AND 5),
Comment varchar(200) null
constraint pk_Reviews primary key(ReviewId),
 CONSTRAINT fk_Reviews_customer FOREIGN KEY (customerId) REFERENCES customer(customerId) ON DELETE CASCADE,
 CONSTRAINT fk_Reviews_book FOREIGN KEY (bookId) REFERENCES books(bookId) ON DELETE CASCADE
)
-- הוספת לקוחות
INSERT INTO customer (firstName, lastName, email, phone) 
VALUES('הדר', 'נתניאן', 'hadar@email.com', '0583230282'),
      ('שרה', 'לוי', 'sara.levi@email.com', '0529876543'),
      ('מיכל', 'מזרחי', 'mizrahi@email.com', '0534567890'),
      ('נועה', 'נתניאן', 'noa@email.com', NULL),
      ('יעל', 'פרץ', 'peretz@email.com', '0501112233');
select * from customer
-- הוספת קטגוריות ספרים
INSERT INTO category (categoryName) 
VALUES('הסטוריה'),
      ('מדע'),
      ('פיזיקה'),
      ('פסיכולוגיה');
	  select * from category
INSERT INTO books (bookName, author, copies, categoryID)
VALUES('תולדות האנושות', 'יובל נח הררי', 5, 1),  -- היסטוריה
      ('תיאוריית האבולוציה', 'צ׳ארלס דרווין', 4, 2),  -- מדע
      ('תולדות הזמן', 'סטיבן הוקינג', 3, 3),  -- פיזיקה
      ('חשיבה מהירה ואיטית', 'דניאל כהנמן', 4, 4),  -- פסיכולוגיה
      ('אינטליגנציה רגשית', 'דניאל גולמן', 3, 4);  -- פסיכולוגיה
	    select * from books
-- הוספת ספרנים
INSERT INTO librarians (firstName, lastName, email, phone, hoursPerDay) 
VALUES('רחל', 'ברון', 'rachel.baron@email.com', '0547654321', 8),
      ('יהודית', 'גולדנבאום', 'gold.Y@email.com', '0523344556', 6),
      ('תמר', 'סגל', 'tamar.segal@email.com', NULL, 7),
      ('חיה', 'לוי', 'C.levi@email.com', '0509876543', 5),
      ('יעל', 'שטרן', 'yael@email.com', '0512345678', 3);
	    select * from librarians
-- הוספת השאלות ספרים
INSERT INTO Borrowing (customerId, bookId, BorrowDate, ReturnDate, librarianId)
VALUES(4, 1, '2023-02-01', '2023-04-10', 1),
      (2, 5, '2024-08-05', NULL, 5),
      (1, 2, '2021-06-07', '2022-01-01', 3),
      (4, 3, '2024-03-10', '2024-04-18', 4),
      (5, 2, '2022-01-12', NULL, 5);
	    select * from Borrowing
-- הוספת ביקורות על ספרים
INSERT INTO Reviews (customerId, bookId, Rating, Comment) 
VALUES(1, 1, 5, 'ספר מדהים!'),
      (2, 3, 4, 'ספר מענין'),
      (3, 2, 5, 'נחמד'),
      (4, 2, 3, NULL),
      (5, 4, 2, 'מעולה למתכנתים!');
	 select * from Reviews
--לא ניתן להוסיף שדה חובה לטבלה שכבר הוכנסו בה הנתונים
--alter table librarians
--add customerId int not null
--ולכן אני יוסיף את העמודה לא כשדה חובה 
--ולאחר הכנסת נתונים יהיה אפשר לשנות את השדה לשדה חובה
alter table librarians
add customerId int null
	 	
update librarians set customerId = 1 where librarianId = 1
update librarians set customerId = 4 where librarianId = 2
update librarians set customerId = 2 where librarianId = 3
update librarians set customerId = 5 where librarianId = 4
update librarians set customerId = 3 where librarianId = 5
--עכשיו אפשר להפוך את  השדה לשדה חובה ולהוסיף אותו כמפתח זר
alter table librarians
alter column customerId int not null

alter table librarians
ADD CONSTRAINT fk_librarians_customer  FOREIGN KEY (customerId) REFERENCES customer(customerId) 
--ושוב אותה בעיה עם להוסיף שדה תעודת זהות
alter table customer
add tz int null
update customer set tz='329243471' where customerId = 1 
update customer set tz='584525896' where customerId = 4 
update customer set tz='584756325' where customerId = 2 
update customer set tz='441524958' where customerId = 5 
update customer set tz='236584751' where customerId = 3 
--עכשיו אפשר להפוך את  השדה לשדה חובה
alter table customer
alter column tz int not null

alter table customer 
alter column tz varchar(20) not null
--הרצת כל הטבלאות
select * from customer
select * from category
select * from books
select * from librarians
select * from Borrowing         
select * from Reviews
--1
--מכניסים פרטי לקוח ובודקים האים קיים במערכת
alter procedure dbo.PRInsertCustomer(@first varchar(20),@last varchar(20),@email varchar(40),@phone varchar(15),@tz int)
as
begin
if(select tz from customer where tz=@tz) is not null
select 'הלקוח כבר קיים במערכת'
else
begin
insert into customer(firstName,lastName,email,phone,tz)
values(@first,@last,@email,@phone,@tz)
print 'הלקוח הוכנס בהצלחה למערכת'
end
end
exec dbo.PRInsertCustomer @first='הדר',@last='נתניאן',@email='hadar@email.com',@phone='0583230282',@tz='329243471'
--2
--בודק האים התעודת זהות של הלקוח תקינה
go
create function fnTz (@tz varchar(30))
returns varchar(50)
as
begin
declare @result varchar(50)
if len(@tz)=9
set @result= 'תעודת הזהות תקינה'
else
set @result= 'תעודת הזהות אינה תקינה'
return @result
end
select dbo.fnTz ('329243471')
--3
--מקבלת ID 
--של ספר ומחזירה את ממוצע הדירוגים שלו
alter function dbo.fnAvg (@id int)
returns table
as
return(
select bookId,avg(Rating) as avgg from Reviews
where bookId=@id
group by bookId
)
select * from dbo.fnAvg (2)
--מקבלת ID
--של ספר נשלחת לפונקיה למעלה ומחזירה את הממוצע
--ואז מדפיסה לי את השם של הספר והממוצע שלו
go
create procedure dbo.prBookAvg(@id int)
as
begin
--המשתנה מקבל את המספר הממוצע שחזר ואותו הוא מדפיס בתוך הטבלה עם שם הספר
 declare @a int=(select avgg from dbo.fnAvg (@id))
 select bookName,@a as avgg from books
 where bookId=@id
end
exec dbo.prBookAvg @id=2
--4
--מקבלת ID
--של לקוח ומחזירה את פרטי ההשאלה של כל הספרים שלקח
--נתחיל עם חיבור הטבלאות ואז נכניס לפרוצדורה
-- שם פרטי ומשפחה ללקוח שם הספר תאריך השאלה ותאריך החזרה ושם הספרן שטיפל בהשאלה
select c.customerId,c.firstName,c.lastName,bb.bookName,b.BorrowDate,b.ReturnDate,l.librarianId,l.firstName,l.lastName from customer c
join Borrowing b on b.customerId=c.customerId
join books bb on bb.bookId=b.bookId
join librarians l on l.customerId=c.customerId
where c.customerId=1
go
create procedure dbo.prBookLoanDetails(@id int)
as
begin
--מביאה לי לכל לקוח שם ופרטי השאלה שלו
select c.customerId,c.firstName,c.lastName,bb.bookName,b.BorrowDate,b.ReturnDate,l.librarianId,l.firstName,l.lastName from customer c
join Borrowing b on b.customerId=c.customerId
join books bb on bb.bookId=b.bookId
join librarians l on l.customerId=c.customerId
where c.customerId=@id
end
exec dbo.prBookLoanDetails @id=1
--שולחת לפרוצדורה למעלה את כל האנשים שהשאילו ספרים בשנתיים האחרונות
go
create procedure dbo.prBookLoanDetails2
as
begin
-- יצירת טבלה זמנית לאחסן את כל הלקוחות שהשאילו בשנתיים האחרונות
create table #TempCustomers (customerId int primary key, IsProcessed bit default 0)
-- הכנסת כל הלקוחות הרלוונטיים לטבלה הזמנית
insert into #TempCustomers (customerId)
select distinct customerId from Borrowing 
where BorrowDate >= DATEADD(YEAR, -2, GETDATE())
declare @id int
-- רץ על כל הלקוחות עד שהכל 1 והוא נתקע
--בעצם הוא מגיע לFALSE 
while exists (select 1 from #TempCustomers where IsProcessed = 0)
begin
-- בוחר לקוח 1 מתוך כולם שהוא עדין 0 שזה אומר שלא עשו לו את הפעולות
select top 1 @id = customerId from #TempCustomers where IsProcessed = 0
-- עובר ללקוח השני
exec dbo.prBookLoanDetails @id
-- מסיים שהכל נהייה 1
update #TempCustomers set IsProcessed = 1 where customerId = @id
end
 --אחרי שנגמר הלולאה אפשר למחוק את הטבלה הזמנית
drop table #TempCustomers
end
exec dbo.prBookLoanDetails2
--5
--טבלה שמשתמשת בפונקציה
--רץ על כל התעודות זהות שבטלה
select customerId, firstName, lastName, tz, dbo.fnTz(tz) AS TzStatus from customer
--עשיתי לא  JOIN בגלל שרציתי לחבר בין טבלה לבין הרצת טבלה בפונקציה וJOIN זה רק בין 2 טבלאות שלי
--ואז הוא בעצם רץ על כל הID של הפונקציה ועושה להם את העמודה החדשה שבפונקציה של ממוצע הדרוגים
select b.bookId, b.bookName, r.avgg from books b
cross apply  dbo.fnAvg(b.bookId) r
--6
--לקוחות ואיזה ספרים לקחו וודווקא אלו שלא החזירו כי כאילו צריך לטפל בהם
go
create view vReturnBook
as
select c.firstName,c.lastName,bb.bookName,b.ReturnDate from customer c
join Borrowing b on b.customerId=c.customerId
join books bb on bb.bookId=b.bookId
where b.ReturnDate is null
go
select * from vReturnBook
--7
--יצירת טבלת לוג לשמירה אחרי פעולת הטריגר שידעו מה קרה
create table LogCustomers (
logId int identity primary key,
actionType varchar(20),--סוג הפעולה
details varchar(255),--תיאור הפעולה
actionDate datetime default getdate()--מתי זה קרה
)
create trigger DeleteCustomer
on customer
after delete
as
begin
--לכל לקוח שמוחקים הוא מבטל את כל ההשאלות שלו ואת כל הביקורות שלו
delete from Reviews where customerId in(select customerId from deleted)
delete from Borrowing where customerId in(select customerId from deleted)
--ואז מוסיף את הפרטים לטבלת לוג
--כדי שידעו מי מחקו ומתי זה היה
insert into LogCustomers(actionType,details,actionDate)
values('מחיקה','הלקוח נמחק ביחד עם כל ההשאלות והביקורות שלו',GETDATE())
end
--עכשיו נבדוק את הטריגר
--delete from customer
--where customerId=5
--אי אפשר למחוק כי זה מקושר לספרנים ולכן נעדכן את הטריגר
--ככה שהלקחו בספרנים יהי NULL ואז נוכל למחוק את הלקוח
alter trigger DeleteCustomer
on customer
instead of delete
as
begin
declare @cust int
select @cust=customerId from deleted
update librarians 
set customerId = null
where customerId =@cust
delete from customer
where customerId=@cust
--לכל לקוח שמוחקים הוא מבטל את כל ההשאלות שלו ואת כל הביקורות שלו
delete from Reviews where customerId in(@cust)
delete from Borrowing where customerId in(@cust)
--ואז מוסיף את הפרטים לטבלת לוג
--כדי שידעו מי מחקו ומתי זה היה
insert into LogCustomers(actionType,details,actionDate)
values('מחיקה','הלקוח נמחק ביחד עם כל ההשאלות והביקורות שלו',GETDATE())
end
--עכשיו ננסה למחוק שוב את הלקוח
delete from customer
where customerId=5
--ניתן לו אפשרות שהשדה יהיה NULL 
alter table librarians
alter column customerId int null

--הוספתי בחזרה את הלקוח שניסיתי למחוק רק בשביל הטריגר
INSERT INTO customer (firstName, lastName, email, phone,tz) 
VALUES('יעל', 'פרץ', 'peretz@email.com', '0501112233','526547895');

--הוספתי עוד אחד כי אני רוצה לעשות שאילתה של ספר שנלקח יותר מפעם אחת
INSERT INTO Borrowing (customerId, bookId, BorrowDate, ReturnDate, librarianId)
VALUES(3, 1, '2023-01-01', '2023-04-10', 2)

--SUBSELECT
--מחזיר לי את שם הספר שהושאל יותר מפעם אחת
select bookName from books
where bookId=(
select bookId from Borrowing
group by bookId
having count(bookId)>1)
select customerId from customer

--מחזיר לי את שם הלקחו שהשאיל הכי הרבה פעמים
--זה מחזיר לי את שם הלקוח וכמה השאלות הוא עשה
select c.firstName, c.lastName, count(b.bookId) as bookCount
from Borrowing b
join customer c on b.customerId = c.customerId
group by c.customerId, c.firstName, c.lastName
--זה מחזיר לי את כמות ההשאלות הכי גדולה
select max(bookCount)as maxboroowing from(
select count(bookId)as bookCount from Borrowing
group by customerId)as maxx

--עכשיו מחברים את זה ביחד
select c.firstName, c.lastName, count(b.bookId) as bookCount
from Borrowing b
join customer c on b.customerId = c.customerId
group by c.customerId, c.firstName, c.lastName
having count(b.bookId)=(select max(bookCount)as maxboroowing from(
                        select count(bookId)as bookCount 
						from Borrowing
                        group by customerId)as maxx)
--עכשיו זה הביא לי את שם הלקוח שהשאיל הכי הרבה
--TRUNSACTION
begin tran
--הוא כל פעם מכניס לי משהו אחר
--לא ידעתי איך הוא בוחר לבד לקוח
declare @id int=1
declare @cop int
select @cop=copies from books
where bookId=@id
--בודק שיש כמות עותקים במלאי
if(@cop>=1)
begin 
update books
--מחסר מהמלאי אחד שנלקח ומדפיס הצלחה
set copies=copies-1
where bookId=@id
print 'השאלת הספר עברה בהצלחה
            קריאה מהנה!!'
end
else
begin
-- מדפיס שלא ניתן
print 'הספר אזל,לא ניתן להשאילו...'
end
commit
--TRY CATCH
begin try
--מנסה למחוק ובודק אם יש שגיאה
delete from LogCustomers
where logId=2
end try
begin catch
--במידה ויש שגיאה הוא לא נותן לשנות
print 'א"א לשנות את טבלת לוג'
end catch

begin try
    -- מנסה למחוק לקוח עם customerId=1
    delete from Customer where customerId = 1
end try
begin catch
    -- במקרה של שגיאה לא מצליח למחוק את הלקוח
    print 'לא ניתן למחוק את הלקוח עם customerId = 1'
end catch
--שליפות
select * from books b
left join category c on c.categoryID=b.categoryID
--כל השמות של כולם ביחד
select c.firstName,c.lastName from customer c
union
select l.firstName,l.lastName from librarians l
--רק לקוחות שאין להם השאלות
select c.firstName,c.lastName from customer c
except
select c.firstName,c.lastName from customer c
join Borrowing b on b.customerId=c.customerId
--ספר שיש לו עותקים במלאי ויש עליו תגובה
select * from books b
join Reviews r on r.bookId=b.bookId
where r.Comment is not null and b.copies>0
--מס שעות עבודה כלליות בספריה של כל העובדים
select sum(hoursPerDay) from librarians
--DYNAMIC
--כל הטבלאות שנמצאות לי בDB
select 'select * from '+name,* from sys.tables
--כל העמודות ובטבאלות של כולם
select 'select '+c.name+' from '+t.name,* from sys.tables t
join sys.columns c on t.object_id=c.object_id
--משרשר למחרוזת לי את כל עמודות הטבלה לשורה אחת של שם הטבלה
select t.name, string_agg(c.name,',') from sys.tables t
join sys.columns c on t.object_id=c.object_id
group by t.name
--משרשר למחרוזת את העמודות של כל טבלה לפי טבלה
--וכותב אותם בתור SELECT
--כאילו שעשיתי סלקט * וכתבתי עמודה עמודה
select 'select '+STRING_AGG(c.name,',')+' from '+ t.name from sys.tables t
join sys.columns c on t.object_id=c.object_id
group by t.name
--מחזיר מחרוזת עם מקף בין כל השמות הפרטיים של כולם
SELECT * FROM customer
SELECT STRING_AGG(firstName,'-') AS Result FROM customer
--הרצת כל הטבלאות
select * from customer
select * from category
select * from books
select * from librarians
select * from Borrowing         
select * from Reviews
select * from LogCustomers
use school_financial_analysis;
show tables;

select *
from students;

select count(*) from expenses;

select * from payments;

select count(*) from feeinvoices;

select * from feeinvoices;

select count(*) from budget;

select * from budget;

show tables;

select * from students limit 10;

select distinct grade from students order by grade;

-- distinct grades 12 grades
select count(distinct grade) from students order by grade;

select count(*), grade from students group by grade order by grade;

 -- number of students 240
select count(*) from students;

describe students;
describe feeinvoices;
describe payments;
describe expenses;
describe budget;

select count(*) as total_rows ,
count(distinct ï»¿StudentID) as unique_id ,
count(ï»¿StudentID) as nonnullids
from students ;

-- add Primary key and change from text to varchar

-- show primanry key
show keys from students
where key_name ='Primary' ;
show keys from payments
where key_name ='Primary' ;
show keys from students
where key_name ='Primary' ;
show keys from payments
where key_name ='Primary' ;
show keys from feeinvoices
where key_name ='Primary' ;
show keys from expenses
where key_name ='Primary' ;
show keys from budget
where key_name ='Primary' ;

-- rename column
alter table students
rename column ï»¿StudentID to StudentID;
alter table payments
rename column PaymnetID to PaymentID;
alter table feeinvoices
rename column ï»¿InvoiceID to InvoiceID;
alter table expenses
rename column ï»¿ExpenseID to ExpenseID;
alter table budget
rename column ï»¿BudgetID to BudgetID;

-- change data type to varchar
alter table students
modify StudentID varchar(50)  not null;
alter table payments
modify PaymentID varchar(50)  not null;
alter table feeinvoices
modify InvoiceID varchar(50)  not null;
alter table expenses
modify ExpenseID varchar(50)  not null;
alter table budget
modify BudgetID varchar(50)  not null;
alter table feeinvoices
modify studentid varchar(50) not null;
alter table payments
modify invoiceid varchar(50) not null;

-- add primary key
alter table students
add primary key (StudentID);
alter table payments
add primary key (PaymentID);
alter table feeinvoices
add primary key (InvoiceID);
alter table expenses
add primary key (ExpenseID);
alter table budget
add primary key (BudgetID);

describe payments;
describe feeinvoices;
describe expenses;
describe budget;
describe feeinvoices;

-- check for nulls
select count(*) as unmatchedstudents
from feeinvoices f
left join students s
on f.studentid = s.studentid
where s.studentid is null;

select count(*) as unmatchedpayments
from payments p
left join feeinvoices f
on p.invoiceid = f.invoiceid
where f.studentid is null;


-- add foreign keys
alter table feeinvoices
add constraint fk_invoice_student
foreign key (studentid)
references students(studentid);

alter table payments
add constraint fk_invoice
foreign key (invoiceid)
references feeinvoices(invoiceid);

show columns from payments like 'invoiceid';
show columns from feeinvoices like 'invoiceid';
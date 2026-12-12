

describe students;
describe feeinvoices;
describe payments;
describe expenses;
describe budget;

select count(*) as total_rows ,
count(distinct ï»¿StudentID) as unique_id ,
count(ï»¿StudentID) as nonnullids
from students ;

show keys from students
where key_name ='Primary' ;

alter table students
rename column ï»¿StudentID to StudentID;

alter table students
modify StudentID varchar(50)  not null;

alter table students
add primary key (StudentID);

show keys from payments
where key_name ='Primary' ;

describe payments;

alter table payments
rename column PaymnetID to PaymentID;

alter table payments
modify PaymentID varchar(50)  not null;

alter table payments
add primary key (PaymentID);

describe feeinvoices;

alter table feeinvoices
rename column ï»¿InvoiceID to InvoiceID;

alter table feeinvoices
modify InvoiceID varchar(50)  not null;

alter table feeinvoices
add primary key (InvoiceID);

describe expenses;

alter table expenses
rename column ï»¿ExpenseID to ExpenseID;

alter table expenses
modify ExpenseID varchar(50)  not null;

alter table expenses
add primary key (ExpenseID);

describe budget;

alter table budget
rename column ï»¿BudgetID to BudgetID;

alter table budget
modify BudgetID varchar(50)  not null;

alter table budget
add primary key (BudgetID);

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

alter table feeinvoices
modify studentid varchar(50) not null;

alter table feeinvoices
add constraint fk_invoice_student
foreign key (studentid)
references students(studentid);

describe feeinvoices;

alter table payments
modify invoiceid varchar(50) not null;

alter table payments
add constraint fk_invoice
foreign key (invoiceid)
references feeinvoices(invoiceid);

describe payments;
describe feeinvoices;
show columns from payments like 'invoiceid';
show columns from feeinvoices like 'invoiceid';
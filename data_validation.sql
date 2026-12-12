

select count(*) from expenses;
select * from payments;

select count(*) from feeinvoices;
select * from feeinvoices;

select count(*) from budget;
select * from budget;
show tables;

select * from students limit 10;

-- distinct grades 12
select count(distinct grade) from students order by grade;
select count(*), grade from students group by grade order by grade;
select distinct grade from students order by grade;
 -- number of students 240
select count(*) from students;

describe students;
describe feeinvoices;
describe payments;
describe expenses;
describe budget;


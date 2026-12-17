-- KPIs
create view vw_Financial_KPIs as
select ( 
select sum(netinvoice_tzs) from feeinvoices) as totalinvoice,
(select sum(amount_tzs) from payments ) as totalcollected,
( select sum(netinvoice_tzs) from feeinvoices) -
(select sum(amount_tzs) from payments ) as oustandingblc,
(select sum(amount_tzs) from expenses) as totalexpenses,
(select sum(budgetamount_tzs) from budget) as totalbudget;
select * from vw_Financial_KPIs;

-- budget kPI view by almahrizy
describe budget;
describe expenses;
create view vw_Budget_KPIs as
select b.expensecategory, b.totalbudget_tzs, 
coalesce(e.totalactual_tzs,0) as totalactual_tzs, 
b.totalbudget_tzs - coalesce(e.totalactual_tzs,0) as reminderbudget_tzs,
round(coalesce(e.totalactual_tzs,0)/ b.totalbudget_tzs * 100,2 ) as budgetutilisation
from
( select ExpenseCategory, sum(budgetamount_tzs) as totalbudget_tzs from budget group by ExpenseCategory) b
left join
( select ExpenseCategory, sum(amount_tzs) as totalactual_tzs from expenses group by ExpenseCategory) e
on b.expensecategory = e.expensecategory ;
;
select * from vw_Budget_KPIs;

describe payments;
CREATE VIEW vw_Monthly_Collections AS
SELECT
    DATE_FORMAT(PaymentDate, '%Y-%m') AS PaymentMonth,
    COUNT(PaymentID) AS PaymentTransactions,
    SUM(Amount_TZS) AS TotalCollections_TZS
FROM Payments
GROUP BY DATE_FORMAT(PaymentDate, '%Y-%m');
select * from vw_Monthly_Collections;

-- student fees balance view studentid annualfee_tzs studentid invoiceid netinvoice_tzs invoiceid amount_tzs
describe students;
describe feeinvoices;
describe payments;
create view vw_Student_Fees_balance as
select s.studentid, s.annualfee_tzs, count(f.invoiceid), sum(f.netinvoice_tzs),
sum(p.totalpaid), sum(f.netinvoice_tzs) - sum(p.totalpaid) as blcoutstanding
from students s
join feeinvoices f
on s.studentid = f.studentid
left join 
( select invoiceid, sum(amount_tzs) as totalpaid
from payments 
group by invoiceid ) p
on f.invoiceid = p.invoiceid
group by 
s.StudentID
;
select * from vw_Student_Fees_balance ;
-- match invoice with paymnets
    select * from feeinvoices;
    select * from payments;
   describe feeinvoices;
    describe payments;
    
    -- payments vs invoice
   select f.invoiceissued, f.totalcollections, f.totalinvoice,
   p.invoicepaid, p.paymentmethod, coalesce(p.totalpayment,0), coalesce(totalcollections - totalpayment,0) as outstandingblc,
   case
   when coalesce (p.totalpayment,0) = 0 then'unpaid'
   when coalesce (p.totalpayment,0) < f.totalcollections then'partial paid'
   when coalesce (p.totalpayment,0) = f.totalcollections then'Total paid'
   else 'overpaid'
   end as payment_status
   from (
   select  invoiceid as invoiceissued,
   sum(NetInvoice_TZS) as totalcollections,
   count(invoiceid) as totalinvoice 
   from feeinvoices
   group by invoiceid 
   ) as f
   right join ( select invoiceid as invoicepaid,
   count(PaymentMethod) as paymentmethod,
   sum(Amount_TZS) as totalpayment
   from payments
   group by InvoiceID) as p
   on f.invoiceissued = p.invoicepaid
   order by outstandingblc desc
   ;
   
   -- fully paid invoices
   select * from feeinvoices;
    select * from payments;
   describe feeinvoices;
    describe payments;
    
    select p.totalpaid, p.invoiceid, f.totalinvoice, f.invoiceid, f.totalinvoice - p.totalpaid as outstandingblc, 
    case
    when coalesce(p.totalpaid, 0) = 0 then 'unpaid'
    when coalesce(p.totalpaid, 0) < f.totalinvoice then 'partialpaid'                        
    when coalesce(p.totalpaid, 0) = f.totalinvoice then 'fullypaid'
    else 'overpaid'
    end as payment_status
    from(
    select sum(amount_tzs) as totalpaid , invoiceid
    from payments
    group by invoiceid) as p
    inner join (
    select sum(netinvoice_tzs) as totalinvoice, invoiceid from feeinvoices
    group by invoiceid) as f
    on p.invoiceid = f.invoiceid 
    order by outstandingblc ;
     
     describe feeinvoices;
    describe payments;
    -- paid by paymentstatus count
    select payment_status, count(*) as numberofinvoices, sum(outstanding_tzs) as totaloutstanding
    from
    (select 
    f.totalinvoiced_tzs, f.InvoiceID, coalesce(p.totalpaid_tzs,0) as totalpaid_tzs, 
    f.totalinvoiced_tzs - coalesce(p.totalpaid_tzs,0) as outstanding_tzs, 
    case 
    when coalesce(p.totalpaid_tzs, 0) = 0 then 'unpaid'
    when coalesce(p.totalpaid_tzs, 0) < f.totalinvoiced_tzs then 'partialpaid'                        
    when coalesce(p.totalpaid_tzs, 0) = f.totalinvoiced_tzs then 'fullypaid'
    else 'overpaid'
    end as payment_status
    from
    (select invoiceid, sum(netinvoice_tzs) as totalinvoiced_tzs 
    from feeinvoices
    group by invoiceid) f
    left join 
    (select invoiceid, sum(Amount_TZS) as totalpaid_tzs from payments
    group by invoiceid) p
    on f.invoiceid = p.invoiceid )
    invoice_summary
    group by payment_status
    order by numberofinvoices desc;
    
    -- students with highest outstanding fees
    select * from students;
    -- studentid annualfee_tzs
    select * from payments;
    -- paymentid invoiceid amount_tzs
    select * from feeinvoices;
    -- invoiceid studentid netinvoice_tzs
    
    select s.studentid, s.totalannualfee,
    fp.totalnetinvoice, fp.totalpayment
    from (select studentid, sum(annualfee_tzs) as totalannualfee from students group by studentid) s
    left join (
    select f.studentid, sum(f.netinvoice_tzs) as totalnetinvoice, sum(p.totalpayment) as totalpayment from feeinvoices f
    left join ( select invoiceid, sum(amount_tzs) as totalpayment from payments group by invoiceid) as p
    on f.invoiceid = p.invoiceid 
    group by f.studentid ) fp on s.studentid = fp.studentid
    ;
    describe payments;
    select count(paymentid) ,
    PaymentMethod,
    sum(amount_tzs) as totalcollected,
    avg(amount_tzs)
    from payments
    group by PaymentMethod
    order by totalcollected desc
    ;
    describe expenses;
    -- expenses by month
    select date_format(expensedate, '%m-%Y') as monthpaid,
    count(expenseid),
    sum(amount_tzs),
    avg(amount_tzs)
    from expenses
    group by monthpaid;
    
    -- highest expense category
    select ExpenseCategory,
    count(expenseid),
    sum(amount_tzs) as totalexpense,
    avg(amount_tzs),
    dense_rank() over (order by sum(amount_tzs) desc) as expenserank
    from expenses
    group by ExpenseCategory
    order by expenserank  ;
    
     select Expenseid,
    expensedate,
    ExpenseCategory,
    Description,
    amount_tzs
    from expenses
    order by amount_tzs desc 
    limit 10;
    
    -- cumulative expenses
    select 
    ExpenseDate,
    ExpenseCategory,
    sum(amount_tzs) over (order by ExpenseDate, ExpenseID) as cummulativeexpense
    from expenses
    order by ExpenseDate, ExpenseID  ;
    describe expenses;
    
    -- monthly cumulative expenses
    select 
    Expensemonth,
    monthlyexpenses_tzs,
    sum(monthlyexpenses_tzs) over (order by expensemonth) as cumulativeexpenses_tzs
    from 
    ( 
    select date_format(expensedate, '%Y-%m') as expensemonth , sum(Amount_TZS) as monthlyexpenses_tzs
    from expenses group by date_format(expensedate, '%Y-%m') 
    ) monthly_expenses
    order by expensemonth;
    
    SELECT
    ExpenseMonth,
    MonthlyExpenses_TZS,
    SUM(MonthlyExpenses_TZS) OVER (
        ORDER BY ExpenseMonth
    ) AS CumulativeExpenses_TZS
FROM
(
    SELECT
        DATE_FORMAT(ExpenseDate, '%Y-%m') AS ExpenseMonth,
        SUM(Amount_TZS) AS MonthlyExpenses_TZS
    FROM Expenses
    GROUP BY DATE_FORMAT(ExpenseDate, '%Y-%m')
) monthly_expenses
ORDER BY ExpenseMonth;

-- rank and erank rank expense each category rownum and rank
describe expenses;
select expenseid, expensecategory, amount_tzs,
row_number() over (partition by expensecategory order by amount_tzs desc) as rankcategorynum,
rank() over  (partition by expensecategory order by amount_tzs desc) as rankcategory
from expenses
order by ExpenseCategory, Amount_TZS desc;

-- cte common table expression using with 
with categoryexpenses as(
select ExpenseCategory, sum(amount_tzs) as totalexpenses_tzs 
from expenses group by ExpenseCategory)
select 
expensecategory, totalexpenses_tzs 
from categoryexpenses
order by totalexpenses_tzs desc;

select ExpenseCategory, sum(amount_tzs) as totalexpenses_tzs 
from expenses group by ExpenseCategory order by totalexpenses_tzs desc;
describe feeinvoices;
describe payments;

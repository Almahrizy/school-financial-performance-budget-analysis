select * from feeinvoices;

--  invoice summary count, sum, average
select count(invoiceid),
sum(netInvoice_tzs),
avg(NetInvoice_TZS)
 from feeinvoices;
-- answer 720 156534000  217408.3333

-- total fee collection
select * from payments;

select count(amount_tzs),
sum(amount_tzs),
avg(amount_tzs)
 from payments;
 -- answer 823 118151000 143561.3609
 
 -- outstanding fees
 select * from students;
 select * from feeinvoices;
  select * from payments;
  
  with total_school_fees as (
 select invoiceid, sum(netinvoice_tzs) as total_fees 
 from feeinvoices
 group by invoiceid),
 
  total_payments as (
  select invoiceid, sum(amount_tzs) as total_pay 
  from payments
  group by invoiceid) 
  
  select fee.invoiceid, 
  fee.total_fees,
  coalesce(payss.total_pay, 0) as total_pay,
  fee.total_fees - coalesce(payss.total_pay,0) as outstanding_fees
  from total_school_fees as fee left join total_payments as payss on fee.invoiceid = payss.InvoiceID
  ;
   select * from students;
 select * from feeinvoices;
  select * from payments;
  
  select sum(netinvoice_tzs) as total_invoicetz,
  
  (select sum(amount_tzs) from payments) as total_collected,
  
  sum(netinvoice_tzs) -
  (select sum(amount_tzs)  from payments) as outstandhing from feeinvoices ;
   -- 156534000 118151000 38383000
   select sum(NetInvoice_TZS) - (select sum(amount_tzs) from payments) as outsddd from feeinvoices;
   
  -- monthly cash collections
   describe payments;
  select * from payments;
  -- date from text to date
   select str_to_date(paymentdate, '%d/%m/%Y') from payments;
   update payments set PaymentDate = str_to_date(paymentdate, '%d/%m/%Y');
   alter table payments modify paymentdate date;
   
   select date_format(paymentdate, '%Y-%m') as paymentbymonth,
   count(PaymentMethod) as paymethod,
   sum(Amount_TZS) as totalpayment
   from payments
   group by date_format(paymentdate, '%Y-%m')
   order by paymentbymonth;
   
   -- compare monthly invoice with collections
   select * from feeinvoices;
   describe feeinvoices;
   
   -- int to year format
   alter table feeinvoices modify AcademicYear year;
   
   -- date from text to date
   select str_to_date(invoicedate, '%d/%m/%Y') from feeinvoices;
   update feeinvoices set invoicedate = str_to_date(invoicedate, '%d/%m/%Y');
   alter table feeinvoices modify invoicedate date;
   
   select str_to_date(duedate, '%d/%m/%Y') from feeinvoices;
   update feeinvoices set duedate = str_to_date(duedate, '%d/%m/%Y');
   alter table feeinvoices modify duedate date;
   
     select * from feeinvoices;
   describe feeinvoices;
    describe payments;
    
    -- monthly payments vs monthly invoice
   select f.invoicemonth,f.totalcollections, f.totalinvoice, 
   p.paymentmonth, p.paymentmethod, p.totalpayment
   from (
   select date_format(invoicedate, '%Y-%m') as invoicemonth,
   sum(NetInvoice_TZS) as totalcollections,
   count(invoiceid) as totalinvoice 
   from feeinvoices
   group by date_format(invoicedate, '%Y-%m') 
   order by invoicemonth) as f
   right join ( select date_format(paymentdate, '%Y-%m') as paymentmonth,
   count(PaymentMethod) as paymentmethod,
   sum(Amount_TZS) as totalpayment
   from payments
   group by date_format(paymentdate, '%Y-%m')
   order by paymentmonth ) as p
   on f.invoicemonth = p.paymentmonth
   order by f.invoicemonth
   ;
    -- monthly payments
   select date_format(paymentdate, '%Y-%m') as paymentbymonth,
   count(PaymentMethod) as paymethod,
   sum(Amount_TZS) as totalpayment
   from payments
   group by date_format(paymentdate, '%Y-%m')
   order by paymentbymonth;
   
   select 
   date_format(invoicedate, '%Y-%m') as invoicemonth,
   sum(NetInvoice_TZS) as totalcollections,
   count(invoiceid) as totalinvoice 
   from feeinvoices
   group by date_format(invoicedate, '%Y-%m') 
   order by invoicemonth 
   ;
   
    

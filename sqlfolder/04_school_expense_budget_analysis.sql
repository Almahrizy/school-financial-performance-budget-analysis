
   -- school expenses
   select * from budget;
   select * from expenses;
   select count(amount_tzs) as total_expense_transactions, sum(amount_tzs) as total_expenses, avg(amount_tzs) as average_expenses
   from expenses;
   -- 213 820309000 3851215.9624
   
   -- compare expenses with budget
   select * from expenses as eee  inner join budget as bbb on eee.expensecategory = bbb.expensecategory;
   select 
   sum(budgetamount_tzs) as total_budget,
   (select sum(amount_tzs) from expenses) as total_expenses,
   sum(budgetamount_tzs) -
   (select sum(amount_tzs) from expenses) as budget_variance
   from budget ;
--  895200000 820309000 74891000

-- most spend category
select * from expenses;
select  expensecategory, 
sum(amount_tzs) as total_expenses,
count(*) as total_transactions
from expenses
group by expensecategory
order by total_expenses desc;

select expensecategory as expcategory,
sum(amount_tzs) totalexpenses,
round (sum(amount_tzs) * 100 /
(select sum(amount_tzs) from expenses), 2) as percetbycategory
 from expenses
 group by expensecategory;
 
  select * from expenses as eee  inner join budget as bbb on eee.expensecategory = bbb.expensecategory;
  
  select * from budget;
  select * from expenses;
  
   select b.ExpenseCategory,
b.total_budget,
    e.total_expenses,
   e.total_expenses - b.total_budget as budget_variance
   from 
   (
   select 
   ExpenseCategory,
   sum(budgetamount_tzs) as total_budget
   from budget 
   group by ExpenseCategory
   ) b
   left join
   (
   select 
   ExpenseCategory,
   sum(amount_tzs) as total_expenses
   from expenses
   group by ExpenseCategory
   )
   e on b.expensecategory = e.expensecategory
   order by budget_variance desc
   ;
    
    -- budget utilisation by category
      select b.ExpenseCategory,
b.total_budget,
    e.total_expenses,
  round(e.total_expenses / b.total_budget * 100, 2 ) as budget_percent
   from 
   (
   select 
   ExpenseCategory,
   sum(budgetamount_tzs) as total_budget
   from budget 
   group by ExpenseCategory
   ) b
   join
   (
   select 
   ExpenseCategory,
   sum(amount_tzs) as total_expenses
   from expenses
   group by ExpenseCategory
   )
   e on b.expensecategory = e.expensecategory
   order by budget_percent desc
   ;
   
  


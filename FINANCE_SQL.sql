create database insurance_project;
use insurance_project;
show tables;
select * from fees;
select * from brokerage;
select * from individual budgets;
select * from invoice;
select * from meeting;
select * from fees;

##1. No of Invoice by Accnt Exec ##
select Account_Executive,count(*) as Invoice_Number from invoice group by Account_Executive order by invoice_number desc;

##2. Yearly Meeting Count

select * from meeting;
describe meeting;

select count(Account_Executive) as No_Acct_Executive,
year(meeting_date) as Years
from meeting
group by years;

    
SELECT count(Account_Executive) as No_Acct_executive,YEAR(str_to_date(meeting_date,'%y-%m-%d')) as years FROM insurance_project.meeting group by years;

##3.1. Cross Sell--Target,Achive,new

SELECT 
    a.income_class,
    ROUND(SUM(a.Bro_amount), 2) 
    + ROUND(SUM(b.fees_amount), 2) 
    AS Achievement_sales
FROM  
(
    SELECT 
        income_class,
        ROUND(SUM(amount), 2) AS Bro_amount
    FROM 
        brokerage
    WHERE 
        income_class IN ('cross sell', 'new', 'renewal')
    GROUP BY 
        income_class
) a
INNER JOIN 
(
    SELECT 
        income_class,
        ROUND(SUM(amount), 2) AS fees_amount
    FROM 
        fees
    WHERE 
        income_class IN ('cross sell', 'new', 'renewal')
    GROUP BY 
        income_class
) b ON a.income_class = b.income_class
GROUP BY a.income_class
order by Achievement_sales;

SELECT 
    a.income_class,
    CONCAT(ROUND(
        (SUM(a.Bro_amount) + SUM(b.fees_amount)) * 100, 2), '%') AS Achievement_sales_Percentage
FROM  
(
    SELECT 
        income_class,
        ROUND(SUM(amount), 2) AS Bro_amount
    FROM 
        brokerage
    WHERE 
        income_class IN ('cross sell', 'new', 'renewal')
    GROUP BY 
        income_class
) a
INNER JOIN 
(
    SELECT 
        income_class,
        ROUND(SUM(amount), 2) AS fees_amount
    FROM 
        fees
    WHERE 
        income_class IN ('cross sell', 'new', 'renewal')
    GROUP BY 
        income_class
) b ON a.income_class = b.income_class
GROUP BY a.income_class
ORDER BY Achievement_sales_Percentage;



##3.2. New-Target,Achive,new

select income_class,
concat(round(sum((Amount)/1000000),2),"M") 
as Invoice_placed_sales
from invoice
where income_class 
in ('cross sell','new','renewal')
group by income_class;

##4. Stage Funnel by Revenue

select * from opportunity;

SELECT stage,
sum(revenue_amount) AS 
Revenue_by_stage
FROM opportunity
GROUP BY 1
ORDER BY Revenue_by_stage ASC ;

##5. No of meeting By Account Exe

Select * from Meeting;

SELECT Account_Executive
AS Executive_Names,
count(meeting_date) AS Num_Meeting
FROM meeting
GROUP BY Account_Executive
ORDER BY Num_Meeting ASC;

##6-Top Open Opportunity

Select * from opportunity;

# Total Opportunities

Select count(opportunity_id) 
As Total_Opportunities
from opportunity;

# Top 4 Opportunties by name

SELECT opportunity_name,
sum(revenue_amount) AS Revenue
FROM opportunity
GROUP BY 1
ORDER BY Revenue DESC
LIMIT 4;

# Open Opportunity

SELECT count(*) 
AS Open_oppotunity
FROM opportunity
WHERE 
stage 
IN ('Qualify Opportunity', 'Propose Solution');


# Negotiable opportunities

SELECT count(*) 
AS Negotiable_opportunites
FROM opportunity
WHERE stage = "Negotiate";
    




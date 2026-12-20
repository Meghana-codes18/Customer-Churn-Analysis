use CUSTOMERCHURN
--Total Customer Count
select COUNT(customerid)as tlt_cust
from [CUSTOMER CHURN];
--Task: Write an SQL query to retrieve only the following four columns from the CustomerChurn table:
-- customerID
--gender
--tenure
--Churn
select customerid,gender,tenure,churn
from [CUSTOMER CHURN];
--The Customer Retention team wants to identify customers who have left the telecom company.
select count(*)as Tlt_rows
from [CUSTOMER CHURN]
where churn=1;
--The telecom company wants to identify customers who are still using its services.
SELECT COUNT(*) AS TotalRows
FROM [CUSTOMER CHURN]
where churn=0;
---Count Customers by Churn Status
select churn,count(customerid)as totl_customers
from [CUSTOMER CHURN]
group by churn;
--Count Customers by Gender
select gender,count(customerid)as totl_customers
from [CUSTOMER CHURN]
group by gender;
--Count Customers by Contract Type
select contract,count(customerid)As tlt_custo
from [CUSTOMER CHURN]
group by Contract;
--Churn Count by Contract Type
select contract,count(contract)as tlt_contract
from [CUSTOMER CHURN]
where churn=1
group by Contract;
--Average Monthly Charges by Contract
select contract,round(AVG(monthlycharges),2)As avg_monthlycharges
from [CUSTOMER CHURN]
group by contract;
--Average Tenure by Churn Status
select churn,avg(tenure)As avg_tenure
from [CUSTOMER CHURN]
group by churn;
--Customer Count by Internet Service
select InternetService,count(customerid)As no_coustomer
from [CUSTOMER CHURN]
group by InternetService;
--Churn Count by Internet Service
select internetservice,count(churn)As no_churs
from [CUSTOMER CHURN]
where churn=1
group by InternetService;
--Customers by Payment Method
select paymentmethod,count(customerid)no_custom
from [CUSTOMER CHURN]
group by PaymentMethod;
--Churn Count by Payment Method
select paymentmethod,count(churn)no_churn
from [CUSTOMER CHURN]
where churn=1
group by PaymentMethod;
--Highest Monthly Charges
select max(monthlycharges)as hgh_monthlycharges
from [CUSTOMER CHURN];
--Lowest Monthly Charges
select min(monthlycharges)as low_monthlycharges
from [CUSTOMER CHURN];
--The management team wants to understand the shortest and longest customer relationships.
--1. Minimum customer tenure.
--2. Maximum customer tenure.
--3. Average customer tenure.
select min(tenure)as lowes_tenure,
max(tenure)As highest_tenure,
avg(tenure)as avg_tenure
from [CUSTOMER CHURN];
--Find customers whose monthly charges are greater than 100.
	SELECT
    customerID,
    ROUND(MonthlyCharges, 2) AS MonthlyCharges
FROM [CUSTOMER CHURN]
WHERE MonthlyCharges > 100;
--Sort Customers by Monthly Charges
select customerID,round(monthlycharges,2)
from [CUSTOMER CHURN]
order by MonthlyCharges desc;
--The company wants to identify customers who have stayed for more than 5 years.
select customerid,tenure
from [CUSTOMER CHURN]
where tenure>60 and churn=1;
--Average Monthly Charges by Gender
select gender,round(AVG(monthlycharges),2)as avg_monthcharges
from [CUSTOMER CHURN]
group by gender;
--Count Customers by Senior Citizen Status
select seniorcitizen,count(customerid)as no_custom
from [CUSTOMER CHURN]
group by SeniorCitizen;
--Task: Display:
--1. Senior citizen status as Senior Citizen or Non-Senior Citizen.
--2. Total number of customers in each category.
SELECT
    CASE
        WHEN SeniorCitizen = 1 THEN 'Senior Citizen'
        ELSE 'Non-Senior Citizen'
    END AS Category,
    COUNT(*) AS TotalCustomers
FROM [CUSTOMER CHURN]
GROUP BY SeniorCitizen;
--Task: Display:
--1. Contract type.
--2. Total customers.
--3. Churned customers.
--4. Churn rate as a percentage (rounded to 2 decimal places).
--1. Contract type.
--2. Total customers.
--3. Churned customers.
--4. Churn rate as a percentage (rounded to 2 decimal places).
SELECT
    Contract,
    COUNT(*) AS TotalCustomers,
    SUM(CAST(Churn AS INT)) AS ChurnedCustomers,
    ROUND(
        SUM(CAST(Churn AS INT)) * 100.0 / COUNT(*),
        2
    ) AS ChurnRate
FROM [CUSTOMER CHURN]
GROUP BY Contract
--The telecom company wants to identify which contract types have a high customer churn rate.
--Management wants to focus on contract categories where more than 25% of customers have left the company.
SELECT
    Contract,
    COUNT(*) AS TotalCustomers,
    SUM(CAST(Churn AS INT)) AS ChurnedCustomers,
    ROUND(
        SUM(CAST(Churn AS INT)) * 100.0 / COUNT(*),
        2
    ) AS ChurnRate
FROM [CUSTOMER CHURN]
GROUP BY Contract
HAVING
    SUM(CAST(Churn AS INT)) * 100.0 / COUNT(*) > 25
ORDER BY ChurnRate DESC;
--Write an SQL query to display:
--1. Customer tenure category.
--2. Total number of customers in each category.
--3. Number of churned customers in each category.
--New Customers: 0–12 months
--Growing Customers: 13–24 months
--Established Customers: 25–48 months
--Loyal Customers: 49–72 months
select
case
      when tenure between  0 and 12 then 'New Customers'
      when tenure between 13 and 24 then 'Growing Customers'
      when tenure between 25 and 48 then 'Established Customers'
      when tenure between 49 and 72 then 'Loyal Customers'
      end as tenure_category,
      count(*) as no_tenure_custom,
      sum(cast(churn as int))as churnedcustomers
      from [customer churn]
      where churn=1
      group by 
      case
      when tenure between  0 and 12 then 'New Customers'
      when tenure between 13 and 24 then 'Growing Customers'
      when tenure between 25 and 48 then 'Established Customers'
      when tenure between 49 and 72 then 'Loyal Customers'
      end  
     order by min(tenure);
--Write an SQL query to display:
--1. Customer ID.
--2. Internet Service.
--3. Phone Service.
--4. Online Security.
--5. Tech Support.
--Conditions:
--Display customers who have Internet Service.
--Display customers who have Phone Service.
--Sort the results by Customer ID.
select customerid,internetservice,phoneservice,
onlinesecurity,techsupport
from [CUSTOMER CHURN]
where internetservice<>'no' and
PhoneService=1
order by customerID;
--Write an SQL query to display:
--1. Internet Service type.
--2. Total number of Fiber Optic customers.
--3. Total number of churned customers.
--4. Churn rate as a percentage, rounded to 2 decimal places.
SELECT
    InternetService,
    COUNT(*) AS TotalCustomers,
    SUM(CAST(Churn AS INT)) AS ChurnedCustomers,
    ROUND(
        SUM(CAST(Churn AS INT)) * 100.0 / COUNT(*),
        2
    ) AS ChurnRate
FROM [CUSTOMER CHURN]
WHERE InternetService = 'Fiber optic'
GROUP BY InternetService
ORDER BY ChurnRate DESC;
--Write an SQL query to display:
--1. Payment method.
--2. Total number of customers.
--3. Total number of churned customers.
--4. Churn rate as a percentage, rounded to 2 decimal places.
select paymentmethod,count(customerid)as totalcustomer,
sum(cast(churn as int))as churnedcustomers,
round(
sum(cast(churn as int))*100/count(customerid),2
)as churnrate
from [customer churn]
group by paymentmethod
order by churnrate desc;
--Write an SQL query to display:
--1. Customer category (Senior Citizen / Non-Senior Citizen).
--2. Total number of customers.
--3. Total number of churned customers.
--4. Churn rate as a percentage, rounded to 2 decimal places.
SELECT
    CASE
        WHEN SeniorCitizen = 1 THEN 'Senior Citizen'
        ELSE 'Non-Senior Citizen'
    END AS CustomerCategory,

    COUNT(*) AS TotalCustomers,

    SUM(CAST(Churn AS INT)) AS ChurnedCustomers,

    ROUND(
        SUM(CAST(Churn AS INT)) * 100.0 / COUNT(*),
        2
    ) AS ChurnRate

FROM [CUSTOMER CHURN]
group by SeniorCitizen
order by  ChurnRate DESC;
--Write an SQL query to display:
--1. Monthly charges category.
--2. Total number of customers.
--3. Total number of churned customers.
--4. Churn rate as a percentage, rounded to 2 decimal places.
select 
case
      when MonthlyCharges <35 then 'Low Charges'
      when MonthlyCharges <70 then 'Medium Charges'
      else 'High Charges'
 end as Charges_category,
 count(customerid)as totalcustomer,
 sum(cast(churn as int))as churncustomers,
 round(
        sum(cast(churn as int))*100.0/count(customerid),2
  )as churnrate
  from [customer churn]
  group by
 case
      when MonthlyCharges <35 then 'Low Charges'
      when MonthlyCharges <70 then 'Medium Charges'
      else 'High Charges'
 end 

  order by churnrate  desc;
--The telecom company wants to identify customers who were paying high monthly charges and still left the company. 
--Management wants to understand this customer segment.
select customerid,contract,monthlycharges,tenure,Churn
from [CUSTOMER CHURN]
where churn=1and MonthlyCharges>70
 order by monthlycharges desc;
 --The telecom company wants to identify customers who have not subscribed to Online Security and analyze their churn status.
SELECT
    CustomerID,
    InternetService,
    OnlineSecurity,
    Contract,
    Churn
FROM [CUSTOMER CHURN]
WHERE OnlineSecurity = 0
ORDER BY Churn DESC;
--The telecom company wants to understand how customer churn varies across different 
--contract types and internet service categories.Management wants to identify which combinations have more churned customers.
select contract,
         internetservice,
count(customerid)As totalcustomers,
sum(cast(churn as int))as churncustomers,
round(
   sum(cast(churn as int))*100/count(customerid),2)
   as churnrate
   from [customer churn]
   group by contract,internetservice
   order by churnrate desc;
--Question 36: Identify Contract and Internet Service Groups with More Than 100 Churned Customers
select contract,internetservice,
sum(cast(churn as int))as churncustomer
from [CUSTOMER CHURN]
group by Contract,InternetService
having sum(cast(churn as int))>100;
--Q37 — Find customer groups with an average monthly charge above ₹70.
SELECT
    Contract,
    InternetService,
    AVG(MonthlyCharges) AS Avg_MonthlyCharges,
    COUNT(*) AS TotalCustomers
FROM [CUSTOMER CHURN]
GROUP BY Contract, InternetService
HAVING AVG(MonthlyCharges) > 70
ORDER BY Avg_MonthlyCharges DESC;
--The company wants to identify customers who have spent more than the average total amount.
SELECT
    CustomerID,
    Tenure,
    TotalCharges
FROM [CUSTOMER CHURN]
WHERE TotalCharges >
(
    SELECT round(AVG(TotalCharges),2)
    FROM [CUSTOMER CHURN]
)
ORDER BY TotalCharges DESC;
--The company wants to identify customers who have stayed longer than the average customer.
select customerid,tenure,contract
from [CUSTOMER CHURN]
where tenure>(select avg(tenure)As avg_tenure from [CUSTOMER CHURN])
ORDER BY Tenure DESC;
--Find customers whose MonthlyCharges are higher than the average charges of their own Contract type.
SELECT
    CustomerID,
    Contract,
    MonthlyCharges
FROM [CUSTOMER CHURN] AS C1
WHERE MonthlyCharges > (
    SELECT AVG(MonthlyCharges)
    FROM [CUSTOMER CHURN] AS C2
    WHERE C2.Contract = C1.Contract
)
ORDER BY MonthlyCharges DESC;
--Find customers who have higher MonthlyCharges than the average of all customers using the same InternetService.
select customerid,InternetService
from [CUSTOMER CHURN] as c1
where MonthlyCharges>(select avg(monthlycharges)As avg_monthly_charges from [CUSTOMER CHURN] as c2
where c1.InternetService=c2.InternetService)
ORDER BY MonthlyCharges DESC;
--Find customers whose TotalCharges are above the average TotalCharges of their own Contract type.
select customerid,contract,totalcharges
from [CUSTOMER CHURN] as c1
where TotalCharges>(select AVG(totalcharges)As avg_tlt_charge from [CUSTOMER CHURN] as c2
where c1.Contract=c2.Contract)
order by totalcharges desc;
--The company wants to analyse customer details alongside their churn status.
SELECT
    C.CustomerID,
    C.Gender,
    C.Contract,
    D.Churn
FROM CustomerDetails AS C
INNER JOIN [CUSTOMER CHURN] AS D
    ON C.CustomerID = D.CustomerID;

SELECT
    CustomerID,
    Gender,
    Contract
INTO CustomerDetails
FROM [CUSTOMER CHURN];
--The company wants to identify customers in the original table who are missing from CustomerDetails.
SELECT
    C.CustomerID,
    C.Gender,
    C.Contract
FROM [CUSTOMER CHURN] AS C
LEFT JOIN CustomerDetails AS D
    ON C.CustomerID = D.CustomerID
WHERE D.CustomerID IS NULL;
--Window Function: Rank customers by MonthlyCharges
select customerid,
rank()over(order by monthlycharges desc)as mon_charges
from [CUSTOMER CHURN];
--The company wants to rank customers by their total charges.
select customerid,totalcharges,
DENSE_RANK()over(order by totalcharges)As den_rnk 
from [customer churn];
--The company wants to assign a unique serial number to every customer based on their tenure.
select customerid,tenure,
ROW_NUMBER()over(order by tenure)As row_rnk
from [CUSTOMER CHURN];
--The telecom company wants to identify its top 10 customers who generate the highest monthly charges.
select top 10 customerid,monthlycharges
from [CUSTOMER CHURN]
order by monthlycharges desc;
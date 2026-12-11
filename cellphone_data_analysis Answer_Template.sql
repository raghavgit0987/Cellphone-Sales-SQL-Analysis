--SQL Advance Case Study


--Q1--BEGIN 

select distinct state from dim_location
inner join fact_transactions
on dim_location.IDLocation=fact_transactions.IDLocation
inner join dim_date
on dim_date.date=fact_transactions.date
where YEAR>=2005


	

--Q1--END

--Q2--BEGIN
	
select top 1 state, sum(quantity) as total_quantity from fact_transactions
inner join dim_location
on fact_transactions.IDLocation=dim_location.IDLocation
inner join dim_model
on dim_model.IDModel=fact_transactions.IDModel
inner join dim_manufacturer
on dim_manufacturer.IDManufacturer=dim_model.IDmanufacturer
where country='US' and Manufacturer_Name ='Samsung'
group by state
order by total_quantity desc


--Q2--END

--Q3--BEGIN      
select model_name, count(Model_Name) as NO_OF_TRANSACTIONS, zipcode, state from dim_location as l
inner join fact_transactions as t
on l.IDLocation=t.IDLocation
inner join dim_model m
on m.IDModel=t.IDmodel
group by zipcode, state, model_name


--Q3--END

--Q4--BEGIN
select top 1 model_name, unit_price from dim_model as m
order by unit_price asc







--Q4--END

--Q5--BEGIN

select top 5  Manufacturer_Name, m.IDManufacturer, sum(quantity) as Total_Sales from fact_transactions as t
inner join dim_model as m
on t.IDModel=m.IDModel
inner join dim_manufacturer as manu
on m.IDManufacturer=manu.IDManufacturer
group by manufacturer_name, m.IDManufacturer
order by sum(quantity) desc


select Manufacturer_Name, m.IDManufacturer, t.IDModel, m.Model_Name, avg(totalprice/quantity) as average_price from fact_transactions t
inner join dim_model m
on t.IDModel=m.IDModel
inner join dim_manufacturer as manu
on m.IDManufacturer=manu.IDManufacturer
where m.IDManufacturer in (select top 5 m.IDManufacturer from dim_model m
inner join fact_transactions as t
on m.IDModel=t.IDModel
inner join dim_manufacturer as manu
on m.IDManufacturer=manu.IDManufacturer
group by m.IDManufacturer
order by sum(quantity) desc)
group by Manufacturer_Name, m.IDManufacturer,t.IDModel, m.Model_Name
order by average_price desc











--Q5--END

--Q6--BEGIN

select Customer_Name, avg(totalprice) as avg_amt_spent from fact_transactions t
inner join dim_customer c
on c.IDCustomer=t.IDCustomer
where year(date)=2009
group by Customer_Name
having avg(totalprice)>500
order by avg_amt_spent desc












--Q6--END
	
--Q7--BEGIN  

select IDModel, Model_Name from (select top 5 with TIES m.IDModel, Model_Name, sum(quantity) as total_quantity from fact_transactions t
inner join dim_model m
on t.IDModel=m.IDModel
where year(date) = 2008
group by m.IDModel, Model_Name
order by total_quantity desc) as T2008

intersect

select IDModel, Model_Name from
(select top 5 with TIES m.IDModel, Model_Name, sum(quantity) as total_quantity from fact_transactions t
inner join dim_model m
on t.IDModel=m.IDModel
where year(date) = 2009
group by m.IDModel, Model_Name
order by total_quantity desc) as T2009

intersect

select IDModel, Model_Name from 
(select top 5 with TIES m.IDModel, Model_Name, sum(quantity) as total_quantity from fact_transactions t
inner join dim_model m
on t.IDModel=m.IDModel
where year(date) = 2010
group by m.IDModel, Model_Name
order by total_quantity desc) as T2010



	
















--Q7--END	
--Q8--BEGIN

select * from (
select top 1 with TIES year(date) as sales_year, m.IDManufacturer, manu.manufacturer_name, sum(totalprice) as total_quantity from fact_transactions t
inner join dim_model m
on t.IDModel=m.IDModel
inner join dim_manufacturer manu
on manu.IDManufacturer= m.IDManufacturer
where year(date)=2009
GROUP BY m.IDManufacturer, manu.manufacturer_name, year(date)
having sum(totalprice) < (select top 1 WITH TIES sum(totalprice) as total_quantity from fact_transactions t
inner join dim_model m
on t.IDModel=m.IDModel
inner join dim_manufacturer manu
on manu.IDManufacturer= m.IDManufacturer
where year(date)=2009
group by m.IDManufacturer, manu.manufacturer_name
order by sum(totalprice) desc)
order by sum(totalprice) desc) as T2009

union all

select * from (

select top 1 with TIES year(date) as sales_year, m.IDManufacturer, manu.manufacturer_name, sum(totalprice) as total_quantity from fact_transactions t
inner join dim_model m
on t.IDModel=m.IDModel
inner join dim_manufacturer manu
on manu.IDManufacturer= m.IDManufacturer
where year(date)=2010
GROUP BY m.IDManufacturer, manu.manufacturer_name, year(date)
having sum(totalprice) < (select top 1 WITH TIES sum(totalprice) as total_quantity from fact_transactions t
inner join dim_model m
on t.IDModel=m.IDModel
inner join dim_manufacturer manu
on manu.IDManufacturer= m.IDManufacturer
where year(date)=2010
group by m.IDManufacturer, manu.manufacturer_name
order by sum(totalprice) desc)
order by sum(totalprice) desc) as T2010



--Q8--END
--Q9--BEGIN
	
select m.IDManufacturer, Manufacturer_Name from fact_transactions t
inner join dim_model m
on t.IDModel=m.idmodel
inner join dim_manufacturer as manu
on manu.IDmanufacturer=m.idmanufacturer
where year(date)=2010
group by m.IDManufacturer, Manufacturer_Name
having Manufacturer_Name not in (select Manufacturer_Name from fact_transactions t
inner join dim_model m
on t.IDModel=m.idmodel
inner join dim_manufacturer as manu
on manu.IDmanufacturer=m.idmanufacturer
where year(date)=2009
group by Manufacturer_Name)


















--Q9--END

--Q10--BEGIN

select c.IDCustomer, Customer_Name, year(date) as sales_year, sum(totalprice) as total_spend,AVG(quantity) as avg_quantity, AVG(totalprice) as avg_spend,
LAG(avg(TotalPrice)) OVER
   (  PARTITION BY c.IDCustomer
        ORDER BY year(date)) AS Previous_Year_Spend, (LAG(avg(TotalPrice)) OVER
   (  PARTITION BY c.IDCustomer
        ORDER BY year(date)) - AVG(totalprice))/LAG(avg(TotalPrice)) OVER
   (  PARTITION BY c.IDCustomer
        ORDER BY year(date))*-100 as P_CHANGE from FACT_TRANSACTIONS as t
inner join dim_customer as c
on t.IDCustomer=c.IDCustomer
where c.IDCustomer in (select top 100 c.IDCustomer from dim_customer c
inner join FACT_TRANSACTIONS t
on c.IDCustomer=t.IDCustomer
group by c.IDCustomer
order by sum(totalprice) desc)
group by c.IDCustomer, Customer_Name, year(date)
order by c.IDCustomer, year(date)


















--Q10--END
	
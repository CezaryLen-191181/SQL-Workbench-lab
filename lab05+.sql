-- ~~~~~~~~~~~~~~ LAB 05 ~~~~~~~~~~~~~~~~


-- zadanie 5.1

create table CLIENT as select * from company_2025.CLIENT; 
create table `ORDER` as select * from company_2025.`ORDER`;
create table EMPLOYEE as select * from company_2025.EMPLOYEE;

select * from `ORDER`;

select * from `ORDER` where ORDER_STATUS = 5;

select ORDER_ID, ORDER_STATUS from `ORDER` where CLIENT_ID in (1,3,5);

-- zadanie 5.2

select * from EMPLOYEE where FIRST_NAME = 'Agnieszka' and pensja = 3900;

select * from EMPLOYEE where pensja between 5000 and 7000;

select * from CLIENT where SHORT_NAME like "%eco%" and IS_COMPANY = 1;

-- zadanie 5.3

select * from `ORDER` where month(ORDER_DATE) in (6,7);

select * from CLIENT where TAX_IDENTIFIER is not null 
order by SHORT_NAME asc;

select * from EMPLOYEE order by BIRTH_DATE asc limit 5;

-- zadanie 5.4

select distinct FIRST_NAME from EMPLOYEE order by FIRST_NAME asc;

select concat(FIRST_NAME, ' - ', LAST_NAME) as `Imie - Nazwisko` from EMPLOYEE 
where LAST_NAME like 'Ko%';

select LAST_NAME, pensja from EMPLOYEE 
where year(DATE_OF_EMPLOYMENT) between 2010 and 2014 
order by DATE_OF_EMPLOYMENT asc;

-- zadanie 5.5

select pensja, pensja * 0.75 as pensja_netto, pensja * 0.25 as kwota_podatku from EMPLOYEE 
order by pensja asc;

select * from CLIENT where TAX_IDENTIFIER is null;

select SHORT_NAME from CLIENT where FULL_NAME like 'K%' or '%ski'
order by SHORT_NAME desc;

-- ~~~~~~~~~~~~~~ LAB 06 ~~~~~~~~~~~~~~~~

create table DEPARTMENT as select * from company_2025.DEPARTMENT; 
create table JOB_POSITION as select * from company_2025.JOB_POSITION; 

-- zadanie 6.1

select avg(pensja) from EMPLOYEE;

select avg(pensja), count(*), JOB_POSITION_ID from EMPLOYEE group by JOB_POSITION_ID;

select avg(year(current_date()) - year(BIRTH_DATE)) , DEPARTMENT_ID from EMPLOYEE group by DEPARTMENT_ID;

-- zadanie 6.2

select sum(pensja) as `suma`, DEPARTMENT_ID from EMPLOYEE group by DEPARTMENT_ID order by `suma` desc;

select avg(pensja), count(*), JOB_POSITION_ID from EMPLOYEE 
group by JOB_POSITION_ID having count(*) >=3 and avg(pensja) > 3000; 

select count(distinct pensja) as `rozne`, DEPARTMENT_ID from EMPLOYEE group by DEPARTMENT_ID
order by rozne asc;

-- zadanie 6.3

select DEPARTMENT_NAME, count(*) from DEPARTMENT natural join EMPLOYEE 
group by DEPARTMENT_NAME;

select DEPARTMENT_NAME, group_concat(FIRST_NAME,' ', LAST_NAME) from DEPARTMENT 
natural join EMPLOYEE group by DEPARTMENT_NAME;

-- zadanie 6.4

select LAST_NAME, POSITION_NAME from EMPLOYEE natural join JOB_POSITION 
where year(BIRTH_DATE) between 1989 and 2000;

select FIRST_NAME, LAST_NAME from EMPLOYEE natural join JOB_POSITION where POSITION_NAME = 'Magazynier'
order by BIRTH_DATE desc limit 5;

select concat(c1.CLIENT_ID, ' ', c1.SHORT_NAME, ' - ' ,c2.SHORT_NAME , ' ', c2.CLIENT_ID) 
from CLIENT c1 join CLIENT c2 on c1.CLIENT_ID +5 = c2.CLIENT_ID;

-- zadanie 6.5

select POSITION_NAME from JOB_POSITION;

select jp.POSITION_NAME, CONCAT(c1.FIRST_NAME, ' ', c1.LAST_NAME, ' - ', c1.BIRTH_DATE), d1.DEPARTMENT_NAME,
CONCAT(c2.FIRST_NAME, ' ', c2.LAST_NAME, ' - ', c2.BIRTH_DATE), d2.DEPARTMENT_NAME
from EMPLOYEE c1 join EMPLOYEE c2 on c1.JOB_POSITION_ID = c2.JOB_POSITION_ID 
join JOB_POSITION jp on jp.JOB_POSITION_ID = c1.JOB_POSITION_ID 
join DEPARTMENT d1 on c1.DEPARTMENT_ID = d1.DEPARTMENT_ID
join DEPARTMENT d2 on c2.DEPARTMENT_ID = d2.DEPARTMENT_ID 
where c1.BIRTH_DATE = (select min(min.BIRTH_DATE) from EMPLOYEE min where min.JOB_POSITION_ID = c1.JOB_POSITION_ID)
and c2.BIRTH_DATE = (select max(max.BIRTH_DATE) from EMPLOYEE max where max.JOB_POSITION_ID = c2.JOB_POSITION_ID)
order by POSITION_NAME;

-- ~~~~~~~~~~~~~~ LAB 07 ~~~~~~~~~~~~~~~~

create table INVENTORY as select * from company_2025.INVENTORY;
create table UOM as select * from company_2025.UNIT_OF_MEASUREMENT;
create table ORDER_POSITION as select * from company_2025.ORDER_POSITION;
create table PRODUCT as select * from company_2025.PRODUCT;

-- zadanie 7.1

select c.* from CLIENT c left join `ORDER` o on c.CLIENT_ID = o.CLIENT_ID where o.ORDER_ID IS NULL;
select * from CLIENT where CLIENT_ID not in
(select CLIENT_ID from `ORDER`); 

select u.UNIT_NAME from INVENTORY i right join UOM u on i.UNIT_ID = u.UNIT_ID where i.UNIT_ID is null;

select ROUND(avg(SELL_PRICE - PURCHASE_PRICE),2) as roznica, PRODUCT_NAME from PRODUCT 
natural join ORDER_POSITION 
group by PRODUCT_ID, PRODUCT_NAME order by roznica desc;

-- zadanie 7.2
select distinct(DEPARTMENT_NAME) from DEPARTMENT natural join EMPLOYEE 
where EMPLOYEE_NAME in (select EMPLOYEE_ID from `ORDER`);

select SELL_PRICE, DEPARTMENT_NAME from DEPARTMENT natural join ORDER_POSITION;

-- ~~~~~~~~~~~~~~ LAB 08 ~~~~~~~~~~~~~~~~

use company_2025;

-- zadanie 8.1

select
	c.FULL_NAME,
    ca.STREET,
    char_length(ca.STREET),
    left(ca.STREET, 5)
from CLIENT c natural join CLIENT_ADDRESS ca;

select 
	c.SHORT_NAME, 
    a.ADDRESS_TYPE_NAME 
from CLIENT c 
left join CLIENT_ADDRESS ca on c.CLIENT_ID = ca.CLIENT_ID
left join ADDRESS_TYPE a on ca.ADDRESS_TYPE = a.ADDRESS_TYPE_ID;

select
	p.PRODUCT_NAME, 
    cat.CATEGORY_NAME,
    left(p.PRODUCT_NAME, 3)
from PRODUCT p NATURAL join CATEGORY cat;

select
	distinct(p.PRODUCT_NAME),
    p.DESCRIPTION
from PRODUCT p inner join ORDER_POSITION op on p.PRODUCT_ID = op.PRODUCT_ID;

-- zadanie 8.2

select 
	c.SHORT_NAME,
    concat(o.ORDER_NUMBER, ' | ', o.ORDER_DATE) as 'numer i data',
    datediff(current_date, o.ORDER_DATE) as dni
from CLIENT c inner join  `ORDER` o on c.CLIENT_ID = o.ORDER_ID;

select
	o.ORDER_NUMBER,
    date_add(o.ORDER_DATE, INTERVAL 14 DAY)
from `ORDER` o inner join ORDER_STATUS os on o.ORDER_STATUS = os.STATUS_ID
where os.STATUS_NAME not in ('Zwrocone', 'Zamkniete');
    
select
	e.FIRST_NAME,
    e.LAST_NAME,
    e.DATE_OF_EMPLOYMENT,
    dayname(e.DATE_OF_EMPLOYMENT),
    d.DEPARTMENT_NAME
from EMPLOYEE e left join DEPARTMENT d on e.DEPARTMENT_ID = d.DEPARTMENT_ID;

select
	c.FULL_NAME,
    datediff(max(o.ORDER_DATE), min(o.ORDER_DATE)) as 'roznica dni'
from CLIENT c left join `ORDER` o on c.CLIENT_ID = o.CLIENT_ID
group by c.FULL_NAME;

-- zadanie 8.3

select
	c.SHORT_NAME,
    group_concat(concat(ca.STREET, ' ',ca.POSTAL_CODE,' ', ca.CITY) separator ',    ') as adresy
from CLIENT c left join CLIENT_ADDRESS ca on c.CLIENT_ID = ca.CLIENT_ID
group by c.SHORT_NAME;

select distinct
	concat(ca.CITY, ', ',left(ca.POSTAL_CODE, 2)) as miastokod
from CLIENT_ADDRESS ca
order by miastokod;

-- ~~~~~~~~~~~~~~ LAB 09 ~~~~~~~~~~~~~~~~

use company_2025;

-- zadanie 9.1

select
    dense_rank() over(
		order by pensja desc),
	FIRST_NAME,
    LAST_NAME,
    pensja
from EMPLOYEE;

-- zadanie 9.2

select     
    SUM(pensja) OVER () AS calkowita_suma_pensji
from EMPLOYEE;

-- zadanie 9.3

select
	e.LAST_NAME,
    p.PRODUCT_NAME,
    SUM(op.AMOUNT * op.SELL_PRICE) OVER (PARTITION BY EMPLOYEE_ID, SELL_PRICE) as suma,
    dense_rank() over( order by op.AMOUNT * op.SELL_PRICE desc) as ranking,
    concat(op.AMOUNT,'  -  ',op.SELL_PRICE) as ilosc_cena
from EMPLOYEE e left join `ORDER` o on e.EMPLOYEE_NAME = o.EMPLOYEE_ID 
natural join ORDER_POSITION op natural join PRODUCT p;

-- zadanie 9.4

select
	op.POSITION_ID,
    e.LAST_NAME, 
    p.PRODUCT_NAME,
	
from ORDER_POSITION op natural join `ORDER` natural join EMPLOYEE e natural join PRODUCT p




-- do dokonczenia zad 3 lab 08  i lab 07 od zad 2
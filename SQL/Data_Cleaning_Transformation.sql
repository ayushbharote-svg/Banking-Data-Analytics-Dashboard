use bank_database;

show tables;

select * from `account`;
select * from card;
select * from `client`;
select * from disposition;
select * from district;
select * from loan;
select * from `order`;
select * from transactions;

################################################### DATA CLEANING #############################################
set session sql_mode = "";

select * from transactions 
where bank = ""; 

select count(*) from transactions
where bank = "";

select  year(`date`), count(*) as total_blank
from transactions
where bank = ""
group by year(`date`);


select date_add(`date`, interval 1  year) from transactions;

update transactions
set `date` = date_add(`date`, interval 1  year);

-- 2017 bank = ADB bank 

select * from transactions
where bank = "" and year(`date`) = 2017;

update transactions
set bank = "ADB bank"
where bank = "" and year(`date`) = 2017;

-- replacing the null values of bank column for 2018 with "Southern bank"
select * from transactions
where bank = "" and year(`date`) = 2018;

update transactions
set bank = "Southern bank"
where bank = "" and year(`date`) = 2018;

-- replacing the null values of bank column for 2019 with "Northern bank"
select * from transactions
where bank = "" and year(`date`) = 2019;

update transactions
set bank = "Northern bank"
where bank = "" and year(`date`) = 2019;
 
 -- 2020
 select * from transactions
where bank = "" and year(`date`) = 2020;
 
-- replacing the null values of bank column for 2021 with "DBS bank"
select * from transactions
where bank = "" and year(`date`) = 2021;

update transactions
set bank = "Northern bank"
where bank = "" and year(`date`) = 2021;

-- replacing the null values of bank column for 2022 with "SKY bank"
select * from transactions
where bank = "" and year(`date`) = 2022;

update transactions
set bank = "SKY bank"
where bank = "" and year(`date`) = 2022;

# check point 

select count(*) from transactions
where bank = "";

select  year(`date`), count(*) as total_blank
from transactions
where bank = ""
group by year(`date`);

## clients table 
select * from `client`;

# calculate the age of the client till the 2022

alter table `client`
add column age smallint after Birth_date;

select max(`date`) into @Max_date from transactions;

select @Max_date;

select timestampdiff(year, birth_date, @Max_date ) as age from `client`;

update `client` 
set age = timestampdiff(year, birth_date, @Max_date );

############################card table###############################

select * from card;

select distinct year(issued) from card;

/*update card 
set issued = date_add(issued , interval 1 year);*/


##########################################################################################################################################################
DROP TABLE IF EXISTS demographic_data_kpi;

CREATE TABLE demographic_data_kpi AS
SELECT
    D.DISTRICT_NAME,
    D.AVERAGE_SALARY,
    ROUND(AVG(C.AGE), 2) AS avg_age,
    COUNT(DISTINCT C.CLIENT_ID) AS total_client,

    SUM(CASE WHEN LOWER(C.SEX) = 'male'
        THEN 1 ELSE 0 END) AS Male_client,

    SUM(CASE WHEN LOWER(C.SEX) = 'female'
        THEN 1 ELSE 0 END) AS female_client,

    ROUND(
        SUM(CASE WHEN LOWER(C.SEX) = 'female'
            THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(
            SUM(CASE WHEN LOWER(C.SEX) = 'male'
                THEN 1 ELSE 0 END), 0
        ),
        2
    ) AS Male_Female_Ratio_Per

FROM Client C
INNER JOIN district D
    ON C.district_id = D.district_code

GROUP BY
    D.DISTRICT_NAME,
    D.AVERAGE_SALARY;

SELECT * FROM demographic_data_kpi;
####################################################################################################################################
DROP TABLE IF EXISTS ACC_LATEST_TXNS_WITH_BALANCE;

CREATE TABLE ACC_LATEST_TXNS_WITH_BALANCE AS

SELECT
    ACCOUNT_ID,
    TXN_YEAR,
    TXN_MONTH,
    LATEST_TXN_DATE,
    BALANCE,
    BANK,
    ACCOUNT_TYPE

FROM
(
    SELECT
        T.ACCOUNT_ID,
        YEAR(T.DATE) AS TXN_YEAR,
        MONTH(T.DATE) AS TXN_MONTH,
        T.DATE AS LATEST_TXN_DATE,
        T.BALANCE,
        T.BANK,
        A.ACCOUNT_TYPE,

        ROW_NUMBER() OVER (
            PARTITION BY
                T.ACCOUNT_ID,
                YEAR(T.DATE),
                MONTH(T.DATE)
            ORDER BY
                T.DATE DESC,
                T.TRANS_ID DESC
        ) AS RN

    FROM TRANSACTIONS T

    LEFT JOIN `ACCOUNT` A
        ON T.ACCOUNT_ID = A.ACCOUNT_ID

) X

WHERE RN = 1;

SELECT * FROM ACC_LATEST_TXNS_WITH_BALANCE;
#########################################################################################################################################
DROP TABLE IF EXISTS BANKING_KPI;

CREATE TABLE BANKING_KPI AS

WITH TXN_SUMMARY AS
(
    SELECT
        YEAR(T.DATE) AS TXN_YEAR,
        MONTH(T.DATE) AS TXN_MONTH,
        T.BANK,
        A.ACCOUNT_TYPE,

        COUNT(DISTINCT T.ACCOUNT_ID) AS TOT_ACCOUNT,

        COUNT(DISTINCT T.TRANS_ID) AS TOT_TXNS,

        SUM(
            CASE WHEN LOWER(T.TYPE) = 'credit'
                THEN 1 ELSE 0 END
        ) AS DEPOSIT_COUNT,

        SUM(
            CASE WHEN LOWER(T.TYPE) = 'withdrawal'
                THEN 1 ELSE 0 END
        ) AS WITHDRAWAL_COUNT,

        ROUND(
            SUM(CASE WHEN LOWER(T.TYPE) = 'credit'
                THEN 1 ELSE 0 END) * 100.0 /
            NULLIF(COUNT(DISTINCT T.TRANS_ID), 0),
            2
        ) AS DEPOSIT_PERC,

        ROUND(
            SUM(CASE WHEN LOWER(T.TYPE) = 'withdrawal'
                THEN 1 ELSE 0 END) * 100.0 /
            NULLIF(COUNT(DISTINCT T.TRANS_ID), 0),
            2
        ) AS WITHDRAWAL_PERC

    FROM TRANSACTIONS T

    LEFT JOIN `ACCOUNT` A
        ON T.ACCOUNT_ID = A.ACCOUNT_ID

    GROUP BY
        YEAR(T.DATE),
        MONTH(T.DATE),
        T.BANK,
        A.ACCOUNT_TYPE
),

BALANCE_SUMMARY AS
(
    SELECT
        TXN_YEAR,
        TXN_MONTH,
        BANK,
        ACCOUNT_TYPE,

        COUNT(DISTINCT ACCOUNT_ID) AS BALANCE_ACCOUNT_COUNT,

        SUM(BALANCE) AS TOT_BALANCE,

        ROUND(
            SUM(BALANCE) /
            NULLIF(COUNT(DISTINCT ACCOUNT_ID), 0),
            2
        ) AS AVG_BALANCE

    FROM ACC_LATEST_TXNS_WITH_BALANCE

    GROUP BY
        TXN_YEAR,
        TXN_MONTH,
        BANK,
        ACCOUNT_TYPE
)

SELECT
    T.TXN_YEAR,
    T.TXN_MONTH,
    T.BANK,
    T.ACCOUNT_TYPE,

    T.TOT_ACCOUNT,
    T.TOT_TXNS,
    T.DEPOSIT_COUNT,
    T.WITHDRAWAL_COUNT,

    COALESCE(B.TOT_BALANCE, 0) AS TOT_BALANCE,

    T.DEPOSIT_PERC,
    T.WITHDRAWAL_PERC,

    COALESCE(B.AVG_BALANCE, 0) AS AVG_BALANCE,

    ROUND(
        T.TOT_TXNS /
        NULLIF(T.TOT_ACCOUNT, 0),
        0
    ) AS TPA

FROM TXN_SUMMARY T

LEFT JOIN BALANCE_SUMMARY B
    ON T.TXN_YEAR = B.TXN_YEAR
    AND T.TXN_MONTH = B.TXN_MONTH
    AND T.BANK <=> B.BANK
    AND T.ACCOUNT_TYPE <=> B.ACCOUNT_TYPE

ORDER BY
    T.TXN_YEAR,
    T.TXN_MONTH,
    T.BANK,
    T.ACCOUNT_TYPE;

SELECT * FROM BANKING_KPI;

#################################################
## A. Check row counts
SELECT COUNT(*) AS TOTAL_ROWS
FROM demographic_data_kpi;

SELECT COUNT(*) AS TOTAL_ROWS
FROM ACC_LATEST_TXNS_WITH_BALANCE;

SELECT COUNT(*) AS TOTAL_ROWS
FROM BANKING_KPI;


## B. Check duplicate account-month records in the balance table
SELECT
    ACCOUNT_ID,
    TXN_YEAR,
    TXN_MONTH,
    COUNT(*) AS DUPLICATE_COUNT
FROM ACC_LATEST_TXNS_WITH_BALANCE
GROUP BY ACCOUNT_ID, TXN_YEAR, TXN_MONTH
HAVING COUNT(*) > 1;

##C. Check monthly banking KPIs
SELECT *
FROM BANKING_KPI
ORDER BY TXN_YEAR, TXN_MONTH, BANK, ACCOUNT_TYPE;

##D. Check missing or invalid values
SELECT *
FROM BANKING_KPI
WHERE TOT_ACCOUNT = 0
   OR TOT_TXNS = 0
   OR TOT_BALANCE < 0;
   
   
   
'5. Important notes for your Power BI project
- TOT_ACCOUNT: account count within each year, month, bank and account-type group.
- TOT_TXNS: distinct transaction count.
- TOT_BALANCE: latest monthly balance summed across accounts in that group.
- AVG_BALANCE: average of those latest account balances.
- DEPOSIT_PERC and WITHDRAWAL_PERC: percentages of transaction counts, not monetary amounts.
- TPA: transactions per account.'

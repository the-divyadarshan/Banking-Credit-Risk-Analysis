CREATE DATABASE Banking_Credit_Risk;

USE Banking_Credit_Risk;

SELECT COUNT(*) AS Total_Customers
FROM banking_credit_risk_cleaned;

SELECT TOP 10 *
FROM banking_credit_risk_cleaned;

--Overall portfolio analysis

SELECT
    COUNT(*) AS Total_Customers,
    SUM(loan_amnt) AS Total_Loan_Amount,
    AVG(loan_amnt) AS Average_Loan_Amount,
    SUM(CASE WHEN loan_status = 1 THEN 1 ELSE 0 END) AS Default_Customers,
    SUM(CASE WHEN loan_status = 0 THEN 1 ELSE 0 END) AS Non_Default_Customers,
    CAST(
        AVG(CAST(loan_status AS FLOAT)) * 100
        AS DECIMAL(10,2)
    ) AS Default_Rate_Percentage
FROM banking_credit_risk_cleaned;

--Default analysis by loan grade

SELECT
    loan_grade,
    COUNT(*) AS Total_Customers,
    SUM(CAST(loan_status AS INT)) AS Default_Customers,
    CAST(
        AVG(CAST(loan_status AS FLOAT)) * 100
        AS DECIMAL(10,2)
    ) AS Default_Rate
FROM banking_credit_risk_cleaned
GROUP BY loan_grade
ORDER BY Default_Rate DESC;

--Default analysis by loan purpose

SELECT
    loan_intent,
    COUNT(*) AS Total_Customers,
    SUM(CAST(loan_status AS INT)) AS Default_Customers,
    CAST(
        AVG(CAST(loan_status AS FLOAT)) * 100
        AS DECIMAL(10,2)
    ) AS Default_Rate
FROM banking_credit_risk_cleaned
GROUP BY loan_intent
ORDER BY Default_Rate DESC;

--Default analysis by home ownership

SELECT
    person_home_ownership,
    COUNT(*) AS Total_Customers,
    SUM(CAST(loan_status AS INT)) AS Default_Customers,
    CAST(
        AVG(CAST(loan_status AS FLOAT)) * 100
        AS DECIMAL(10,2)
    ) AS Default_Rate
FROM banking_credit_risk_cleaned
GROUP BY person_home_ownership
ORDER BY Default_Rate DESC;

--Previous default history analysis

SELECT
    cb_person_default_on_file AS Previous_Default_History,
    COUNT(*) AS Total_Customers,
    SUM(CAST(loan_status AS INT)) AS Default_Customers,
    CAST(
        AVG(CAST(loan_status AS FLOAT)) * 100
        AS DECIMAL(10,2)
    ) AS Default_Rate
FROM banking_credit_risk_cleaned
GROUP BY cb_person_default_on_file
ORDER BY Default_Rate DESC;

--Identify potentially high-risk customers

SELECT
    person_age,
    person_income,
    loan_amnt,
    loan_int_rate,
    loan_percent_income,
    loan_grade,
    cb_person_default_on_file,
    loan_status
FROM banking_credit_risk_cleaned
WHERE loan_int_rate > 16
  AND loan_percent_income > 0.40
  AND cb_person_default_on_file = 1
ORDER BY loan_percent_income DESC;

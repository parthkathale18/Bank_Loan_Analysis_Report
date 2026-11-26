select * from dbo.bank_loan_data;

-- KPI’s:

-- 1) Total Loan Applications
select Count(id) as Total_Applications
from bank_loan_data;

-- 2) MTD Loan Applications
SELECT COUNT(id) AS MTD_Total_Loan_Applications FROM bank_loan_data
WHERE MONTH(issue_date) = 12 AND Year(issue_date) = 2021;

-- 3) PMTD Loan Applications
SELECT COUNT(id) AS PTMD_Total_Loan_Applications FROM bank_loan_data
WHERE MONTH(issue_date) = 11 AND Year(issue_date) = 2021;

-- 4) Total Funded Amount
SELECT SUM(loan_amount) AS Total_Funded_Amount FROM bank_loan_data;

-- 5) MTD Total Funded Amount
SELECT SUM(loan_amount) AS MTD_Total_Funded_Loan_Amount FROM bank_loan_data
WHERE MONTH(issue_date) = 12 AND Year(issue_date) = 2021;

-- 6) PMTD Total Funded Amount
SELECT SUM(loan_amount) AS PMTD_Total_Funded_Loan_Amount FROM bank_loan_data
WHERE MONTH(issue_date) = 11 AND Year(issue_date) = 2021;

-- 7) Total Amount Received
SELECT SUM(total_payment) AS Total_Amount_Collected FROM bank_loan_data;

-- 8) MTD Total Amount Received
SELECT SUM(total_payment) AS MTD_Total_Amount_Loan_Collected FROM bank_loan_data
WHERE MONTH(issue_date) = 12 AND Year(issue_date) = 2021;

-- 8) PMTD Total Amount Received
SELECT SUM(total_payment) AS PMTD_Total_Amount_Loan_Collected FROM bank_loan_data
WHERE MONTH(issue_date) = 11 AND Year(issue_date) = 2021;

-- 9) Average Interest Rate
SELECT Round(AVG(int_rate),4)*100 AS Avg_Int_Rate FROM bank_loan_data;

-- 10) MTD Average Interest
SELECT Round(AVG(int_rate),4)*100 AS MTD_Avg_Int_Rate FROM bank_loan_data
WHERE MONTH(issue_date) = 12 AND Year(issue_date) = 2021;

-- 11) PMTD Average Interest
SELECT Round(AVG(int_rate),4)*100 PMTD_Avg_Int_Rate FROM bank_loan_data
WHERE MONTH(issue_date) = 11 AND Year(issue_date) = 2021;

-- 12) Avg DTI 
SELECT Round(AVG(dti),4)*100 AS Avg_DTI FROM bank_loan_data;

-- 13) MTD Avg DTI
SELECT Round(AVG(dti),4)*100 AS MTD_Avg_DTI FROM bank_loan_data
WHERE MONTH(issue_date) = 12 AND Year(issue_date) = 2021;

-- 14) PMTD Avg DTI
SELECT Round(AVG(dti),4)*100 AS PMTD_Avg_DTI FROM bank_loan_data
WHERE MONTH(issue_date) = 11 AND Year(issue_date) = 2021;

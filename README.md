# Credit Card Spend & Delinquency Risk Analyzer (MySQL)

An end-to-end SQL analytics project evaluating credit card portfolio health, credit utilization risk tiers, delinquency rates, and month-over-month spending trends.

## Database Schema
- `customers`: Demographics, annual income, and credit score
- `cards`: Card tier (`Silver`, `Gold`, `Platinum`), credit limit, current balance, and `days_past_due`
- `transactions`: Approved and declined merchant transactions across categories

## Key SQL Techniques Used
- **Risk Segmentation:** `CASE WHEN` statements to classify cardholders into `High Risk` (>=80% utilization), `Moderate` (30–79%), and `Low Risk` (<30%)
- **Portfolio KPIs:** Conditional aggregation (`SUM(CASE WHEN ...)`) for delinquency and transaction approval rates
- **Dormant Account Detection:** Multi-table `LEFT JOIN` filtering `WHERE txn_id IS NULL`
- **Window Functions & CTEs:** `DENSE_RANK()` for top spend per customer and `LAG()` for month-over-month spend change

## Key Findings
1. **High Utilization Correlates with Delinquency:** Silver-tier accounts show >88% credit utilization and 30–90 days past due balances, signaling a need for tighter initial credit limits or automated payment reminders.
2. **Dormant Card Opportunity:** Identified active Gold cardholders with ₹0 spend who can be targeted with onboarding cashback offers.

# Bank Transaction Analysis using SQL

This project analyzes a **bank transaction dataset** using SQL to derive valuable insights into transaction behavior, fraud occurrences, network performance, and device usage trends. The analysis helps identify patterns that can improve **fraud detection**, **performance monitoring**, and **customer behavior understanding**.

> **Note:** The dataset contains 1000 transaction records from a **single day**, providing a high-resolution snapshot of transaction behaviors and system performance within a short time window.

---

## 📂 Files
- `query.sql` – Contains the SQL queries used for analysis.
- `Bank_Transaction_Analysis_Report.pdf` – Detailed analysis report with visual summaries and insights.

---

## 🔗 Dataset Source
This dataset is publicly available on Kaggle:

**[💾 Transaction Data for Banking Operations – Kaggle](https://www.kaggle.com/datasets/ziya07/transaction-data-for-banking-operations)**

---

## 📝 Report Summary
The dataset includes key fields such as transaction IDs, sender/receiver IDs, transaction amounts, timestamps, fraud flags, device used, and network performance metrics. SQL queries were used to:

- Detect **fraud patterns** across different transaction types, devices, and times.
- Explore **device usage trends** between mobile and desktop transactions.
- Analyze **transaction success rates** and their relation to latency and bandwidth.
- Study **time-based trends** for peak transaction hours.

---

## 🔍 Key Insights
- **Fraud Detection**: 48.1% of transactions were flagged as fraudulent.
- **Transaction Success Rate**: 48.7% of transactions were successful, highlighting a potential area for operational improvement.
- **Device Usage**: 52.1% of transactions were made using mobile devices, 47.9% via desktop.
- **Network Performance**: Transactions with **low latency (≤10ms)** had the highest success rates.
- **Transaction Time**: Peak activity occurred at **10 AM**, with over 98% of transactions.

---

## 🛠️ Tools Used
- **MySQL** for querying
- **SQL**: Extensive use of GROUP BY, CASE, aggregation functions, time functions, etc.

---

## 📊 Types of Analysis Performed
1. Basic transaction stats (min/max/avg amount)
2. Transaction type and status distribution
3. Fraud and device usage analysis
4. Hourly and minute-level transaction trend
5. Latency and bandwidth impact on success rate
6. Account behavior and pincode mapping

---

## 🏁 Conclusion
This analysis provides actionable insights to improve fraud monitoring and system performance in banking environments. It highlights key areas for focus such as high fraud occurrence, transaction device behavior, and latency thresholds impacting transaction success.

---


## 📧 Contact
Created by **Akshaya Jayakumar**  
Feel free to connect on [LinkedIn](https://www.linkedin.com/in/akshaya-jayakumar/) for collaborations or feedback.

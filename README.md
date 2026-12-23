# Banking Data Analytics Dashboard

An end-to-end banking analytics project focused on understanding transaction activity, comparing credit and debit flows, monitoring branch-level performance, and identifying transactions flagged for further review. The project uses **Excel, SQL, Tableau, and Power BI** for data analysis and dashboard development.

> **Project note:** The KPI values below are the figures recorded during the project. Please cross-check them against your final workbook/dashboard before publishing. Replace the folder placeholders with your actual project files and add the dataset source and analysis period where indicated.

## Project Overview

Banking teams need a clear view of transaction activity and performance to monitor trends, compare incoming and outgoing funds, understand branch-level movement, and review unusual transaction patterns. This project organizes banking transaction data into measurable KPIs and dashboard views to support that analysis.

## Objectives

- Summarize total credit and debit transaction amounts.
- Compare credit and debit activity and calculate the net difference.
- Track transaction volumes across daily, weekly, and monthly periods.
- Review branch-level performance and month-on-month movement.
- Identify transactions marked as suspicious for additional investigation.
- Present key findings through interactive dashboards and visual summaries.

## Tools Used

| Tool | Project use |
|---|---|
| Microsoft Excel | Data review, analysis, KPI calculations, and reporting |
| SQL | Querying and analyzing transaction data |
| Tableau | Data visualization and dashboarding |
| Power BI | KPI reporting and interactive dashboarding |

*Update this table if any tool was used only for a specific part of the project or was not used in the final version.*

## Key KPIs

| KPI | Project result |
|---|---:|
| Total Credit | ₹12.76 Cr |
| Total Debit | ₹12.73 Cr |
| Net Credit–Debit Difference | ₹0.03 Cr |
| Credit-to-Debit Ratio | 1.0025 : 1 |
| Average Daily Transactions | 290 |
| Weekly Transactions | 2,085 |
| Monthly Transactions | 9,285 |
| Transactions Flagged as Suspicious | 10,230 |
| Suspicious Transaction Share | 10.23% |

**Metric definitions:** The net difference is the reported difference between total credit and total debit. The suspicious transaction share is the reported percentage of records flagged by the project's criteria; a flag is an indicator for review, not proof of fraud.

## Key Observations

- Credit and debit totals were closely balanced, with a reported net difference of approximately ₹0.03 Cr.
- The reported credit-to-debit ratio was 1.0025:1.
- Approximately 10.23% of the transactions were flagged as suspicious under the project's analysis criteria. These records should be reviewed further rather than automatically classified as fraudulent.
- A December branch-growth figure of approximately ₹0.78M appeared notably lower than the roughly ₹22M–₹24M figures observed in the preceding months. This should be checked for missing records, date-filter differences, or a calculation issue before drawing a business conclusion.

## Repository Structure

```text
banking-data-analytics-dashboard/
├── README.md
├── data/
│   └── README.md
├── excel/
│   └── README.md
├── sql/
│   └── README.md
├── tableau/
│   └── README.md
├── powerbi/
│   └── README.md
├── images/
│   └── README.md
└── .gitignore
```

Add your actual files to the relevant folders. For example:

- `data/` — a public, synthetic, or properly anonymized dataset (CSV/XLSX).
- `excel/` — the Excel analysis workbook (`.xlsx`).
- `sql/` — SQL scripts (`.sql`) used in the analysis.
- `tableau/` — Tableau workbook/package (`.twb` or `.twbx`).
- `powerbi/` — Power BI report (`.pbix`).
- `images/` — dashboard screenshots (`.png` or `.jpg`) for a quick preview in GitHub.

## How to View the Project

1. Open the `images/` folder to view dashboard screenshots.
2. Open the Excel workbook in Microsoft Excel.
3. Review the SQL scripts in the `sql/` folder.
4. Open the Tableau workbook using Tableau Desktop or Tableau Public, as applicable.
5. Open the Power BI report using Power BI Desktop.



Before uploading, make sure the dataset and screenshots do not expose customer names, account numbers, phone numbers, addresses, card details, transaction reference IDs, or any other personal/confidential banking information. Use synthetic or anonymized data when sharing this project publicly. Do not upload employer/client data or files you do not have permission to share.

## What I Learned

- Translating transaction data into business-focused KPIs.
- Comparing credit and debit movement and monitoring transaction volumes.
- Exploring branch-level trends and unusual month-to-month changes.
- Building analytical views and dashboards using spreadsheet, SQL, and BI tools.
- Communicating data findings while distinguishing review flags from confirmed fraud.

## Author

**[Vishnu MAdanambeti]**  
B.Tech Computer Science (Data Science) Graduate  
[LinkedIn Profile]([ADD_LINK](https://www.linkedin.com/in/vishnu-madanambeti-217b58282/)).

---

*This repository is a portfolio project for learning and demonstration. The metrics are project outputs and should not be interpreted as live banking information or financial advice.*

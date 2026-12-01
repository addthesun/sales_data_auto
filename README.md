
# Sales Data Automation & Production Forecasting

An end-to-end Python data automation project designed to streamline sales reporting, inventory management, and production planning for a multi-location coffee business.

## Project Overview

This project automates the collection, processing, and reporting of sales data from multiple sales channels. Previously, sales reports had to be manually downloaded, consolidated, and entered into spreadsheets to determine inventory requirements and production quantities.

Using Python, APIs, SQL, and Google Sheets integration, this project creates a repeatable data pipeline that transforms raw sales data into actionable production forecasts.

The goal is to reduce manual data entry, improve inventory accuracy, and provide more consistent production planning.

## Key Features

- **Automated Data Collection:** Retrieves sales and order information from Square APIs and online sales channels.
- **Sales Data Processing:** Extracts and organizes item-level sales, product variations, quantities, and modifiers.
- **Wholesale Order Integration:** Retrieves wholesale invoice data and incorporates it into overall sales reporting.
- **SQL Data Management:** Uses SQLite to store, organize, and query sales data from multiple sources.
- **Sales Aggregation:** Combines wholesale, online, and point-of-sale transactions into consolidated sales datasets.
- **Production Forecasting:** Uses historical sales data and rolling averages to calculate inventory requirements and production quantities.
- **Google Sheets Integration:** Automatically uploads processed results to Google Sheets for operational use.

## Technology Stack

| Technology | Application |
|---|---|
| Python | API integration, data processing, and automation |
| SQL | Data querying, aggregation, and reporting |
| SQLite | Relational database and data storage |
| Square API | Point-of-sale sales and invoice data |
| Google Sheets API | Automated reporting and spreadsheet integration |
| Pandas | Data manipulation and analysis |
| Git / GitHub | Version control and project management |

## Data Pipeline

The project uses a sequential workflow to collect, process, and distribute sales data.

1. **Data Collection**
   - Retrieve wholesale invoice information.
   - Collect point-of-sale item sales.
   - Extract modifier sales and quantities.
   - Retrieve online order information.

2. **Data Storage**
   - Organize incoming sales records.
   - Store transaction and item-level data in SQLite.
   - Maintain structured tables for subsequent analysis.

3. **Data Transformation**
   - Execute SQL queries to combine sales from multiple channels.
   - Aggregate quantities by product and variation.
   - Calculate historical sales averages and production requirements.

4. **Reporting**
   - Generate production and inventory planning outputs.
   - Upload calculated results to Google Sheets.
   - Distribute reports across multiple business locations.

## Project Structure

```text
sales_data_auto/
│
├── API/
│   ├── invoices.py
│   ├── item_sales.py
│   ├── modifiers.py
│   ├── online.py
│   ├── sql.py
│   ├── sheets.py
│   ├── fw_sheet.py
│   └── pw_sheet.py
│
├── database/
│   └── SQL queries and database files
│
├── coffee_par_auto
│
├── .gitignore
└── README.md
```

## Business Applications

This project was developed to address operational challenges in coffee production and inventory management.

Specific applications include:

- Consolidating sales across physical locations, wholesale accounts, and online orders.
- Identifying product demand using historical sales trends.
- Calculating production requirements based on average sales.
- Supporting inventory purchasing and production scheduling.
- Reducing repetitive administrative work through automated reporting.

## Skills Demonstrated

- REST API integration and data extraction
- Python scripting and workflow automation
- Relational database design and SQL querying
- Data transformation and aggregation
- Business intelligence and operational reporting
- Forecasting and inventory management
- Integration of third-party business applications

## Security

API credentials, service account keys, environment variables, and private database files are excluded from version control.

Credentials should be stored locally and configured through environment variables or secure credential files.


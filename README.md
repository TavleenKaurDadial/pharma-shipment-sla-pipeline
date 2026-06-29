# 💊 Pharma Shipment SLA Adherence Pipeline

An end-to-end data engineering project that simulates pharmaceutical shipment tracking and automates Service Level Agreement (SLA) monitoring. The pipeline generates realistic shipment data, performs SQL-based analytics, calculates vendor risk scores, and produces business-ready Excel reports using Python.

---

## 📌 Business Problem

Pharmaceutical companies depend on logistics partners to deliver medicines within agreed Service Level Agreements (SLAs). Delayed shipments can disrupt medicine availability, increase operational costs, and lead to contractual penalties.

This project simulates a real-world pharmaceutical logistics workflow by generating synthetic shipment data and automatically:

- Identifying delayed shipments
- Monitoring carrier SLA compliance
- Measuring average delivery delays
- Calculating vendor risk scores
- Generating automated Excel reports for business users

---

## 🚀 Features

- Generate realistic synthetic pharmaceutical shipment data
- Store shipment records in a SQLite database
- Detect SLA violations using SQL
- Calculate carrier-wise SLA compliance
- Compute average shipment delay by carrier
- Identify the top 5 delayed shipments
- Calculate vendor risk scores using business rules
- Categorize vendors into Low, Medium, High, and Critical risk levels
- Automatically generate a multi-sheet Excel report using Python and Pandas

---

## 📦 Synthetic Data Generation

To simulate a pharmaceutical logistics environment, the project generates realistic shipment records using Python.

The generated dataset includes:

- 100 shipment records
- 8 pharmaceutical products
- 4 logistics carriers
  - DHL
  - FedEx
  - UPS
  - Blue Dart
- Shipment dates
- Promised delivery dates
- Actual delivery dates
- Shipment status
- Randomly generated delivery delays

Different delay probabilities are assigned to each carrier to simulate varying operational performance, enabling meaningful SLA and vendor risk analysis.

---

## 🛠 Tech Stack

| Technology | Purpose |
|------------|---------|
| Python | Pipeline Automation |
| SQL | Business Analytics |
| SQLite | Database |
| Pandas | Data Processing |
| OpenPyXL | Excel Report Generation |
| VS Code | Development |

---

## 📂 Project Structure

```text
Pharma-SLA-Pipeline/
│
├── data/
│   └── shipment.db
│
├── reports/
│   └── Pharma_SLA_Report.xlsx
│
├── screenshots/
│   ├── project_structure.png
│   ├── pipeline_output.png
│   ├── carrier_performance.png
│   ├── vendor_risk.png
│   └── excel_report.png
│
├── sql/
│   ├── 01_sla_status.sql
│   ├── 02_carrier_performance.sql
│   ├── 03_average_delay.sql
│   ├── 04_top_delayed_shipments.sql
│   └── 05_vendor_risk.sql
│
├── src/
│   ├── create_database.py
│   ├── insert_sample_data.py
│   └── run_pipeline.py
│
├── README.md
├── requirements.txt
└── .gitignore
```

---

## ⚙️ Pipeline Workflow

```text
Synthetic Data Generation
           │
           ▼
     SQLite Database
           │
           ▼
      SQL Analytics
           │
           ▼
   Vendor Risk Analysis
           │
           ▼
Python Automation (Pandas)
           │
           ▼
 Multi-sheet Excel Report
```

---

## 📊 SQL Analytics Performed

The pipeline automatically generates five analytical reports.

### 1. Shipment SLA Status

- Calculates shipment delay
- Flags SLA violations

### 2. Carrier Performance

- Total Shipments
- On-Time Shipments
- SLA Compliance Percentage

### 3. Average Delay Analysis

- Average delivery delay for each carrier

### 4. Top Delayed Shipments

- Top five shipments with the highest delay

### 5. Vendor Risk Score

Calculates a business-driven vendor risk score using:

- SLA Compliance
- Average Delivery Delay

Each vendor is classified as:

- 🟢 Low
- 🟡 Medium
- 🟠 High
- 🔴 Critical

---

## 🧮 Vendor Risk Score Logic

The vendor risk score is calculated using the following business rule:

```text
Risk Score =
(100 − SLA Percentage)
+
(Average Delay × 5)
```

Lower scores indicate better logistics performance.

Example:

| Carrier | SLA % | Avg Delay | Risk Score | Risk Level |
|---------|------:|----------:|-----------:|------------|
| UPS | 96.3 | 0.3 | 5.2 | Low |
| DHL | 91.5 | 0.8 | 12.5 | Medium |
| Blue Dart | 82.0 | 1.7 | 26.5 | High |
| FedEx | 71.0 | 3.2 | 45.0 | Critical |

---

# 📸 Project Screenshots

## 📁 Project Structure

![Project Structure](screenshots/project_structure.png)

---

## ▶️ Pipeline Execution

![Pipeline Output](screenshots/pipeline_output.png)

---

## 📊 Carrier Performance Report

![Carrier Performance](screenshots/carrier_performance.png)

---

## 🚨 Vendor Risk Analysis

![Vendor Risk](screenshots/vendor_risk.png)

---

## 📄 Generated Excel Report

![Excel Report](screenshots/excel_report.png)

---

## ▶️ How to Run

### Clone the repository

```bash
git clone https://github.com/<your-username>/pharma-shipment-sla-pipeline.git
```

### Navigate to the project folder

```bash
cd pharma-shipment-sla-pipeline
```

### Install dependencies

```bash
pip install -r requirements.txt
```

### Create the database

```bash
python src/create_database.py
```

### Generate synthetic shipment data

```bash
python src/insert_sample_data.py
```

### Run the pipeline

```bash
python src/run_pipeline.py
```

The generated report will be available in the **reports/** folder.

---

## 📈 Skills Demonstrated

- SQL (CTEs, CASE, GROUP BY, Aggregations)
- Database Design
- Python Automation
- Pandas
- SQLite
- Excel Report Generation
- ETL Pipeline Design
- Business KPI Development
- Vendor Risk Analysis
- Synthetic Data Generation

---

## 🔮 Future Improvements

- Develop an interactive Power BI dashboard
- Migrate the database from SQLite to PostgreSQL
- Support additional shipment statuses (In Transit, Cancelled)
- Schedule pipeline execution using Apache Airflow
- Automate report delivery via email

---

## 📄 Note

This project uses synthetically generated shipment data for educational purposes and does not contain real pharmaceutical logistics data.

---

## 👤 Author

**Tavleen Kaur Dadial**

If you found this project useful, feel free to ⭐ the repository.
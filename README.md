# MAJINDOGO-WATER-CRISIS-ANALYSIS
An analysis project that focuses on improving water scarcity in a town where water access is a problem
# 💧 Maji Ndogo: Water Crisis Data Analysis & Engineering Project

![SQL](https://shields.io)
![Status](https://shields.io)
![Program](https://shields.io)

## 📌 Project Overview
**Maji Ndogo** is an end-to-end data analytics and database engineering project completed as part of the **ALX Data Analytics** program. Acting as a data analyst for the fictional nation of Maji Ndogo, the goal was to investigate a nationwide water crisis affecting over 60,000 water sources, uncover systemic issues, audit field data for corruption, and design a data-driven infrastructure repair plan.

---

## 🗂️ Repository Structure
* `01_initial_exploration.sql` — Database schema mapping, data cleaning, and initial anomaly detection.
* `02_clustering_and_metrics.sql` — Demographic clustering, queue time analysis, and water source distribution.
* `03_integrity_and_auditing.sql` — Cross-referencing auditor reports with field visits to uncover data falsification.
* `04_infrastructure_planning.sql` — Joins, CTEs, Views, and generating the final `Project_progress` repair table.

---

## 🔍 Project Phases & Methodology

### Phase 1: Beginning the Data-Driven Journey
* **Objective:** Understand the relational database structure (`md_water_services`) and clean inconsistent records.
* **Actions Taken:**
  * Explored core tables including `location`, `visits`, `water_source`, `water_quality`, `well_pollution`, and `employee`.
  * Identified and corrected misclassified well pollution records where biological contamination was marked as `Clean`.
  * Standardized employee email formats and updated missing contact records.

### Phase 2: Clustering Data to Unveil Maji Ndogo's Water Crisis
* **Objective:** Analyze population distribution, water accessibility, and daily queue times across provinces and towns.
* **Actions Taken:**
  * Aggregated data using `GROUP BY`, `ROLLUP`, and window functions (`RANK()`, `DENSE_RANK()`, `ROW_NUMBER()`).
  * Analyzed queue times by day of the week and hour of the day to identify peak congestion periods.
  * Calculated the percentage of citizens relying on shared taps, broken taps, wells, and rivers.

### Phase 3: Weaving the Data Threads of Maji Ndogo's Narrative
* **Objective:** Integrate independent auditor findings to validate field survey accuracy and detect corruption.
* **Actions Taken:**
  * Imported and integrated the `auditor_report` table into the existing relational schema using Entity-Relationship modeling.
  * Joined `auditor_report`, `visits`, `water_quality`, and `employee` tables to compare auditor scores against employee-recorded scores.
  * Isolated discrepancies and identified specific field surveyors who systematically falsified water quality scores.

### Phase 4: Charting the Course for Maji Ndogo's Water Future
* **Objective:** Synthesize findings into an actionable engineering blueprint for national water infrastructure upgrades.
* **Actions Taken:**
  * Created a unified `combined_analysis_table` view joining `location`, `visits`, `water_source`, and `well_pollution`.
  * Built province-level and town-level summary tables (`province_totals`, `town_totals`) to calculate exact percentages of access per water source type.
  * Engineered the `Project_progress` table using `CASE` statements to assign targeted engineering interventions (e.g., installing RO/UV filters for contaminated wells, repairing broken infrastructure, and adding taps to reduce queue times over 30 minutes).

---

## 💡 Key Findings & Insights
1. **Severe Rural & Urban Bottlenecks:** Over 40% of the population relied on shared taps, with average queue times spiking past 120 minutes during peak morning and evening hours—especially on Saturdays.
2. **Well Contamination:** A large portion of rural wells suffered from biological and chemical contamination, requiring immediate filtration systems rather than structural rebuilds.
3. **Data Integrity & Corruption:** Cross-referencing independent audits exposed a small group of field employees manipulating water quality scores, directly distorting initial resource allocation.
4. **Targeted Prioritization:** Provinces like **Sokoto** and **Kilimani** showed high reliance on untreated river water and broken municipal taps, making them top priorities for immediate capital deployment.

---

## 🛠️ Tools & SQL Concepts Applied
* **Database Management:** MySQL & MySQL Workbench
* **Data Cleaning & DDL/DML:** `CREATE TABLE`, `ALTER TABLE`, `UPDATE`, `CASE`, `STR_TO_DATE`, string manipulation (`CONCAT`, `REPLACE`, `LOWER`).
* **Advanced Querying:** Multi-table `INNER` & `LEFT` Joins, Common Table Expressions (`CTEs`), Views, Subqueries, and Window Functions (`PARTITION BY`, `OVER`).
* **Data Modeling:** Entity-Relationship Diagrams (ERD), Primary/Foreign Key constraints, and database normalization.

---

## 🚀 How to Run This Project
1. Clone this repository:
   ```bash
   git clone https://github.com
   ```
2. Open **MySQL Workbench** and load the `md_water_services` database dump.
3. Execute the SQL scripts in numerical order (`01` through `04`) to reproduce the cleaning steps, audit findings, and final `Project_progress` table.

---

## 📫 Contact
* **LinkedIn:** [www.linkedin.com/in/ashley-lungaho-309123310]
  














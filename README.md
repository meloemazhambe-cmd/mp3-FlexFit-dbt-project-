# FlexFit – Fitness Class Booking and Attendance Analytics

## 1. Project Overview

FlexFit is a data analytics project developed to analyze fitness class bookings, attendance, and no-shows. The project uses Snowflake for data warehousing, dbt for data transformation and testing, and Power BI for business intelligence and visualization.

The objective is to transform operational fitness data into a dimensional data model that supports reporting and helps stakeholders understand class popularity, attendance patterns, and member participation.

This project builds on the previous milestones, connecting data profiling, dimensional modeling, ELT development, data quality testing, and dashboard development into an end-to-end analytics solution.

## 2. Business Problem and Objectives

Fitness facilities need reliable information about how members use their classes. Booking records alone do not provide a complete picture because some members book classes but do not attend.

The FlexFit project addresses the following business questions:

- Which fitness classes receive the highest number of bookings?
- How many booked classes result in actual attendance?
- How frequently do members miss booked classes?
- Which fitness categories attract the highest attendance?
- How does attendance change over time?

The main objectives are to:

- Develop a dimensional data warehouse using a star schema.
- Transform operational data using dbt.
- Apply appropriate Slowly Changing Dimension (SCD) techniques.
- Implement data quality tests and snapshot functionality.
- Build an interactive Power BI dashboard.
- Provide analytical insights to support fitness class planning and operational decisions.

## 3. Technology Stack

| Technology | Purpose |
|---|---|
| Snowflake | Cloud data warehouse |
| dbt | Data transformation, modeling, and testing |
| SQL | Data definition and analytical queries |
| Power BI Desktop | Dashboard development and visualization |
| GitHub | Version control and project documentation |

## 4. Data Sources

The project uses FlexFit operational data stored in Snowflake.

The source data includes fitness attendance and class information, including:

- ATTENDANCE – booking and attendance activity.
- CLASSES – class names, categories, durations, and capacity.
- INSTRUCTORS – instructor information.
- LOCATIONS – fitness facility location information.

The source data is organized into staging, intermediate, and dimensional models to support analytical reporting.

**Data warehouse:** `LAB_DB`

**Dimensional warehouse schema:** `FLEXFIT_DW`

The dbt project uses Snowflake as its data warehouse platform.

## 5. Dimensional Modeling and Star Schema

The dimensional model is designed around a central fact table that records fitness class booking and attendance activity.

### Fact Table

**FACT_CLASS_ATTENDANCE**

The fact table supports analysis of:

- Booking counts.
- Attendance counts.
- Booked attendance counts.
- No-show counts.
- Class duration.
- Class capacity.
- Check-in dates and times.

The model preserves the original attendance-level records so that booked, attended, and missed classes can be analyzed.

### Dimension Tables

The dimensional design includes six dimensions:

| Dimension | Purpose |
|---|---|
| DIM_MEMBER | Member attributes and membership information |
| DIM_CLASS | Fitness class names, categories, and capacity |
| DIM_INSTRUCTOR | Instructor details and specialties |
| DIM_LOCATION | Facility and location information |
| DIM_DATE | Calendar attributes for time-based analysis |
| DIM_TIME | Time attributes for check-in analysis |

The intended model follows a star schema, with the fact table at the center and dimensions providing descriptive context for analysis.

The Power BI data model includes relationships between the fact table and the six dimensions.

### Implementation Alignment

The dimensional model documents the intended analytical design. The physical implementation should be interpreted according to the keys and relationships actually materialized in Snowflake and imported into Power BI. The complete dimensional design and the implemented model are documented separately to avoid overstating implementation progress.

## 6. Slowly Changing Dimensions (SCD)

The project considers historical tracking requirements when designing dimensional tables.

The member dimension includes effective start and end timestamps, supporting historical member attribute tracking.

The SCD approach is intended to preserve relevant changes over time rather than simply replacing historical descriptive information.

The project also includes a dbt snapshot to support historical tracking of changes in source records.

The implementation should be reviewed alongside the snapshot configuration and dimension model to identify which attributes are historically tracked.

## 7. dbt Transformation Pipeline

The dbt project organizes transformations into logical layers.

### Staging Layer

The staging layer prepares source data for downstream transformations.

Its responsibilities include:

- Referencing source tables.
- Standardizing column names.
- Preparing data types.
- Cleaning and organizing source records.

### Intermediate Layer

The intermediate layer combines and enriches staging models.

It prepares booking and attendance information for dimensional modeling and analytical use.

### Marts Layer

The marts layer contains the dimensional models used for reporting.

Key models include:

- DIM_MEMBER
- DIM_CLASS
- FACT_CLASS_ATTENDANCE

The project also includes the instructor, location, date, and time dimensions in the dimensional reporting design.

### dbt Pipeline

The transformation workflow follows this sequence:

1. Connect to the Snowflake data warehouse.
2. Load and reference source data.
3. Build staging models.
4. Create intermediate transformations.
5. Materialize dimensional models.
6. Execute snapshots and data quality tests.
7. Prepare analytical queries for reporting.

### DAG

The dbt Directed Acyclic Graph (DAG) represents dependencies between models and illustrates how source data flows through the transformation layers.

The repository includes a Screenshots folder for project evidence, including pipeline and implementation screenshots where available.

## 8. Data Quality and Testing Strategy

Data quality is important because inaccurate booking and attendance records can produce misleading business insights.

The project uses dbt data tests to validate model outputs.

The testing strategy includes:

- Uniqueness checks on appropriate identifiers.
- Not-null checks on required fields.
- Accepted-value checks for applicable categorical and flag fields.
- Relationship checks between related models.
- Snapshot validation and historical tracking.

The dbt project previously reported 10 data tests and one snapshot in its project inventory.

Tests are used to identify data quality issues and improve confidence in the dimensional models.

## 9. Analytical Queries

The project includes analytical SQL queries in the Analyses folder.

These queries support investigation of fitness attendance and booking patterns.

The analysis focuses on:

- Attendance changes over time.
- Booking and attendance comparisons.
- Class participation patterns.

The analytical queries complement the dimensional models by providing additional ways to investigate business performance.

## 10. Power BI Dashboard

The Power BI dashboard connects to the FlexFit dimensional warehouse in Snowflake.

It presents booking and attendance information through interactive visualizations.

### Dashboard Components

**Key Performance Indicators (KPIs)**

- Total Bookings
- Total Attendance
- Total No-Shows
- Attendance Rate

**Class Popularity by Bookings**

A horizontal bar chart comparing booking activity across fitness classes.

Business question: Which individual fitness classes receive the most bookings?

**Attendance Trends Over Time**

A line chart displaying monthly attendance patterns, with markers highlighting individual data points.

Business question: How does fitness class attendance change over time?

**Attendance by Class Category**

A column chart comparing attendance across categories such as Strength, Cycling, Yoga, HIIT, Pilates, and Cardio.

Business question: Which fitness categories attract the highest attendance?

**Category Filter**

An interactive slicer allows users to filter dashboard information by fitness class category.

This enables stakeholders to investigate individual categories and compare attendance and booking performance.

### Business Value

The dashboard provides a consolidated view of fitness class performance.

It can help stakeholders identify popular classes, monitor attendance trends, recognize no-show patterns, and evaluate category-level participation.

## 11. Key Analytical Insights

The current Power BI dashboard provides several useful observations:

- Strength classes show strong attendance across the displayed categories.
- Booking activity varies across individual fitness classes.
- Monthly attendance fluctuates, indicating changes in participation over time.
- The attendance rate provides an overall measure of how effectively bookings translate into actual attendance.
- Category filtering allows stakeholders to investigate specific fitness activities.

These observations can support decisions about class scheduling, instructor allocation, and attendance improvement initiatives.

## 12. Assumptions and Limitations

The project uses the following assumptions and recognizes the following limitations:

- Booking and attendance records are used as the basis for measuring participation.
- A no-show represents a booked class without a corresponding recorded attendance.
- Attendance rate is calculated using total attendance divided by total bookings.
- The accuracy of reporting depends on the completeness and consistency of source records.
- The dimensional design represents the intended analytical structure, while physical implementation depends on the available materialized keys and relationships.
- The dashboard reflects the data available at the time of the Snowflake refresh or import.
- The project is an academic analytics implementation and is not a production scheduling or membership management application.

## 13. Repository Structure

The GitHub repository contains the following project folders and files:

| Folder/File | Description |
|---|---|
| Analyses | Analytical SQL queries |
| Intermediate | Intermediate dbt transformations |
| Marts | Dimensional reporting models |
| Models | dbt model files |
| Screenshots | Project screenshots and implementation evidence |
| Snapshots | dbt snapshot configurations |
| Stagging | Staging model files |
| Tests | Data quality testing files |
| mp3-FlexFit-dbt-project | Additional project directory |
| flexfit_star_schema_DDL.sql | Star schema DDL implementation |

## 14. Setup and Execution Instructions

The following steps describe the general workflow for setting up the project.

### Prerequisites

- A Snowflake account with access to the FlexFit database.
- Python installed.
- dbt Core.
- The dbt Snowflake adapter.
- Git installed.
- Power BI Desktop for dashboard viewing and development.

### Step 1: Clone the Repository

```bash
git clone https://github.com/meloemazhambe-cmd/mp3-FlexFit-dbt-project-.git

cd mp3-FlexFit-dbt-project-
```

### Step 2: Install dbt Dependencies

Install dbt Core and the Snowflake adapter in your Python environment:

```bash
pip install dbt-core dbt-snowflake
```

### Step 3: Configure Snowflake

Configure your dbt `profiles.yml` file with the appropriate Snowflake connection information.

Use your own account credentials and development settings. Do not commit passwords, private keys, or other sensitive connection information to GitHub.

### Step 4: Install Project Dependencies

From the directory containing `dbt_project.yml`, execute:

```bash
dbt deps
```

### Step 5: Test the Connection

```bash
dbt debug
```

### Step 6: Execute the dbt Models

```bash
dbt run --target dev
```

### Step 7: Execute Data Tests

```bash
dbt test --target dev
```

### Step 8: Execute Snapshots

```bash
dbt snapshot --target dev
```

**Note:** Commands should be executed from the actual dbt project root containing `dbt_project.yml`. The Snowflake profile, target, database, and schema must be configured for the user's environment before execution.

## 15. Conclusion

The FlexFit project demonstrates the development of an analytical data solution using Snowflake, dbt, SQL, and Power BI.

It brings together data preparation, dimensional modeling, transformation, data quality testing, and business intelligence reporting.

The resulting dashboard provides stakeholders with an interactive way to explore booking and attendance performance and identify patterns that can support operational decisions.

The project also demonstrates how a structured dimensional warehouse can transform operational fitness data into meaningful business information.

## 16. Project Repository

**GitHub Repository:**  
https://github.com/meloemazhambe-cmd/mp3-FlexFit-dbt-project-

**Project:** Northeastern University – FlexFit Data Analytics Project

**Technologies:** Snowflake | dbt | SQL | Power BI | GitHub

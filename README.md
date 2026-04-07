# Healthcare Length of Stay Analysis, Prediction, and Streamlit App

## Overview
This project analyses healthcare admissions data to understand the factors associated with prolonged hospital stays and support better operational decision-making. It combines SQL-based data cleaning and transformation, business intelligence reporting in Power BI, machine learning for prolonged-stay prediction, and a Streamlit app to provide an interactive user-facing product.

The aim is to turn raw admissions data into practical insights that can help hospitals improve patient flow, manage bed capacity more effectively, and identify high-risk cases earlier.

---

## Problem Statement
Prolonged hospital stays can place pressure on bed availability, increase operational costs, and reduce the efficiency of patient flow. Hospitals may not always have clear visibility into the factors that drive extended stays or the ability to identify higher-risk patients early enough to respond effectively.

This project addresses that problem by combining descriptive analysis, predictive modelling, and an interactive application for decision support.

---

## Project Objectives
- Clean and prepare raw healthcare admissions data using SQL Server
- Create derived fields such as length of stay and prolonged-stay flag
- Analyse admission trends and identify patterns linked to prolonged stays
- Build an interactive Power BI dashboard for monitoring key operational metrics
- Develop a machine learning classification model to predict prolonged hospital stay risk
- Deploy the predictive solution through a Streamlit application for user interaction

---

## Dataset
The dataset contains healthcare admissions records, including features such as:
- Patient demographics
- Medical condition
- Admission type
- Insurance provider
- Test results
- Medication
- Admission date
- Discharge date

From these fields, additional analytical features are created, including:
- Length of stay
- Admission month
- Admission weekday
- Age group
- Prolonged-stay flag

---

## Project Workflow

### 1. Data Cleaning and Preparation (SQL Server)
The raw admissions data is cleaned and transformed in SQL Server to make it analysis-ready. This includes:
- Removing duplicates
- Checking for missing or invalid values
- Standardising categories
- Creating derived fields
- Preparing a final modelling table

### 2. Exploratory and Business Analysis
SQL is used to explore patterns in admissions and length of stay, including:
- Total admissions
- Average length of stay
- Prolonged-stay rate
- Prolonged-stay count
- Breakdown by condition, gender, age group, admission type, and insurance provider

### 3. Dashboard Development (Power BI)
An interactive dashboard is built in Power BI to visualise key findings and support decision-making through:
- KPI cards
- Trend analysis
- Segment comparisons
- Filters and drill-down capability

### 4. Predictive Modelling (Python)
A machine learning model is developed to predict whether a patient is likely to have a prolonged stay using features available at or near admission time.

### 5. Product Deployment (Streamlit)
A Streamlit app is developed to make the predictive model easier to use. The app allows users to input patient or admission-related details and receive a prolonged-stay risk prediction through a simple interface.

---

## Machine Learning Approach
This project frames prolonged stay prediction as a **classification problem**.

### Models considered
- Logistic Regression
- Decision Tree Classifier
- Random Forest Classifier

The goal is to compare models and choose the one that best fits the business objective. Model evaluation focuses on selecting the most appropriate metric based on operational priorities.

> **Note:** Final model selection, evaluation results, and deployment details will be added as the project progresses.

---

## Streamlit App
The Streamlit application is intended to serve as the user-facing product layer of the project.

### Planned features
- User input form for patient/admission details
- Real-time prolonged-stay prediction
- Clear display of prediction results
- Simple and accessible interface for non-technical users

This helps move the project beyond analysis and into a more practical decision-support tool.

---

## Tools and Technologies
- **SQL Server / SSMS** — data cleaning, validation, transformation, and analysis
- **Power BI** — dashboarding and data visualisation
- **Python** — predictive modelling
- **pandas** — data handling
- **scikit-learn** — machine learning
- **Jupyter Notebook** — model experimentation and evaluation
- **Streamlit** — app deployment and user interface

---

## Key Outputs
This project is expected to produce:
- A cleaned and structured analytical dataset
- SQL scripts for data preparation and analysis
- A Power BI dashboard for operational insight
- A machine learning model for prolonged-stay prediction
- A Streamlit web app for interactive risk prediction
- Business recommendations based on findings

---

## Repository Structure
```text
healthcare-los-project/
│
├── README.md
├── sql/
│   ├── 01_data_cleaning.sql
│   ├── 02_feature_engineering.sql
│   └── 03_analysis_queries.sql
│
├── data/
│   └── healthcare_features_sample.csv
│
├── notebooks/
│   └── healthcare_los_modelling.ipynb
│
├── powerbi/
│   └── healthcare_dashboard.pbix
│
├── streamlit_app/
│   └── app.py
│
└── images/
    └── dashboard-preview.png

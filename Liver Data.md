 🧪 Liver Data Interactive Dashboard

An interactive data visualization dashboard built using **R Shiny** to analyze liver patient data.
This project helps in exploring trends, comparisons, and relationships in medical data for better insights and decision-making.

Project Overview

This dashboard provides a user-friendly interface to:

* Analyse liver-related health metrics
* Explore patterns across gender and disease classification
* Visualize trends and relationships in the dataset

The application is fully interactive and designed for **data exploration and business/medical insights**.

Objectives

* Perform data preprocessing and cleaning
* Build interactive visualizations using Shiny
* Enable filtering and dynamic analysis
* Extract meaningful insights from the dataset

Technologies Used

* **R Programming**
* **Shiny**
* **ggplot2**
* **Plotly**
* **dplyr / tidyverse**
* **DT (Data Tables)**
* **shinythemes**

Features

Data Preprocessing

* Handled missing values using median imputation
* Converted categorical variables (Gender, Class)
* Added date field for time-series analysis

Dashboard Components

* 📅 Time-series analysis (Bilirubin trends)
* 👨 Gender-wise comparison
* 🧬 Disease classification analysis
* 📊 Distribution plots (Histogram)
* 🔗 Relationship analysis (Scatter plot)
* 📋 Interactive data table

Interactivity

  * Filters:
  * Date range
  * Gender
  * Disease Class
  * Dynamic updates for all visualizations
  * Hover tooltips (via Plotly)

Error Handling

* Handles empty datasets gracefully
* Displays message when no data is available

Key Insights

* Liver disease cases show higher bilirubin levels
* Significant variation exists between patient groups
* Strong relationships observed between SGPT and SGOT levels
* Gender-based differences can be analyzed dynamically

How to Run the Project

 Step 1: Clone Repository
bash
git clone https://github.com/your-username/liver-dashboard.git
cd liver-dashboard


Step 2: Open in RStudio

* Open `app.R`

Step 3: Install Required Packages

```r
install.packages(c("shiny","tidyverse","plotly","DT","lubridate","shinythemes"))
```

### Step 4: Run the App

```r
shiny::runApp()
```

Project Structure

liver-dashboard/
│
├── app.R                # Main Shiny application
├── Liver Data.csv      # Dataset
└── README.md           # Project documentation

Future Enhancements

* Add machine learning predictions
* Deploy dashboard online (ShinyApps.io)
* Add more advanced medical analytics
* Improve UI with advanced themes

Author

**Akash D**
Data Science Student

Acknowledgment

This project was developed as part of an academic assignment to demonstrate skills in:

* Data visualization
* Dashboard development
* Interactive analytics

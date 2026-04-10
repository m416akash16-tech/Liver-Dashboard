# install.packages(c("shiny","tidyverse","plotly","DT","lubridate","shinythemes"))

library(shiny)
library(tidyverse)
library(plotly)
library(DT)
library(lubridate)
library(shinythemes)

# -----------------------------
# LOAD DATA
# -----------------------------
data <- read.csv("C:/Users/AKASH D/Downloads/Liver Data.csv", stringsAsFactors = FALSE)

colnames(data) <- c("age","gender","tb","db","alkphos","sgpt","sgot","tp","alb","ag_ratio","class")

# -----------------------------
# PREPROCESSING (ROBUST)
# -----------------------------

# Fix gender (handles 0/1/2 safely)
data$gender <- as.character(data$gender)
data$gender[data$gender %in% c("1")] <- "Male"
data$gender[data$gender %in% c("0","2")] <- "Female"
data$gender[!data$gender %in% c("Male","Female")] <- "Female"
data$gender <- factor(data$gender, levels = c("Male","Female"))

# Fix class
data$class <- as.character(data$class)
data$class[data$class == "1"] <- "Liver Disease"
data$class[data$class == "2"] <- "No Disease"
data$class[!data$class %in% c("Liver Disease","No Disease")] <- "No Disease"
data$class <- factor(data$class, levels = c("Liver Disease","No Disease"))

# Add date column
set.seed(123)
data$date <- Sys.Date() - sample(1:1000, nrow(data), replace = TRUE)

# Handle missing values safely
data <- data %>%
  mutate(across(where(is.numeric), ~ replace_na(., median(., na.rm = TRUE))))

# -----------------------------
# UI
# -----------------------------
ui <- fluidPage(
  theme = shinytheme("cerulean"),
  
  titlePanel("🧪 Liver Data Interactive Dashboard"),
  
  sidebarLayout(
    sidebarPanel(
      h4("Filters"),
      
      dateRangeInput("dateRange", "Select Date:",
                     start = min(data$date),
                     end = max(data$date)),
      
      selectInput("gender", "Select Gender:",
                  choices = c("All", "Male", "Female")),
      
      selectInput("class", "Select Class:",
                  choices = c("All", "Liver Disease", "No Disease")),
      
      br(),
      textOutput("noDataMsg")
    ),
    
    mainPanel(
      tabsetPanel(
        tabPanel("Overview",
                 plotlyOutput("timePlot"),
                 plotlyOutput("genderPlot"),
                 plotlyOutput("classPlot")
        ),
        tabPanel("Distribution",
                 plotlyOutput("distPlot")
        ),
        tabPanel("Relationship",
                 plotlyOutput("scatterPlot")
        ),
        tabPanel("Table",
                 DTOutput("table")
        )
      )
    )
  )
)

# -----------------------------
# SERVER
# -----------------------------
server <- function(input, output) {
  
  # FILTER DATA
  filtered_data <- reactive({
    df <- data %>%
      filter(date >= input$dateRange[1] & date <= input$dateRange[2])
    
    if(input$gender != "All"){
      df <- df %>% filter(gender == input$gender)
    }
    
    if(input$class != "All"){
      df <- df %>% filter(class == input$class)
    }
    
    df
  })
  
  # MESSAGE
  output$noDataMsg <- renderText({
    if(nrow(filtered_data()) == 0){
      "⚠ No data available for selected filters"
    } else {
      ""
    }
  })
  
  # -----------------------------
  # TIME SERIES
  # -----------------------------
  output$timePlot <- renderPlotly({
    df <- filtered_data()
    validate(need(nrow(df) > 0, ""))
    
    df_summary <- df %>%
      group_by(date) %>%
      summarise(avg_tb = mean(tb, na.rm = TRUE), .groups = "drop")
    
    p <- ggplot(df_summary, aes(x = date, y = avg_tb)) +
      geom_line(color = "#007BFF", linewidth = 1) +
      theme_minimal() +
      labs(title = "📅 Bilirubin Trend Over Time")
    
    ggplotly(p)
  })
  
  # -----------------------------
  # GENDER
  # -----------------------------
  output$genderPlot <- renderPlotly({
    df <- filtered_data()
    validate(need(nrow(df) > 0, ""))
    
    df_summary <- df %>%
      group_by(gender) %>%
      summarise(avg_tb = mean(tb, na.rm = TRUE), .groups = "drop")
    
    p <- ggplot(df_summary, aes(x = gender, y = avg_tb, fill = gender)) +
      geom_bar(stat = "identity") +
      scale_fill_brewer(palette = "Set2") +
      theme_minimal() +
      labs(title = "👨 Gender-wise Analysis")
    
    ggplotly(p)
  })
  
  # -----------------------------
  # CLASS
  # -----------------------------
  output$classPlot <- renderPlotly({
    df <- filtered_data()
    validate(need(nrow(df) > 0, ""))
    
    df_summary <- df %>%
      group_by(class) %>%
      summarise(avg_tb = mean(tb, na.rm = TRUE), .groups = "drop")
    
    p <- ggplot(df_summary, aes(x = class, y = avg_tb, fill = class)) +
      geom_bar(stat = "identity") +
      scale_fill_brewer(palette = "Set1") +
      theme_minimal() +
      labs(title = "🧬 Disease Classification")
    
    ggplotly(p)
  })
  
  # -----------------------------
  # DISTRIBUTION
  # -----------------------------
  output$distPlot <- renderPlotly({
    df <- filtered_data()
    validate(need(nrow(df) > 0, ""))
    
    p <- ggplot(df, aes(x = tb)) +
      geom_histogram(bins = 30, fill = "#17A2B8") +
      theme_minimal() +
      labs(title = "📊 Bilirubin Distribution")
    
    ggplotly(p)
  })
  
  # -----------------------------
  # SCATTER
  # -----------------------------
  output$scatterPlot <- renderPlotly({
    df <- filtered_data()
    validate(need(nrow(df) > 0, ""))
    
    p <- ggplot(df, aes(x = sgpt, y = sgot, color = gender)) +
      geom_point(size = 2) +
      scale_color_brewer(palette = "Dark2") +
      theme_minimal() +
      labs(title = "🔬 SGPT vs SGOT")
    
    ggplotly(p)
  })
  
  # -----------------------------
  # TABLE
  # -----------------------------
  output$table <- renderDT({
    df <- filtered_data()
    validate(need(nrow(df) > 0, ""))
    
    datatable(df, options = list(pageLength = 10))
  })
}

# -----------------------------
# RUN APP
# -----------------------------
shinyApp(ui, server)


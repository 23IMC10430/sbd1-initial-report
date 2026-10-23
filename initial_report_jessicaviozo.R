---
  title: "Initial Report Statistics and Big Data Analysis"
author: "Jessica Vanessa Iozo"
date: "2026-10-21"
output: pdf_document
---
  
  ## 1. Dataset
  ```{r}
# Load the dataset
x <- read.csv("Student Depression Dataset.csv")
```

The “Student Depression Dataset” is used to analyze mental health trends and predictors of depression among students.
It is available on kaggle.com: https://www.kaggle.com/datasets/hopesb/student-depression-dataset. 

The data is provided in a CSV file, where each row represents one student (data point). The features contain demographic information (e.g.: Age,
                                                                                                                                      Gender, City), academic factors (e.g.: Academic.Pressure, Study.Satisfaction), work-related factors (e.g.: Profession, Work.Pressure) and
lifestyle habits (e.g.: Sleep.Duration, Dietary.Habits) of every student. 
The mental health background of every subject is described by the variable "Family.History.of.Mental.Illness". 
The target variable (Depression), shows a binary variable (1/0), which makes the dataset suitable for classification tasks.

The dataset serves for research purposes in fields of psychology, data science and education. Identifying the factors that contribute to
student depression is highly important, because it can support the design of proactive early intervention strategies (Note: the dataset is
                                                                                                                      tagged as synthetic on the website, so I assume that the aim is to test how a strategy for prevention can get created if data would be available
                                                                                                                      on this topic).

## 2. Variables
```{r}
# Shows the structure of the data frame: number of rows and columns,
# each variable's name, data type and first values
# (output cut at 80 characters per line to fit the page).
str(x, width = 80, strict.width = "cut")
```

The dataset contains demographic and academic information, lifestyle and mental health of every subject, in this case students:
  
  - Demographic information: id, Gender, Age, City, Profession
- Academic/work situation: Academic.Pressure, Work.Pressure, CGPA, Study.Satisfaction, Job.Satisfaction, Degree, Work.Study.Hours
- Lifestyle: Sleep.Duration, Dietary.Habits, Financial.Stress
- Mental health: Have.you.ever.had.suicidal.thoughts.., Family.History.of.Mental.Illness
- Target variable: Depression 1/0 (1 = depressed, 0 = not depressed)

## 3. Variables & Observations
```{r}
# Returns the number of rows and columns: 27901 observations, 18 variables.
dim(x)
```

The dataset contains 18 variables (features) and 27,901 observations (data points as students).

## 4. Categorical or Numeric Characteristics
- Numeric (continuous) => Age, CGPA 
- Numeric (discrete) => Work.Study.Hours (0-12 hours)
- Numeric (ordinal scale 0–5) => Academic.Pressure, Work.Pressure, Study.Satisfaction, Job.Satisfaction, Financial.Stress (1-5)
- Categorical (nominal) => Gender, City, Profession, Sleep.Duration, Dietary.Habits, Degree, Have.you.ever.had.suicidal.thoughts.., Family.History.of.Mental.Illness
- Binary (target) => Depression
- Identifier => id (no analytical meaning)

## 5. Basic Statistics

### 5.1 Variables with almost no variation
```{r}
# frequency of each Work.Pressure value
table(x$Work.Pressure)              
# frequency of each Job.Satisfaction value
table(x$Job.Satisfaction)           
# number of respondents who are students
sum(x$Profession == "Student")      
```

Three variables carry almost no information, because nearly all respondents are students and not employees. Out of 27,901 responses:
  
  - Work.Pressure is 0 for 27,898.
- Job.Satisfaction is 0 for 27,893.
- Profession is “Student” for 27,870.

These three variables are therefore excluded from further analysis.

### 5.2 Summary of the numeric variables
```{r}
# select the numeric variables used for the analysis
num_vars <- c("Age", "CGPA", "Academic.Pressure", "Study.Satisfaction",
              "Financial.Stress", "Work.Study.Hours")
summary(x[num_vars])
```

The average student is about 26 years old, has a CGPA of 7.66 (scale 0–10) and studies or works about 7 hours per day. 
Missing values are rare: only 3 are missing, all in Financial.Stress.

\newpage
### 5.3 Target variable
```{r}
# number of students per class
table(x$Depression)  
# share per class in 5, 1 decimal
round(prop.table(table(x$Depression)) * 100, 1)
```

16,336 students (58.6 %) are classified as depressed and 11,565 (41.4 %) are not. The two classes are therefore reasonably balanced.

\newpage
## 6. Plot

```{r}
# exclude the 9 cases with pressure 0
d <- subset(x, Academic.Pressure > 0)
# depression rate in % for each pressure level
share <- tapply(d$Depression, d$Academic.Pressure, mean) * 100
# bar chart of the depression rate per level
bp <- barplot(share,
              ylim = c(0, 100),
              col = "lightblue",
              border = NA,
              xlab = "Academic Pressure (1 = low, 5 = high)",
              ylab = "Share of depressed students (%)",
              main = "Depression rate by academic pressure")
# % labels above bars
text(bp, share + 4, paste0(round(share), "%"))
# overall rate as reference
abline(h = mean(d$Depression) * 100, lty = 2, col = "grey")
```

I chose a bar chart because it answers one clear question: does the depression rate rise with academic pressure? Percentages make the differently sized groups comparable and the
line marks the overall rate. The rate rises steadily from about 19 % at the lowest to 86 % at the highest level (9 students with a value of 0 were excluded). 
This shows a strong association, but not a causal effect.
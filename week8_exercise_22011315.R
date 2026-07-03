# WEEK 8 Exercise
# Data Manipulation, Descriptive Analytics and Data Handling
#EIMAN DARWISY BIN MOHD NIZAM
#22011315

library(dplyr)

# Load dataset
student_data <- read.csv("student_data.csv")

# 1. Show details of students whose final_exam_mark is greater than 80%
students_above_80 <- student_data %>%
  filter(final_exam_mark > 80)

View(students_above_80)
students_above_80


# 2. Arrange dataset in ascending order based on coursework_mark
arranged_data <- student_data %>%
  arrange(coursework_mark)

View(arranged_data)
arranged_data


# 3. Display only student_name and final_exam_mark attributes
selected_data <- student_data %>%
  select(student_name, final_exam_mark)

View(selected_data)
selected_data


# 4. Specify number of rows and columns
nrow(student_data)
ncol(student_data)
dim(student_data)


# 5. Obtain dataset details
str(student_data)
summary(student_data)
head(student_data)
tail(student_data)
glimpse(student_data)


# 6. Identify and detect outliers using IQR method

# Outlier detection for coursework_mark
boxplot(student_data$coursework_mark,
        main = "Boxplot of Coursework Mark",
        ylab = "Coursework Mark")

Q1_coursework <- quantile(student_data$coursework_mark, 0.25)
Q3_coursework <- quantile(student_data$coursework_mark, 0.75)
IQR_coursework <- IQR(student_data$coursework_mark)

lower_coursework <- Q1_coursework - 1.5 * IQR_coursework
upper_coursework <- Q3_coursework + 1.5 * IQR_coursework

lower_coursework
upper_coursework

coursework_outliers <- student_data %>%
  filter(coursework_mark < lower_coursework | coursework_mark > upper_coursework)

coursework_outliers


# Outlier detection for final_exam_mark
boxplot(student_data$final_exam_mark,
        main = "Boxplot of Final Exam Mark",
        ylab = "Final Exam Mark")

Q1_final <- quantile(student_data$final_exam_mark, 0.25)
Q3_final <- quantile(student_data$final_exam_mark, 0.75)
IQR_final <- IQR(student_data$final_exam_mark)

lower_final <- Q1_final - 1.5 * IQR_final
upper_final <- Q3_final + 1.5 * IQR_final

lower_final
upper_final

final_outliers <- student_data %>%
  filter(final_exam_mark < lower_final | final_exam_mark > upper_final)

final_outliers
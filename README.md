# Week 8 Exercise: Data Manipulation, Descriptive Analytics and Data Handling

This repository contains the R solution for Week 8 exercise.

## Dataset

The dataset used is `student_data.csv`.

## Tasks Completed

1. Show students whose final exam mark is greater than 80%.
2. Arrange the dataset in ascending order based on coursework mark.
3. Display only student name and final exam mark.
4. Specify the number of rows and columns in the dataset.
5. Obtain dataset details using R functions.
6. Identify and detect outliers using boxplot and IQR method.

## Tools Used

- R
- RStudio
- dplyr package

## Files

- `student_data.csv` - Dataset used for the exercise
- `week8_exercise.R` - R script containing all exercise answers

## Outlier Detection Result

Based on the IQR method:

- No outliers were detected in `coursework_mark`.
- No outliers were detected in `final_exam_mark`.

For `coursework_mark`, the lower limit is 18 and the upper limit is 106.

For `final_exam_mark`, the lower limit is 31.625 and the upper limit is 84.625.
# Getting and Cleaning Data Course Project

This repository contains the course project for Getting and Cleaning Data.

## Files
- run_analysis.R: R script that downloads, cleans, and summarizes the data.
- CodeBook.md: Description of the variables and transformations.
- tidy_data.txt: Final tidy data set.

## How the script works
1. Downloads and unzips the UCI HAR Dataset.
2. Merges the training and test sets into one data set.
3. Extracts only the measurements on the mean and standard deviation.
4. Uses descriptive activity names for the activities.
5. Labels the data set with descriptive variable names.
6. Creates a second tidy data set with the average of each variable for each activity and each subject.
7. Writes the final data set to tidy_data.txt.

## Output
The tidy_data.txt file has 180 rows and 68 columns: 30 subjects, 6 activities, subject and activity columns, and 66 averaged measurement variables.
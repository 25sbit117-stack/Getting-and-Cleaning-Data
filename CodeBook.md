# Code Book

## Data source
Human Activity Recognition Using Smartphones Dataset (UCI HAR Dataset).

## Variables
- subject: ID of the subject, from 1 to 30.
- activity: Activity name. One of WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, and LAYING.
- The remaining 66 variables are the average of mean and standard deviation measurements from the accelerometer and gyroscope.

Variable names were made descriptive:
- t was replaced with time.
- f was replaced with frequency.
- Acc was replaced with Accelerometer.
- Gyro was replaced with Gyroscope.
- Mag was replaced with Magnitude.
- BodyBody was replaced with Body.
- Parentheses and hyphens were removed.

Examples:
- timeBodyAccelerometermeanX
- timeBodyAccelerometerstdX
- frequencyBodyGyroscopemeanX
- frequencyBodyGyroscopeMagnitudeStd

## Transformations
1. The training and test data sets were merged.
2. Only variables containing mean() or std() were selected.
3. Activity codes were replaced with descriptive activity names.
4. Descriptive variable names were applied.
5. The average of each variable was calculated for each subject and each activity.

## Output data
The final tidy data set, tidy_data.txt, has 180 rows and 68 columns. Each row is one subject and one activity combination.

## Variables in tidy_data.txt
- subject: ID of the volunteer, from 1 to 30.
- activity: WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING or LAYING.
- The other 66 columns are the average of mean() and std() measurements.
- time variables are time domain signals.
- frequency variables are frequency domain signals from FFT.
- BodyAccelerometer and GravityAccelerometer are acceleration signals.
- BodyGyroscope is angular velocity from the gyroscope.
- Jerk signals are derived from body linear acceleration and angular velocity.
- Magnitude is the Euclidean norm of the three dimensional signals.
- X, Y and Z are the three axes.
- mean is the mean value and std is the standard deviation.
- All measurement values are normalized and bounded within -1 and 1.

## Example variables
- timeBodyAccelerometermeanX
- timeBodyAccelerometerstdX
- timeGravityAccelerometermeanY
- timeBodyGyroscopemeanZ
- timeBodyAccelerometerJerkMagnitudeMean
- frequencyBodyAccelerometermeanX
- frequencyBodyGyroscopeJerkMagnitudemean

## Tidy data principles
- Each variable forms a column.
- Each observation forms a row.
- Each row is one subject and activity combination.
- Variable names are descriptive and activity names are descriptive.

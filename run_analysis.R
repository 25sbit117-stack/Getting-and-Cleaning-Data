if (!file.exists("UCI HAR Dataset")) {
  download.file("https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip", "data.zip")
  unzip("data.zip")
}
features <- read.table("UCI HAR Dataset/features.txt")
activity_labels <- read.table("UCI HAR Dataset/activity_labels.txt")
X_train <- read.table("UCI HAR Dataset/train/X_train.txt")
y_train <- read.table("UCI HAR Dataset/train/y_train.txt")
subject_train <- read.table("UCI HAR Dataset/train/subject_train.txt")
X_test <- read.table("UCI HAR Dataset/test/X_test.txt")
y_test <- read.table("UCI HAR Dataset/test/y_test.txt")
subject_test <- read.table("UCI HAR Dataset/test/subject_test.txt")
X <- rbind(X_train, X_test)
y <- rbind(y_train, y_test)
subject <- rbind(subject_train, subject_test)
names(X) <- features$V2
X <- X[, grep("mean\\(\\)|std\\(\\)", names(X))]
y$V1 <- activity_labels[y$V1, 2]
names(y) <- "activity"
names(subject) <- "subject"
data <- cbind(subject, y, X)
names(data) <- gsub("^t", "time", names(data))
names(data) <- gsub("^f", "frequency", names(data))
names(data) <- gsub("Acc", "Accelerometer", names(data))
names(data) <- gsub("Gyro", "Gyroscope", names(data))
names(data) <- gsub("Mag", "Magnitude", names(data))
names(data) <- gsub("BodyBody", "Body", names(data))
names(data) <- gsub("\\(\\)", "", names(data))
names(data) <- gsub("-", "", names(data))
tidy_data <- aggregate(. ~ subject + activity, data, mean)
tidy_data <- tidy_data[order(tidy_data$subject, tidy_data$activity), ]
write.table(tidy_data, "tidy_data.txt", row.names = FALSE)
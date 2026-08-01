CREATE DATABASE healthcare_db;
USE healthcare_db;
SELECT * FROM health_dataset;
-- WHERE
SELECT * FROM health_dataset WHERE age > 60;
SELECT * FROM health_dataset WHERE Gender = 'Female';
SELECT * FROM health_dataset WHERE Smoking = 1 AND Diabetes = 1;
-- OERDER BY
SELECT * FROM health_dataset ORDER BY Cholesterol DESC;
SELECT * FROM health_dataset ORDER BY BMI ASC;
-- DISTINCT
SELECT DISTINCT ExerciseLevel FROM health_dataset;
-- AGGREGRATION
SELECT COUNT(*) AS total_patients FROM health_dataset;
SELECT AVG(Age) AS average_age FROM health_dataset;
SELECT MAX(BloodPressure) AS highest_bp FROM health_dataset;
SELECT MIN(Cholesterol) AS lowest_cholesterol FROM health_dataset;
SELECT AVG(BMI) AS avg_bmi FROM health_dataset;
-- GROUP BY
SELECT Gender, AVG(Cholesterol) AS avg_cholesterol FROM health_dataset GROUP BY Gender;
SELECT Smoking, COUNT(*) AS total_heart_patients FROM health_dataset WHERE HeartDisease = 1 GROUP BY Smoking;
SELECT Gender, SUM(Cholesterol) AS total_cholesterol FROM health_dataset GROUP BY Gender HAVING SUM(Cholesterol) > 100000;
SELECT Gender, COUNT(*) AS total FROM health_dataset GROUP BY Gender HAVING COUNT(*) > 400;







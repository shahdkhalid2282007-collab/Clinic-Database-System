/*The following query is used for displaying the patient's ID, name, and chronic diseases if the patient has chronic diseases*/
SELECT ID, Fname, Lname, Chronic_dis
FROM Patient
WHERE Chronic_dis IS NOT NULL;

/*The following query is used for displaying the doctor's ID, specialty, and consultation fee if the fee is 400 or more, sorted by consultation fee in descending order*/
SELECT Employee_ID, Specialty, Consultation_Fee
FROM Doctor
WHERE Consultation_Fee >= 400
ORDER BY Consultation_Fee DESC;

/*The following query is used for displaying the appointment number, date, status, patient ID, and doctor ID if the appointment is cancelled or the patient did not attend, sorted by date in ascending order*/
SELECT number, Date, status, Patient_ID, Doctor_Employee_ID
FROM Appointment
WHERE status IN ('Cancelled', 'No Show')
ORDER BY Date ASC;

/*The following query is used for displaying the payment number, visit record ID, price, date, method, and status if the payment is pending, sorted by price in descending order*/
SELECT Number, Visit_Recorded_ID, Price, Date, Method, Status
FROM Payment
WHERE Status = 'Pending'
ORDER BY Price DESC;

/*The following query is used for displaying the employee ID, first name, last name, hire date, and basic salary if the employee was hired between 2020 and 2022, sorted by hire date in ascending order*/
SELECT ID, Fname, Lname, Hire_date, BSalary
FROM Employee
WHERE Hire_date BETWEEN '2020-01-01' AND '2022-12-31'
ORDER BY Hire_date ASC;

/*The following query is used for displaying the appointment number, date, status, visit ID, and diagnosis for all appointments, including appointments without recorded visits*/
SELECT A.number, A.Date, A.status, V.ID, V.Diagnosis
FROM Visit_Recorded V
RIGHT JOIN Appointment A
ON V.Appointment_number = A.number;

/*The following query is used for displaying the doctor's ID, name, specialty, working day, start time, and end time*/
SELECT E.ID, E.Fname, E.Lname, D.Specialty,
       S.Day, S.Start_time, S.End_time
FROM Doctor D
INNER JOIN Employee E
ON D.Employee_ID = E.ID
INNER JOIN Doctor_schedule S
ON D.Employee_ID = S.Doctor_Employee_ID;

/*The following query is used for displaying the receptionist ID, name, appointment number, date, and status for appointments handled by each receptionist*/
SELECT E.ID, E.Fname, E.Lname,
       A.number, A.Date, A.status
FROM Receptionist R
INNER JOIN Employee E
ON R.Employee_ID = E.ID
INNER JOIN Appointment A
ON R.Employee_ID = A.Receptionist_Employee_ID;

/*The following query is used for displaying the patient ID, name, and number of phone numbers for patients who have more than one phone number*/
SELECT P.ID, P.Fname, P.Lname, COUNT(PP.Pnumber) AS Phone_Count
FROM Patient P, Patient_Phone PP
WHERE P.ID = PP.Patient_ID
GROUP BY P.ID, P.Fname, P.Lname
HAVING COUNT(PP.Pnumber) > 1;

/*The following query is used for displaying the department ID, department name, and number of doctors in each department, sorted by doctors count in descending order*/
SELECT Dep.ID, Dep.Name, COUNT(D.Employee_ID) AS Doctors_Count
FROM Department Dep, Doctor D, Employee E
WHERE Dep.ID = D.Department_ID
AND D.Employee_ID = E.ID
GROUP BY Dep.ID, Dep.Name
ORDER BY Doctors_Count DESC;

/*The following query is used for displaying the prescription number, prescription date, medicine name, dosage, and duration, sorted by prescription number*/
SELECT PR.number, PR.Date, M.Name, M.Dosage, M.Duration
FROM Prescription PR, Medicine M
WHERE PR.number = M.Prescription_number
ORDER BY PR.number;

/*The following query is used for displaying the accountant ID, name, payment number, price, and payment method*/
SELECT E.ID, E.Fname, E.Lname,
       P.Number, P.Price, P.Method
FROM Employee E, Accountant A, Payment P
WHERE E.ID = A.Employee_ID
AND A.Employee_ID = P.Accountant_Employee_ID;

/*The following query is used for displaying the employee ID, name, and phone numbers of all employees*/
SELECT E.ID, E.Fname, E.Lname, EP.Pnumber
FROM Employee E, Employee_Phone EP
WHERE E.ID = EP.Employee_ID
ORDER BY E.ID;

/*The following query is used for displaying the prescription number, diagnosis, medicine name, dosage, and frequency*/
SELECT PR.number, V.Diagnosis,
       M.Name, M.Dosage, M.Frequency
FROM Prescription PR, Visit_Recorded V, Medicine M
WHERE PR.Visit_Recorded_ID = V.ID
AND PR.number = M.Prescription_number;

/*The following query is used for displaying the department name and average consultation fee, sorted by average fee in descending order*/
SELECT Dep.Name, AVG(D.Consultation_Fee) AS Average_Fee
FROM Department Dep, Doctor D
WHERE Dep.ID = D.Department_ID
GROUP BY Dep.Name
ORDER BY Average_Fee DESC;

/*The following query is used for displaying the department name and highest consultation fee among its doctors, sorted by highest fee in descending order*/
SELECT Dep.Name, MAX(D.Consultation_Fee) AS Highest_Fee
FROM Department Dep, Doctor D
WHERE Dep.ID = D.Department_ID
GROUP BY Dep.Name
ORDER BY Highest_Fee DESC;

/*The following query is used for displaying the department name and number of doctors in departments that have more than two doctors, sorted by doctors count in descending order*/
SELECT Dep.Name, COUNT(D.Employee_ID) AS Doctors_Count
FROM Department Dep, Doctor D
WHERE Dep.ID = D.Department_ID
GROUP BY Dep.Name
HAVING COUNT(D.Employee_ID) > 2
ORDER BY Doctors_Count DESC;

/*The following query is used for displaying the accountant ID, name, and total payment amount for accountants whose total payments exceed 1000, sorted by total payments in descending order*/
SELECT E.ID, E.Fname, E.Lname,
       SUM(P.Price) AS Total_Payments
FROM Employee E, Accountant A, Payment P
WHERE E.ID = A.Employee_ID
AND A.Employee_ID = P.Accountant_Employee_ID
GROUP BY E.ID, E.Fname, E.Lname
HAVING SUM(P.Price) > 1000
ORDER BY Total_Payments DESC;

/*The following query is used for displaying the patient ID and name of patients who have an emergency contact, sorted by patient ID in ascending order*/
SELECT ID, Fname, Lname
FROM Patient
WHERE ID IN (
    SELECT Patient_ID
    FROM EContact
)
ORDER BY ID ASC;

/*The following query is used for displaying the ID and name of doctors whose specialty contains the word "Cardio", sorted by first name in ascending order*/
SELECT ID, Fname, Lname
FROM Employee
WHERE ID IN (
    SELECT Employee_ID
    FROM Doctor
    WHERE Specialty LIKE '%Cardio%'
)
ORDER BY Fname ASC;

/*The following query is used for displaying the employee ID, name, and basic salary of employees whose salary is higher than the average salary, sorted by salary in descending order*/
SELECT ID, Fname, Lname, BSalary
FROM Employee
WHERE BSalary > (
    SELECT AVG(BSalary)
    FROM Employee
)
ORDER BY BSalary DESC;

/*The following query is used for displaying the ID and specialty of doctors who are not department managers, sorted by doctor ID in ascending order*/
SELECT Employee_ID, Specialty
FROM Doctor
WHERE Employee_ID NOT IN (
    SELECT Doctor_Employee_ID
    FROM Department
    WHERE Doctor_Employee_ID IS NOT NULL
)
ORDER BY Employee_ID ASC;

/*The following query is used for displaying the patient ID and number of completed appointments for patients who have more than one completed appointment, sorted by appointment count in descending order*/
SELECT Patient_ID, COUNT(number) AS Completed_Count
FROM Appointment
WHERE status = 'Completed'
GROUP BY Patient_ID
HAVING COUNT(number) > 1
ORDER BY Completed_Count DESC;

/*The following query is used for displaying the patient ID and name of patients who have appointments in December 2026, sorted by first name in ascending order*/
SELECT ID, Fname, Lname
FROM Patient
WHERE ID IN (
    SELECT Patient_ID
    FROM Appointment
    WHERE Date BETWEEN '2026-12-01' AND '2026-12-31'
)
ORDER BY Fname ASC;

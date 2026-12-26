# Clinic Database System

A team academic project developed for **COMP 207 -- Database Systems**
at the Faculty of Science, Ain Shams University.

The project designs and implements a relational database for managing
the main operations of a clinic, including patient records,
appointments, medical visits, prescriptions, employee information,
doctor schedules, departments, and payments.

## Project Overview

The database is designed to address common clinic-management challenges,
such as: - Keeping patient details, phone numbers, and emergency
contacts organized. - Organizing appointments and connecting each
appointment to its patient, doctor, and receptionist. - Linking visits,
diagnoses, prescriptions, and payments. - Reducing repeated or
inconsistent data. - Organizing employee, department, doctor-schedule,
and payment information.

## Main Database Components

The database includes the following entities and related tables:

-   **Patient** and **Patient_Phone**
-   **Emergency Contact** and **EContact_Phone**
-   **Employee** and **Employee_Phone**
-   **Doctor**, **Receptionist**, and **Accountant**
-   **Department** and **Doctor_schedule**
-   **Appointment**
-   **Visit_Recorded**
-   **Prescription** and **Medicine**
-   **Payment**

The design includes primary keys, foreign keys, and integrity
constraints to define and maintain relationships between the database
tables.

## Database Views

The project includes three SQL views for different clinic roles:

1.  **`doctor_view`** -- Displays doctors' appointments with patient
    medical information and completed visit records.
2.  **`receptionist_view`** -- Displays appointment information, patient
    contact numbers, doctor details, specialty, and consultation fee,
    without medical data.
3.  **`accountant_view`** -- Displays payment information with the
    related patient, doctor, specialty, and accountant identifier,
    without medical data.

## Project Files

The project folder contains the following files:

  -------------------------------------------------------------------------
  File                                  Description
  ------------------------------------- -----------------------------------
  `report ofclinic.pdf`                 Complete project report, including
                                        the problem statement, project
                                        importance, user requirements, EER
                                        diagram, relational model, database
                                        integrity, SQL scripts, Workbench
                                        diagram, views, and query results.

  `report of clinic.docx`               Editable Word version of the
                                        project report.

  `SQL Of Creation,insert,view.sql`     SQL script containing the database
                                        creation, data insertion, and view
                                        definitions.

  `Queries of clinic.sql`               SQL queries used in the project.

  `workbench of clinic.mwb`             MySQL Workbench model file.

  `Clinic Database Presentation.pdf`    PDF version of the project
                                        presentation.

  `Clinic Database Presentation.pptx`   Editable PowerPoint version of the
                                        project presentation.
  -------------------------------------------------------------------------

## How to Run the Database

1.  Install and open **MySQL** and **MySQL Workbench**.
2.  Open `SQL Of Creation,insert,view.sql` in MySQL Workbench.
3.  Execute the script to create the database, insert the sample data,
    and create the views.
4.  Open `Queries of clinic.sql` and execute the queries you want to
    test.
5.  Open `workbench of clinic.mwb` in MySQL Workbench to view the
    database model.

> Run the main SQL script before running the queries.

## Project Demonstration Video

[Watch the Clinic Database Project
Demonstration](https://drive.google.com/file/d/1FXII0mQusnmsK2IYOgCSL2GpE00i2zk5/view?usp=sharing)


## Project Team

-   Aya Sayed Mostafa
-   Amira Sayed Esmail
-   Bassant Haitham Mohamed
-   Shahd Khaled Mohamed
-   Noha AbdAl_Rahem Fathy
-   Jana Yahya Mohamed
-   Amani Ahmed Mohamed

## Course Supervisors

-   Dr. Mohamed Hashem
-   Dr. Rania

## Tools & Technologies

-   MySQL
-   MySQL Workbench
-   SQL

## My Contribution

-   Collaborated with the team on requirements gathering and EER diagram
    design.
-   Wrote the SQL database creation script.
-   Contributed to the database views with the team.
-   Prepared the project presentation.
-   Recorded a video explaining the project and its database design.

------------------------------------------------------------------------

**Course:** COMP 207 -- Database Systems\
**Project:** Clinic Database System

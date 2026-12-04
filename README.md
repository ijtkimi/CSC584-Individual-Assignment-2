# CSC584 Individual Assignment 2 – Student Profile Management System

* **Name:** MUHAMMAD IZZAT HAKIMI BIN KHAIRUDIN
* **Student ID:** 2025124107
* **Course:** CSC584 – Enterprise Programming
* **Group:** CDCS2404B

## Project Overview
A web-based Student Profile Management System built using the **MVC (Model-View-Controller)** architecture in **NetBeans IDE 8.2** with **Java Servlets**, **JavaBeans**, **JSP**, **JDBC**, and **Apache Derby (Java DB)** running on **GlassFish Server 4.1.1**.

## System Features
* **Create Profile (`index.jsp`):** Registers new student details (`studentID`, `studentname`, `programme`, `email`, `hobbies`, `introduction`) into `StudentProfileDB`.
* **Profile Confirmation (`profile.jsp`):** Displays the newly created or updated profile record using `<jsp:useBean>` and `<jsp:getProperty>`.
* **View & Search Profiles (`viewProfiles.jsp`):** Lists all student profiles from the database and supports real-time keyword search by Student ID or Student Name.
* **Edit Profile (`editProfile.jsp`):** Allows updating existing student details while keeping the primary key (`studentID`) read-only.
* **Delete Profile:** Removes individual records from the database with a JavaScript confirmation prompt.

## Database Setup
1. Start Apache Derby (Java DB) in NetBeans **Services** and create a database named `StudentProfileDB` (User: `app`, Password: `app`).
2. Execute the included `database.sql` script to create the `Profile` table and insert the initial sample records.

## Application Screenshots

### 1. Register Student Profile (`index.jsp`)
<img width="1871" height="907" alt="index" src="https://github.com/user-attachments/assets/28c418a6-6c1b-4b3d-ad19-10931920672e" />

### 2. Submitted Profile Confirmation (`profile.jsp`)
<img width="1902" height="907" alt="ouput" src="https://github.com/user-attachments/assets/e1e92d92-9639-4f4c-90fb-5475730494bf" />

### 3. View All Profiles & Search (`viewProfiles.jsp`)
<img width="1901" height="911" alt="liststudent" src="https://github.com/user-attachments/assets/af30b23e-9d62-4adb-a1c1-2c3d7d8099c2" />

<img width="1897" height="907" alt="search" src="https://github.com/user-attachments/assets/b510567c-7e5b-4bb9-9aa6-f81005d67511" />

### 4. Edit Student Profile (`editProfile.jsp`)
<img width="1870" height="907" alt="edit" src="https://github.com/user-attachments/assets/a128da8d-9b32-4108-905a-d50a3690d8fd" />

<img width="1882" height="882" alt="delete" src="https://github.com/user-attachments/assets/c8905df4-e366-41be-bab0-e6822fa11017" />

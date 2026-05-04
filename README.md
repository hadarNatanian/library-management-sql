📚 Library Management System – SQL Project
📌 Overview

This project is a relational database system for managing a library.
It was developed using SQL Server and includes full support for managing customers, books, borrowing processes, and reviews.

🧱 Database Structure

The system is built with the following main entities:

Customers – library users
Books – book details and inventory
Categories – classification of books
Librarians – staff managing the system
Borrowing – tracking book loans and returns
Reviews – customer ratings and comments

Includes full use of:

Primary Keys
Foreign Keys
Constraints (CHECK, UNIQUE, NOT NULL)
⚙️ Features & Functionality
🔹 Stored Procedures
Insert new customer with validation
Retrieve borrowing details per customer
Calculate average rating for books
🔹 Functions
Validate ID (TZ check)
Calculate average book ratings
🔹 Triggers
Automatic cleanup of related data on customer deletion
Logging system to track critical operations
🔹 Views
Display customers who did not return books
🔹 Advanced SQL Usage
JOINs (INNER, LEFT)
Subqueries
GROUP BY & Aggregations
CROSS APPLY
UNION / EXCEPT
🔄 Transactions & Error Handling
שימוש ב-Transactions לניהול השאלת ספרים
שימוש ב-TRY/CATCH לטיפול בשגיאות
📊 Additional Capabilities
Dynamic SQL queries
Data aggregation (STRING_AGG)
Business logic implementation inside the database
🧠 Skills Demonstrated
Database design (Relational Modeling)
Writing complex SQL queries
Backend logic using SQL Server
Data integrity and constraints
Problem solving and system thinking
🚀 Technologies Used
SQL Server
T-SQL
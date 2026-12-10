# 📚 Library Management System – SQL Project

## 📌 Project Overview

The **Library Management System** is an SQL-based data analysis project designed to manage and analyze library database information.

The main objective of this project is to retrieve meaningful insights from a library database using SQL queries. It focuses on analyzing books, authors, publishers, library branches, borrowers, book copies, and book loan records.

This project demonstrates practical SQL skills through multiple table joins, aggregate functions, filtering, grouping, and subquery-related concepts.

## 🎯 Project Objective

To analyze a Library Management Database and retrieve the required information by writing SQL queries to solve real-world library management questions.

## 🛠️ Technologies Used

- **SQL**
- MySQL
- Relational Database Management System (RDBMS)

## 🗂️ Database Schema

The project uses the following seven tables:

| Table Name | Description |
|---|---|
| `tbl_publisher` | Stores publisher details |
| `tbl_book` | Stores book information |
| `tbl_book_authors` | Stores book author details |
| `tbl_library_branch` | Stores library branch information |
| `tbl_book_copies` | Stores the number of book copies available at each branch |
| `tbl_borrower` | Stores borrower information |
| `tbl_book_loans` | Stores book borrowing and due-date details |

## 🔍 Key SQL Concepts Implemented

- CREATE DATABASE and CREATE TABLE
- Primary Keys and Foreign Keys
- INNER JOIN
- LEFT JOIN
- WHERE clause
- GROUP BY
- HAVING clause
- COUNT() aggregate function
- IS NULL condition
- Multiple-table joins
- Data retrieval and analysis

## 📊 Project Use Cases / SQL Queries

The project answers seven important library management questions:

**1. Book Availability at Sharpstown**

Find the number of copies of *The Lost Tribe* available at the Sharpstown library branch.

**2. Book Availability Across Branches**

Retrieve the number of copies of *The Lost Tribe* available at each library branch.

**3. Borrowers Without Checked-Out Books**

Identify borrowers who have not checked out any books using LEFT JOIN and IS NULL.

**4. Books Due on a Specific Date**

Retrieve book titles, borrower names, and borrower addresses for books loaned from the Sharpstown branch with a specified due date.

**5. Total Books Loaned by Each Branch**

Calculate the total number of books loaned out from every library branch using JOIN and GROUP BY.

**6. Borrowers with More Than Five Books**

Identify borrowers who have checked out more than five books, including their names, addresses, and number of books.

**7. Stephen King Books at Central Branch**

Retrieve Stephen King book titles and the number of copies available at the Central library branch.

## 📈 Key Findings

Based on the sample database analysis:

| Analysis | Result |
|---|---|
| The Lost Tribe copies at Sharpstown | 5 |
| Borrowers without checked-out books | Jane Smith |
| Highest books loaned branch | Central – 11 |
| Sharpstown books loaned | 10 |
| Saline books loaned | 10 |
| Ann Arbor books loaned | 10 |
| Borrowers with more than 5 books | 3 |

### Additional Findings

- Three borrowers have checked out more than five books:
  - Tom Li – 13 books
  - Joe Smith – 7 books
  - Tom Haverford – 6 books
- The Central branch has two books authored by Stephen King:
  - It – 5 copies
  - The Green Mile – 5 copies

## 📁 Project Structure

```text
SQL-Project-Library-Management/
│
├── SQL Project Library Management.sql
└── README.md
```

## ⚙️ How to Run the Project

**Step 1:** Install MySQL Workbench or another MySQL-compatible SQL environment.

**Step 2:** Download or clone this repository.

```bash
git clone https://github.com/your-username/SQL-Project-Library-Management.git
```

**Step 3:** Open the SQL script in MySQL Workbench.

**Step 4:** Execute the SQL script to create the database and tables and run the analysis queries.

## 🎓 Learning Outcomes

Through this project, I gained practical experience in:

- Understanding relational database design.
- Creating tables with primary and foreign key relationships.
- Retrieving data from multiple related tables.
- Writing SQL queries to solve real-world problems.
- Applying JOIN operations and aggregate functions.
- Analyzing library operations using SQL.

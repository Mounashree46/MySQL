
# Introduction to SQL

## 1. What is SQL?

**SQL (Structured Query Language)** is a language used to create, retrieve, manage, and modify data in relational databases.

SQL is commonly used with Database Management Systems (DBMS) such as MySQL and Microsoft SQL Server.

## 2. Basic SQL Example

The following example creates a database and table, inserts a record, and retrieves it.

### Create a Database

```sql
CREATE DATABASE test_db;
```

### Select the Database

```sql
USE test_db;
```

### Create a Table

```sql
CREATE TABLE greetings (
    id INT PRIMARY KEY,
    message VARCHAR(255)
);
```

### Insert a Record

```sql
INSERT INTO greetings (id, message)
VALUES (1, 'Hello, World!');
```

### Retrieve the Record

```sql
SELECT message
FROM greetings;
```

**Expected Output:**

| message |
|---|
| Hello, World! |

## 3. How SQL Query Execution Works

A database generally processes a SQL query through the following stages:

1. **Input:** The user submits a SQL query.
2. **Parsing:** The database checks the query's syntax and structure.
3. **Optimization:** The query optimizer chooses an execution plan.
4. **Execution:** The database executes the query.
5. **Output:** The database returns the result or a status message.

**Interview Point:** The query optimizer selects an execution plan to execute a query efficiently.

## 4. Components of a Database System

- **Database:** An organized collection of data.
- **Tables:** Store data in rows and columns.
- **Indexes:** Help speed up data retrieval.
- **Views:** Virtual tables based on SELECT queries.
- **Stored Procedures:** Stored SQL routines that can be executed when needed.
- **Transactions:** A group of database operations treated as one unit of work.
- **Security and Permissions:** Control who can access or modify database objects and data.

## 5. Essential SQL Writing Rules

- **Semicolon (;):** Commonly used to mark the end of an SQL statement.
- **Case Insensitivity:** SQL keywords are generally case-insensitive. Uppercase keywords are commonly used for readability.
- **Whitespace:** Spaces and line breaks can be used to make queries easier to read.
- **String Values:** Enclose string values in single quotes ('text').
- **Reserved Words:** Avoid using SQL reserved keywords as table or column names.

### Comments in SQL

Single-line comment:

```sql
-- This is a single-line comment
```

Multi-line comment:

```sql
/*
This is a
multi-line comment
*/
```

## 6. SQL Constraints

Constraints are rules applied to table columns to maintain data accuracy and integrity.

Important SQL constraints:

- **NOT NULL:** Prevents a column from storing NULL values.
- **UNIQUE:** Ensures that values in a column or column combination are unique.
- **PRIMARY KEY:** Uniquely identifies each row in a table and cannot contain NULL values.
- **FOREIGN KEY:** Establishes a relationship between tables.
- **CHECK:** Ensures that values satisfy a specified condition.

Example:

```sql
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    email VARCHAR(100) UNIQUE,
    student_name VARCHAR(50) NOT NULL
);
```

## 7. Benefits of SQL

- **Widely Used:** Supported by many relational database systems.
- **Efficient:** Supports filtering, sorting, grouping, and joining data.
- **Data Management:** Allows users to insert, update, retrieve, and delete records.
- **Data Integrity:** Constraints and transactions help maintain reliable data.

## 8. Limitations of SQL

- **Complexity:** Large queries and query optimization can be difficult to understand and maintain.
- **Dialect Differences:** Syntax and features may vary between database systems.
- **Data Model Limitations:** SQL is primarily designed for relational data and may not suit every type of data-storage requirement.

## 9. Interview Quick Revision

**1. What does SQL stand for?**

Structured Query Language.

**2. What is SQL used for?**

SQL is used to define, retrieve, and manipulate data in relational databases.

**3. What is a DBMS?**

A Database Management System is software used to create, store, manage, and access databases.

**4. What is an Index?**

An index is a database structure that helps improve the speed of data retrieval.

**5. What is a View?**

A view is a virtual table based on a SELECT query.

**6. What is a Transaction?**

A transaction is a group of database operations treated as one unit of work.

**7. What is the purpose of Constraints?**

Constraints enforce rules on table data and help maintain data integrity.

---

**Note:** SQL is standardized, but some syntax and features differ between database systems. The examples in this file use MySQL syntax.

# 📚 Library Management System – SQL Developer Internship Task 1

## 📌 Objective
Design and implement a library management database schema using MySQL.

## 📂 Project Files
- `LibraryManagement.sql` – Contains SQL `CREATE TABLE` statements for:
  - Authors
  - Books
  - Members
  - Issues
  - Returns
- `LibraryManagementER.PNG` – Visual ER Diagram showing relationships between tables

## 🧱 Tables and Relationships

### 👨‍💼 Author
- Stores personal and bibliographic details of book authors
- Each **book** is associated with one **author**

### 📘 Book
- Stores detailed information about library books
- Linked to the `Author` table via `AuthorID`
- Includes fields such as `ISBN`, `Genre`, `Publisher`, `Edition`, etc.

### 👤 Member
- Represents library users who can borrow books
- Includes contact and membership details
- One **member** can have multiple **book issues**

### 📅 Issue
- Captures information about which member borrowed which book and when
- Linked to both `Book` and `Member` tables
- Includes fields like `IssueDate`, `DueDate`, and `IssuedBy`

### 🔁 Return
- Records the return of books issued
- Linked to the `Issue` table via `IssueID`
- Tracks `ReturnDate`, `FineAmount`, and `Remarks`

### 🔗 Relationships Summary
- One **author** ➝ Many **books**
- One **book** ➝ Many **issues**
- One **member** ➝ Many **issues**
- One **issue** ➝ One **return**

## 🛠 Tools Used
- MySQL 
- dbdiagram.io (for ER diagram)
- GitHub (for version control)

## 👤 Developed by
SURVI NANDINI  
SQL Developer Intern  



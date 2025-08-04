
-- Author Table
CREATE TABLE Author (
    AuthorID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Nationality VARCHAR(50),
    BirthYear YEAR,
    DeathYear YEAR,
    Bio TEXT
);

-- Book Table
CREATE TABLE Book (
    BookID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(200) NOT NULL,
    AuthorID INT,
    ISBN VARCHAR(20) UNIQUE,
    Genre VARCHAR(50),
    Language VARCHAR(30),
    PublishedYear YEAR,
    Publisher VARCHAR(100),
    Pages INT,
    Edition VARCHAR(20),
    Quantity INT,
    ShelfLocation VARCHAR(20),
    FOREIGN KEY (AuthorID) REFERENCES Author(AuthorID)
);

-- Member Table
CREATE TABLE Member (
    MemberID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15),
    Address TEXT,
    MembershipType VARCHAR(50), -- e.g., Student, Staff, Guest
    JoinDate DATE,
    ExpiryDate DATE,
    IsActive BOOLEAN DEFAULT TRUE
);

-- Issue Table
CREATE TABLE Issue (
    IssueID INT AUTO_INCREMENT PRIMARY KEY,
    BookID INT,
    MemberID INT,
    IssueDate DATE,
    DueDate DATE,
    IssuedBy VARCHAR(100),
    FOREIGN KEY (BookID) REFERENCES Book(BookID),
    FOREIGN KEY (MemberID) REFERENCES Member(MemberID)
);

-- Return Table
CREATE TABLE Return (
    ReturnID INT AUTO_INCREMENT PRIMARY KEY,
    IssueID INT,
    ReturnDate DATE,
    FineAmount DECIMAL(6,2),
    Remarks TEXT,
    FOREIGN KEY (IssueID) REFERENCES Issue(IssueID)
);

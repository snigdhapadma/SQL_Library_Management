CREATE DATABASE IF NOT EXISTS library; 
USE library;
-- Table: tbl_publisher
CREATE TABLE tbl_publisher (
    publisher_PublisherName VARCHAR(255) PRIMARY KEY,
    publisher_PublisherAddress TEXT,
    publisher_PublisherPhone VARCHAR(15)
);
select * from tbl_publisher;
-- Table: tbl_book
CREATE TABLE tbl_book (
    book_BookID INT PRIMARY KEY,
    book_Title VARCHAR(255),
    book_PublisherName VARCHAR(255),
    FOREIGN KEY (book_PublisherName) REFERENCES tbl_publisher(publisher_PublisherName)
);
select * from tbl_book;
-- Table: tbl_book_authors
CREATE TABLE tbl_book_authors (
    book_authors_AuthorID INT PRIMARY KEY AUTO_INCREMENT,
    book_authors_BookID INT,
    book_authors_AuthorName VARCHAR(255),
    FOREIGN KEY (book_authors_BookID) REFERENCES tbl_book(book_BookID)
);
select * from tbl_book_authors;
-- Table: tbl_library_branch
CREATE TABLE tbl_library_branch (
    library_branch_BranchID INT PRIMARY KEY AUTO_INCREMENT,
    library_branch_BranchName VARCHAR(255),
    library_branch_BranchAddress TEXT
);
select * from tbl_library_branch;
-- Table: tbl_book_copies
CREATE TABLE tbl_book_copies (
    book_copies_CopiesID INT PRIMARY KEY AUTO_INCREMENT,
    book_copies_BookID INT,
    book_copies_BranchID INT,
    book_copies_No_Of_Copies INT,
    FOREIGN KEY (book_copies_BookID) REFERENCES tbl_book(book_BookID),
    FOREIGN KEY (book_copies_BranchID) REFERENCES tbl_library_branch(library_branch_BranchID)
);
select * from tbl_book_copies;
-- Table: tbl_borrower
CREATE TABLE tbl_borrower (
    borrower_CardNo INT PRIMARY KEY,
    borrower_BorrowerName VARCHAR(255),
    borrower_BorrowerAddress TEXT,
    borrower_BorrowerPhone VARCHAR(15)
);
select * from tbl_borrower;
-- Table: tbl_book_loans
CREATE TABLE tbl_book_loans (
    book_loans_LoansID INT PRIMARY KEY AUTO_INCREMENT,
    book_loans_BookID INT,
    book_loans_BranchID INT,
    book_loans_CardNo INT,
    book_loans_DateOut DATE,
    book_loans_DueDate DATE,
    FOREIGN KEY (book_loans_BookID) REFERENCES tbl_book(book_BookID),
    FOREIGN KEY (book_loans_BranchID) REFERENCES tbl_library_branch(library_branch_BranchID),
    FOREIGN KEY (book_loans_CardNo) REFERENCES tbl_borrower(borrower_CardNo)
);
select * from tbl_book_loans;

/* 1. How many copies of the book titled "The Lost Tribe" are owned by the library branch
 whose name is "Sharpstown"? */
 
 select book_Title,book_copies_BranchID,library_branch_BranchName,book_copies_No_Of_Copies 
 from tbl_book tb join tbl_book_copies tbc on tbc.book_copies_BookID=tb.book_BookID 
 join tbl_library_branch tlb on tlb.library_branch_BranchID=tbc.book_copies_BranchID
 where tb.book_Title='The Lost Tribe' AND tlb.library_branch_BranchName='Sharpstown' ;
 
 /* 2. How many copies of the book titled "The Lost Tribe" are owned by each library branch?*/
 
  select book_Title,book_copies_BranchID,library_branch_BranchName,book_copies_No_Of_Copies 
 from tbl_book tb join tbl_book_copies tbc on tbc.book_copies_BookID=tb.book_BookID 
 join tbl_library_branch tlb on tlb.library_branch_BranchID=tbc.book_copies_BranchID
 where tb.book_Title='The Lost Tribe';
 
 /* 3. Retrieve the names of all borrowers who do not have any books checked out.*/
 
 select borrower_BorrowerName from tbl_borrower tbr 
 left join tbl_book_loans tbl on tbr.borrower_CardNo=tbl.book_loans_CardNo 
 where book_loans_CardNo is  null;
 
 /* 4. For each book that is loaned out from the "Sharpstown" branch and whose DueDate is 2/3/18, 
 retrieve the book title, the borrower's name, and the borrower's address.*/
 
 select book_Title,borrower_BorrowerName,library_branch_BranchName,borrower_BorrowerAddress,book_loans_DueDate from tbl_book tb 
 join tbl_book_loans tbl on tb.book_BookID=tbl.book_loans_BookID
 join tbl_borrower tbr on tbl.book_loans_CardNo=tbr.borrower_CardNo 
 join tbl_library_branch tlb on tlb.library_branch_BranchID=tbl.book_loans_BranchID 
 where library_branch_BranchName='Sharpstown' and book_loans_DueDate='2/3/18';
 
 /* 5. For each library branch, retrieve the branch name and the total number of books loaned out from that branch.*/
    
    select library_branch_BranchName,count(*) as Total from  tbl_library_branch tlb
    join tbl_book_loans tbl on tbl.book_loans_BranchID=tlb.library_branch_BranchID group by(library_branch_BranchName);
   
   
   /* 6. Retrieve the names, addresses, and number of books checked out for 
   all borrowers who have more than five books checked out. */
   
   select borrower_BorrowerName,borrower_BorrowerAddress,count(*) as No_of_books_checked_out from tbl_borrower tbr 
 join tbl_book_loans tbl on tbr.borrower_CardNo=tbl.book_loans_CardNo group by(tbl.book_loans_CardNo) having No_of_books_checked_out>5;
 
/* 7. For each book authored by "Stephen King", 
    retrieve the title and the number of copies owned by the library branch whose name is "Central".*/
    
select book_Title,book_authors_AuthorName,library_branch_BranchName,book_copies_No_Of_Copies
 from tbl_book tb join tbl_book_copies tbc on tbc.book_copies_BookID=tb.book_BookID 
 join tbl_library_branch tlb  on tlb.library_branch_BranchID=tbc.book_copies_BranchID
 join  tbl_book_authors tba on tba.book_authors_BookID=tb.book_BookID 
 where book_authors_AuthorName='Stephen King' AND tlb.library_branch_BranchName='Central';
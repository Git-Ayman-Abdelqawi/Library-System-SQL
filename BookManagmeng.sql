
create table Books(
BookID int primary key,
Title nvarchar not null,
ISBN nvarchar(50) not null,
PublicationDate Date not null,
Gener nvarchar(50)not null,
AdditionalDetails nvarchar(50) not  null
); 

create table BookCopys(
CopyID int primary key ,
BooKID int not null,
AvailabilityStatus bit not null
constraint FK_BookCopys  foreign key (BooKID) references Books(BookID)
);



insert into Books(BookID, Title,ISBN,PublicationDate,Gener,AdditionalDetails)
values
(1,'OOP','978-76677899','2026-5-1','Education','Examples');

 insert into BookCopys(CopyID,BooKID,AvailabilityStatus)
 values
 (1,1,1),
 (2,1,1),
 (3,1,1);

 select BookCopys.CopyID,BookCopys.BooKID,
 BookCopys.AvailabilityStatus,Books.Gener,Books.Title
 from Books
 join BookCopys on
  Books.BookID =BookCopys.BooKID;

  create table users(
  UserID int primary key,
  FName nvarchar(50) not null ,
  Email nvarchar(50) not null,
  Phone nvarchar(5) not null,
  libraycardnumber nvarchar(100)  Unique
  );

  create table BorrwingRecords(
  BorrwingID int primary key,
  UserID int not null,
  CopyID int not null,
  BorrowDate Date not null,
  DueDate Date not null,
  ReturnDate Date null,

  constraint FR_Borrow_User foreign key (UserID) references users(UserID),
  constraint FK_Borrow_Copy foreign key (CopyID) references BookCopys(CopyID));

  INSERT INTO Users (UserID, FName, Email, Phone, libraycardnumber)
VALUES (4, 'Ail', 'Ail@example.com', '71376963','LIB-091');

 
INSERT INTO BorrwingRecords (BorrwingID, UserID, CopyID, BorrowDate, DueDate)
VALUES (2, 2, 2, '2026-05-24', '2026-05-21');


SELECT 
    U.UserID,
    U.FName,
    U.libraycardnumber,
    B.BookID,
    B.ISBN,
   
    B.Gener,
    BC.CopyID,
    BC.AvailabilityStatus,
    BR.BorrwingID,
    BR.BorrowDate,
    BR.DueDate,
    BR.ReturnDate
FROM Users U
JOIN BorrwingRecords BR ON U.UserID = BR.UserID
JOIN BookCopys BC ON BR.CopyID = BC.CopyID
JOIN Books B ON BC.BookID = B.BookID;



create table Fines(
FineID int primary key ,
UserID int not null,
BorrowID int unique,
NumberOfLateDays smallint not null,
FineAmount decimal(10,2) not null,
PaymentStatus bit not null,
constraint FK_Fine_User foreign key (UserID) references  users(UserID),
constraint FK_Fine_Borrow foreign key (BorrowID) references BorrwingRecords(BorrwingID));

INSERT INTO Fines (FineID, UserID, BorrowID, NumberOfLateDays, FineAmount, PaymentStatus)
VALUES (1, 1, 1, 3, 30.00, 0);


SELECT 
    U.UserID,
    U.FName,
    U.libraycardnumber,
    B.BookID,
    B.ISBN,
    B.Gener,
    BC.CopyID,
    BC.AvailabilityStatus,
    BR.BorrwingID,
    BR.BorrowDate,
    BR.DueDate,
    BR.ReturnDate,
    F.FineID,
    F.NumberOfLateDays,
    F.FineAmount,
    F.PaymentStatus
FROM Users U
JOIN BorrwingRecords BR ON U.UserID = BR.UserID
JOIN BookCopys BC ON BR.CopyID = BC.CopyID
JOIN Books B ON BC.BookID = B.BookID
LEFT JOIN Fines F ON BR.BorrwingID = F.BorrowID;


create table Settings(
    DefaultBorrowDays tinyint not null,    
    DefaultFinePerDay tinyint not null    
);

-- ≈œŒ«· «·ﬁÌ„ «·«› —«÷Ì…
INSERT INTO Settings (DefaultBorrowDays, DefaultFinePerDay)
VALUES (3, 2);

-- ≈÷«›… €—«„… ÃœÌœ… ·„” Œœ„ 1 ⁄·Ï «” ⁄«—… 1
INSERT INTO Fines (FineID, UserID, BorrowID, NumberOfLateDays, FineAmount, PaymentStatus)
SELECT 
    2, 
    2, 
    2, 
    3, 
    (3 * S.DefaultFinePerDay), 
    0
FROM Settings S;

UPDATE BorrwingRecords
SET ReturnDate = '2026-05-30'
WHERE BorrwingID = 2;


UPDATE Fines
SET NumberOfLateDays = DATEDIFF(day, BR.DueDate, BR.ReturnDate),
    FineAmount = DATEDIFF(day, BR.DueDate, BR.ReturnDate) * S.DefaultFinePerDay
FROM Fines F
JOIN BorrwingRecords BR ON F.BorrowID = BR.BorrwingID
CROSS JOIN Settings S
WHERE BR.ReturnDate IS NOT NULL AND BR.ReturnDate > BR.DueDate;


UPDATE BookCopys
SET AvailabilityStatus = 0   -- 1 „⁄‰«Â« „ «Õ…
WHERE CopyID = 1;

select * from BookCopys;

INSERT INTO BorrwingRecords (BorrwingID, UserID, CopyID, BorrowDate, DueDate)
SELECT 
    3, 
    4,                  -- „” Œœ„ ÃœÌœ (UserID = 3)
    1,                  -- ‰›” «·‰”Œ… CopyID = 1
    GETDATE(), 
    DATEADD(day, S.DefaultBorrowDays, GETDATE())
FROM Settings S;

CREATE TABLE Reservations (
    ReservationID INT PRIMARY KEY,        
    UserID INT NOT NULL,                   
    CopyID INT NOT NULL,                   
    ReservationDate DATE NOT NULL,        
    CONSTRAINT FK_Reservation_User FOREIGN KEY (UserID) REFERENCES Users(UserID),
    CONSTRAINT FK_Reservation_Copy FOREIGN KEY (CopyID) REFERENCES BookCopys(CopyID)
);

INSERT INTO Reservations (ReservationID, UserID, CopyID, ReservationDate)
VALUES (1, 1, 2, '2026-05-14');

select * from Reservations;

SELECT 
    U.UserID,
    U.FName,
    U.libraycardnumber,
    U.Email,
    U.Phone,

    B.BookID,
    B.Title,
    B.ISBN,
    B.PublicationDate,
    B.Gener,
    B.AdditionalDetails,

    BC.CopyID,
    BC.AvailabilityStatus,

    BR.BorrwingID,
    BR.BorrowDate,
    BR.DueDate,
    BR.ReturnDate,

    F.FineID,
    F.NumberOfLateDays,
    F.FineAmount,
    F.PaymentStatus,

    R.ReservationID,
    R.ReservationDate,

    S.DefaultBorrowDays,
    S.DefaultFinePerDay
FROM Users U
LEFT JOIN BorrwingRecords BR ON U.UserID = BR.UserID
LEFT JOIN BookCopys BC ON BR.CopyID = BC.CopyID
LEFT JOIN Books B ON BC.BookID = B.BookID
LEFT JOIN Fines F ON BR.BorrwingID = F.BorrowID
LEFT JOIN Reservations R ON U.UserID = R.UserID AND BC.CopyID = R.CopyID
CROSS JOIN Settings S;

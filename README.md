Create Relational Schema for the following project: 
Here are the database requirements for a simple Library: 
Book Management: 
 Store and manage information about books, including title, 
author(s), ISBN, publication date, genre, and additional 
details. 
 Track availability status of book copies, indicating 
whether they are available for borrowing or checked out by 
users. 
 Manage multiple copies of a book, each with a unique 
identifier (copy ID). 
User Management
 :
  Maintain records of library users, including their 
names, contact information, and library card numbers. 
Borrowing and Returns: 
 Enable users to borrow book copies from the library. 
 Track borrowing records, including the book copy 
borrowed, user information, borrowing date, and due 
date. 
 Handle the return process, updating the availability 
status of book copies. 
 Check for any fines or penalties associated with late 
returns or damaged book copies. 
Holds and Reservations: 
 Allow users to place holds or reservations on book 
copies that are currently checked out. 
 Manage the order of reservations to ensure fairness.
Create Relational Schema for the following project: 
Here are the database requirements for a simple Library: 
1. 
2. 
3. 
4. 
Book Management: 
 Store and manage information about books, including title, 
author(s), ISBN, publication date, genre, and additional 
details. 
 Track availability status of book copies, indicating 
whether they are available for borrowing or checked out by 
users. 
 Manage multiple copies of a book, each with a unique 
identifier (copy ID). 
User Management
 :
  Maintain records of library users, including their 
names, contact information, and library card numbers. 
Borrowing and Returns: 
 Enable users to borrow book copies from the library. 
 Track borrowing records, including the book copy 
borrowed, user information, borrowing date, and due 
date. 
 Handle the return process, updating the availability 
status of book copies. 
 Check for any fines or penalties associated with late 
returns or damaged book copies. 
Holds and Reservations: 
 Allow users to place holds or reservations on book 
copies that are currently checked out. 
 Manage the order of reservations to ensure fairness.

أول حاجه خلينا نحدد ال Entities وعشان نتذكر ال Entity هو كل شي يحتاج اني اخزنله بيانات عندي في ال database 

## تحديد الكيانات
🟢 الخطوة الأولى: قراءة المتطلبات
نبدأ بقراءة المتطلبات النصية للمشروع (مثلاً: إدارة الكتب، إدارة المستخدمين، الاستعارات، الغرامات، الحجوزات).

كل جزء من المتطلبات عادةً يتحول إلى كيان مستقل في قاعدة البيانات.

🟡 كيف حددنا الكيانات في مشروع المكتبة؟
Books

لأن النظام يحتاج يخزن معلومات عن الكتب (العنوان، ISBN، تاريخ النشر، النوع).

هذا كيان أساسي يمثل الكتاب نفسه.

BookCopies

لأن كل كتاب ممكن يكون له أكثر من نسخة.

لازم نعرف حالة كل نسخة (متاحة أو مستعارة).

هذا كيان فرعي مرتبط بالكتاب.

Users

لأن النظام يحتاج يخزن بيانات الأشخاص اللي يستخدموا المكتبة (اسم، بريد، هاتف، رقم بطاقة).

هذا كيان مستقل يمثل المستخدم.

BorrowingRecords

لأن النظام لازم يتابع عمليات الاستعارة والإرجاع.

يحتوي على: المستخدم، النسخة، تاريخ الاستعارة، تاريخ الاستحقاق، تاريخ الإرجاع.

هذا كيان يربط بين المستخدم والنسخة.

Fines

لأن النظام لازم يحسب الغرامات عند التأخير أو التلف.

يحتوي على عدد أيام التأخير، قيمة الغرامة، حالة الدفع.

مرتبط مباشرة بسجل الاستعارة.

Reservations

لأن النظام يسمح بالحجز على نسخة غير متاحة.

يحتوي على المستخدم، النسخة، وتاريخ الحجز.


🟡 العلاقات في مشروع المكتبة
Books ↔ BookCopies

الكتاب الواحد ممكن يكون له عدة نسخ.

العلاقة: واحد إلى متعدد (1:M).

المفتاح الأساسي BookID في Books يصبح مفتاح ثانوي في BookCopies.

Users ↔ BorrowingRecords

المستخدم ممكن يستعير عدة نسخ.

العلاقة: واحد إلى متعدد (1:M).

المفتاح الأساسي UserID في Users يصبح مفتاح ثانوي في BorrowingRecords.

BookCopies ↔ BorrowingRecords

النسخة الواحدة ممكن تُستعار عدة مرات (لكن في أوقات مختلفة).

العلاقة: واحد إلى متعدد (1:M).

المفتاح الأساسي CopyID في BookCopies يصبح مفتاح ثانوي في BorrowingRecords.

BorrowingRecords ↔ Fines

كل عملية استعارة ممكن ينتج عنها غرامة (إذا فيه تأخير أو تلف).

العلاقة: واحد إلى واحد (1:1) غالبًا، لأن كل استعارة لها غرامة واحدة مرتبطة بها.

المفتاح الأساسي BorrowingID في BorrowingRecords يصبح مفتاح ثانوي في Fines.

Users ↔ Reservations ↔ BookCopies

المستخدم ممكن يحجز أكثر من نسخة.

النسخة ممكن يحجزها أكثر من مستخدم (لكن بترتيب).

العلاقة: متعدد إلى متعدد (M:N).

لحلها أنشأنا جدول وسيط اسمه Reservations يحتوي على UserID و CopyID.


الجدول الأول: Books
الكود:
CREATE TABLE Books(
    BookID INT PRIMARY KEY,
    Title NVARCHAR(100) NOT NULL,
    ISBN NVARCHAR(50) NOT NULL,
    PublicationDate DATE NOT NULL,
    Genre NVARCHAR(50) NOT NULL,
    AdditionalDetails NVARCHAR(255) NOT NULL
);


الشرح:
هذا الجدول يخزن بيانات الكتاب نفسه (مرة واحدة فقط).

الأعمدة:

BookID = رقم فريد للكتاب.

Title = عنوان الكتاب.

ISBN = رقم ISBN.

PublicationDate = تاريخ النشر.

Genre = نوع الكتاب.

AdditionalDetails = تفاصيل إضافية.

عرض البيانات:

SELECT * FROM Books;

الجدول الثاني: BookCopies
الكود:

CREATE TABLE BookCopies(
    CopyID INT PRIMARY KEY,
    BookID INT NOT NULL,
    AvailabilityStatus BIT NOT NULL,
    CONSTRAINT FK_BookCopies FOREIGN KEY (BookID) REFERENCES Books(BookID)
);

الشرح:
هذا الجدول يخزن نسخ الكتاب.

كل نسخة لها رقم فريد (CopyID).

AvailabilityStatus يوضح هل النسخة متاحة (1) أو مستعارة (0).

العلاقة: كل نسخة مرتبطة بكتاب واحد عبر المفتاح الثانوي BookID.

عرض البيانات مع الكتاب: 

SELECT 
    BC.CopyID, 
    BC.BookID, 
    BC.AvailabilityStatus, 
    B.Title, 
    B.Genre
FROM BookCopies BC
JOIN Books B ON BC.BookID = B.BookID;
الجدول الثالث: Users
الكود:
CREATE TABLE Users(
    UserID INT PRIMARY KEY,
    FName NVARCHAR(50) NOT NULL,
    Email NVARCHAR(50) NOT NULL,
    Phone NVARCHAR(20) NOT NULL,
    LibraryCardNumber NVARCHAR(100) UNIQUE
);
الشرح:
هذا الجدول يخزن بيانات المستخدمين.

الأعمدة: رقم المستخدم، الاسم، البريد، الهاتف، رقم بطاقة المكتبة.

كل مستخدم له بطاقة فريدة.

عرض البيانات:SELECT * FROM Users;
الجدول الرابع: BorrowingRecords
الكود:CREATE TABLE BorrowingRecords(
    BorrowingID INT PRIMARY KEY,
    UserID INT NOT NULL,
    CopyID INT NOT NULL,
    BorrowDate DATE NOT NULL,
    DueDate DATE NOT NULL,
    ReturnDate DATE NULL,
    CONSTRAINT FK_Borrow_User FOREIGN KEY (UserID) REFERENCES Users(UserID),
    CONSTRAINT FK_Borrow_Copy FOREIGN KEY (CopyID) REFERENCES BookCopies(CopyID)
);
الشرح:
هذا الجدول يسجل عمليات الاستعارة والإرجاع.

عند الاستعارة: ينضاف سجل جديد مع ReturnDate = NULL.

عند الإرجاع: يتم تحديث نفس السجل وإضافة تاريخ الإرجاع.

العلاقة: يربط بين المستخدم والنسخة.

عرض البيانات مع المستخدم والكتاب:SELECT 
    U.FName, 
    B.Title, 
    BR.BorrowDate, 
    BR.DueDate, 
    BR.ReturnDate
FROM BorrowingRecords BR
JOIN Users U ON BR.UserID = U.UserID
JOIN BookCopies BC ON BR.CopyID = BC.CopyID
JOIN Books B ON BC.BookID = B.BookID;
الجدول الخامس: Fines
الكود (بعد التصحيح بدون UserID):CREATE TABLE Fines(
    FineID INT PRIMARY KEY,
    BorrowID INT UNIQUE,
    NumberOfLateDays SMALLINT NOT NULL,
    FineAmount DECIMAL(10,2) NOT NULL,
    PaymentStatus BIT NOT NULL,
    CONSTRAINT FK_Fine_Borrow FOREIGN KEY (BorrowID) REFERENCES BorrowingRecords(BorrowingID)
);
الشرح:
هذا الجدول يخزن الغرامات المرتبطة بالاستعارة.

يحتوي على عدد أيام التأخير، قيمة الغرامة، وحالة الدفع.

العلاقة: الغرامة مرتبطة مباشرة بسجل الاستعارة.

عرض البيانات مع المستخدم:SELECT 
    U.FName, 
    F.NumberOfLateDays, 
    F.FineAmount, 
    F.PaymentStatus
FROM Fines F
JOIN BorrowingRecords BR ON F.BorrowID = BR.BorrowingID
JOIN Users U ON BR.UserID = U.UserID;
الجدول السادس: Reservations
الكود:CREATE TABLE Reservations(
    ReservationID INT PRIMARY KEY,
    UserID INT NOT NULL,
    CopyID INT NOT NULL,
    ReservationDate DATE NOT NULL,
    CONSTRAINT FK_Reservation_User FOREIGN KEY (UserID) REFERENCES Users(UserID),
    CONSTRAINT FK_Reservation_Copy FOREIGN KEY (CopyID) REFERENCES BookCopies(CopyID)
);
الشرح:
هذا الجدول يخزن الحجوزات على النسخ غير المتاحة.

العلاقة: يربط بين المستخدم والنسخة المحجوزة.

عرض البيانات:SELECT 
    U.FName, 
    B.Title, 
    R.ReservationDate
FROM Reservations R
JOIN Users U ON R.UserID = U.UserID
JOIN BookCopies BC ON R.CopyID = BC.CopyID
JOIN Books B ON BC.BookID = B.BookID;
الفكرة الأساسية
الغرامة في المكتبة ما تطلع إلا بسبب عملية استعارة (BorrowingRecord).

يعني الغرامة مرتبطة بالكتاب المستعار وبتاريخ الاستحقاق والإرجاع.

لو ربطنا الغرامة مباشرة بالمستخدم، بيصير عندنا تكرار: كل مرة نحتاج نعرف أي استعارة تخص الغرامة، لازم نخزن بيانات إضافية.

🟡 السبب المنطقي
المستخدم ↔ الاستعارة ↔ الغرامة

المستخدم يستعير نسخة كتاب → يتولد سجل في جدول BorrowingRecords.

إذا تأخر أو أتلف النسخة → يتولد سجل غرامة مرتبط بنفس الاستعارة.

من خلال الاستعارة نقدر نعرف المستخدم، بدون ما نخزن UserID مرة ثانية في جدول Fines.

منع التكرار (Redundancy)

لو أضفنا UserID في جدول Fines، بيكون عندنا نفس المعلومة موجودة في جدول BorrowingRecords.

هذا يخالف قاعدة التطبيع (Normalization) ويزيد احتمال الأخطاء.

التكامل المرجعي (Referential Integrity)

ربط الغرامة بالاستعارة يضمن أن كل غرامة لها سبب واضح (استعارة محددة).

هذا يحافظ على العلاقة المنطقية بين الكيانات.

🔵 كيف نعرف المستخدم من جدول Fines؟
بكل بساطة عبر الربط (JOIN):

sql
SELECT 
    U.UserID,
    U.FName,
    BR.BorrowingID,
    F.FineID,
    F.NumberOfLateDays,
    F.FineAmount,
    F.PaymentStatus
FROM Fines F
JOIN BorrowingRecords BR ON F.BorrowID = BR.BorrowingID
JOIN Users U ON BR.UserID = U.UserID;
➡️ هنا:

الغرامة مرتبطة بالاستعارة (BorrowID).

الاستعارة مرتبطة بالمستخدم (UserID).

النتيجة: نعرف المستخدم اللي عليه الغرامة بدون ما نخزن UserID في جدول Fines.



هذا كيان يربط بين المستخدم والنسخة المحجوزة.:


CREATE DATABASE CNTT6_FINAL  ;
USE CNTT6_FINAL  ; 


-- BẢNG Customers
CREATE TABLE Customers (
     Customer_ID VARCHAR (5)  PRIMARY KEY NOT NULL ,
     Full_Name VARCHAR (50) NOT NULL  ,
     Phone_Number VARCHAR (20) UNIQUE  NOT NULL ,
     Email VARCHAR (50) NOT NULL  ,
     Join_Date DATE DEFAULT (CURDATE()) ,
     
     FOREIGN KEY (Customer_ID )
     REFERENCES Customers (Customer_ID) 

);
-- BẢNG Insurance_Packages 
CREATE TABLE Insurance_Packages (
     Package_ID VARCHAR (5)  PRIMARY KEY NOT NULL ,
     Package_Name VARCHAR (50) NOT NULL ,
     Max_Limit DECIMAL (10,2) CHECK (Max_Limit > 0 ) , 
     Base_Premium DECIMAL (10,2)NOT NULL  ,

     FOREIGN KEY (Package_ID )
     REFERENCES  Insurance_Packages (Package_ID) 
);


-- BẢNG Policies
CREATE TABLE Policies (
     Policy_ID VARCHAR (5)  PRIMARY KEY NOT NULL ,
     Customer_ID VARCHAR (5) NOT NULL ,
     Package_ID VARCHAR (5)  NOT NULL ,
     Start_Date DATE NOT NULL ,
     End_Date DATE NOT NULL ,
     Status ENUM ('Active', 'Expired', 'Cancelled') , 

     FOREIGN KEY (Policy_ID)
     REFERENCES  Policies (Policy_ID) 

);

-- BẢNG Claims
CREATE TABLE Claims (
     Claim_ID VARCHAR (20) PRIMARY KEY  NOT NULL ,
     Policy_ID VARCHAR (20) NOT NULL ,
     Claim_Date DATE NOT NULL ,
     Claim_Amount DECIMAL (10,2) CHECK (Claim_Amount > 0 ) ,
     Status ENUM ('Pending', 'Approved', 'Rejected') ,

     FOREIGN KEY (Claim_ID)
     REFERENCES  Claims (Claim_ID) 

);

-- BẢNG Claim_Processing_Log
CREATE TABLE Claim_Processing_Log (
     Log_ID VARCHAR (10) PRIMARY KEY NOT NULL , 
     Claim_ID VARCHAR (10) NOT NULL ,
     Action_Detail VARCHAR (255)  NOT NULL ,
     Recorded_At DATE  NOT NULL ,
     Processor VARCHAR (50) NOT NULL 
);


-- 1.2 Thao tác dữ liệu bằng DML 
INSERT INTO Customers (Customer_ID ,Full_Name , Phone_Number,Email , Join_Date )  VALUE 
('C001', 'Nguyen Hoang Long',' 0901112223 ','long.nh@gmail.com', '2024-01-15') ,
('C002', 'Tran Thi Kim Anh',' 0988877766','anh.tk@yahoo.com', '2024-03-10'),
('C003', 'Le Hoang Nam',' 0903334445 ','nam.lh@outlook.com', '2025-05-20'),
('C004', 'Pham Minh Duc',' 0355556667','duc.pm@gmail.com', '2025-08-12'),
('C005', 'Hoang Thu Thao',' 0779998881 ','thao.ht@gmail.com', '2026-05-01');


INSERT INTO Insurance_Packages (Package_ID , Package_Name, Max_Limit , Base_Premium )  VALUE 
('PKG01 ' ,  'Bảo hiểm Sức khỏe Gold ', '500,000,000',' 5,000,000') ,
('PKG02 ' ,  'Bảo hiểm Ô tô Liberty ', '1,000,000,000',' 15,000,000'),
('PKG03 ' ,  ' Bảo hiểm Nhân thọ An Bình', '2,000,000,000',' 25,000,000'),
('PKG04 ' ,  'Bảo hiểm Du lịch Quốc tế ', '100,000,000',' 1,000,000'),
('PKG05 ' ,  'Bảo hiểm Tai nạn 24/7 ', '200,000,000',' 2,500,000');


INSERT INTO  Policies (Policy_ID , Customer_ID, Package_ID , Start_Date ,  End_Date  , Status )  VALUE
('POL101 ','C001','PKG01','2024-01-15','2025-01-15','Expired' ),
('POL103 ','C002','PKG02','2024-03-10','2026-03-10','Active' ),
('POL103 ','C003','PKG03','2025-05-20','2035-05-20','Active' ),
('POL104 ','C004','PKG04','2025-08-12','2025-09-12','Expired' ),
('POL105 ','C005','PKG05','2026-01-01','2027-01-01','Active' );


INSERT INTO  Claims  (Claim_ID , Policy_ID, Claim_Date , Claim_Amount  , Status )  VALUE

('CLM901 ', 'POL102',' 2024-06-15' ,'12,000,000',' Approved ') ,
('CLM902 ', 'POL103',' 2025-10-20' ,'50,000,000',' Pending ') ,
('CLM903 ', 'POL101',' 2024-11-05' ,'5,500,000',' Approved ') ,
('CLM904 ', 'POL105',' 2026-01-15' ,'2,000,000',' Rejected ') ,
('CLM905 ', 'POL102',' 2025-02-10' ,'120,000,000',' Approved ') ; 


INSERT INTO  Claim_Processing_Log  (Log_ID , Claim_ID, Action_Detail , Recorded_At)  VALUE

('L001, CLM901',' Đã nhận hồ sơ hiện trường',' 2024-06-15 09:00',' Admin_01 ') , 
('L002, CLM902',' Chấp nhận bồi thường xe tai nạn',' 2024-06-20 14:30',' Admin_01 '),
('L003, CLM903',' Đang thẩm định hồ sơ bệnh án',' 2025-10-21 10:00',' Admin_02 '),
('L004, CLM904',' Từ chối do lỗi cố ý của khách hàng',' 2026-01-16 16:00',' Admin_03 '),
('L005, CLM905','Đã thanh toán qua chuyển khoản',' 2025-02-15 08:30',' Accountant_01 ') ; 


-- CÂU 1 
UPDATE Insurance_Packages 
SET Base_Premium = Base_Premium * 1.5
WHERE Max_Limit > ' 500.000.000 ' ; 

-- CÂU 2 
DELETE FROM Claim_Processing_Log 
WHERE  Recorded_At < 2025-17-6 ;


-- PHẦN 2: TRUY VẤN DỮ LIỆU CƠ BẢN 
-- BÀI 1 
SELECT Status
FROM Policies
WHERE Status = 'Active' ;

-- BÀI 2
SELECT Full_Name , Phone_Number
FROM Customers 
WHERE Full_Name LIKE '%Hoang%' AND Join_Date >= '2025-1-1' ;

-- BÀI 3 
SELECT Claim_Amount , Claim_ID , Policy_ID , Claim_Date ,  Claim_Date
FROM Claims
ORDER BY Claim_Amount DESC 
LIMIT 3 OFFSET 1 ; 






  




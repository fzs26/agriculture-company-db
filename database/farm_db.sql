CREATE DATABASE IF NOT EXISTS agriculture_company_db;
USE agriculture_company_db;

CREATE TABLE Farmers (
    Farmer_ID INT PRIMARY KEY,
    Farmer_Name VARCHAR(100) NOT NULL,
    Phone VARCHAR(20) NOT NULL
);

CREATE TABLE Farms (
    Farm_ID INT PRIMARY KEY,
    Farm_Name VARCHAR(100) NOT NULL,
    Location VARCHAR(100) NOT NULL,
    Area DECIMAL(10, 2) NOT NULL,
    Farmer_ID INT NOT NULL,
    FOREIGN KEY (Farmer_ID) REFERENCES Farmers(Farmer_ID)
);

CREATE TABLE Crops (
    Crop_ID INT PRIMARY KEY,
    Crop_Name VARCHAR(100) NOT NULL,
    Crop_Type VARCHAR(50) NOT NULL,
    Planting_Date DATE,
    Harvest_Date DATE,
    Farm_ID INT NOT NULL,
    FOREIGN KEY (Farm_ID) REFERENCES Farms(Farm_ID)
);

CREATE TABLE Sales (
    Sale_ID INT PRIMARY KEY,
    Sale_Date DATE,
    Quantity_Sold DECIMAL(10, 2) NOT NULL,
    Total_Amount DECIMAL(10, 2) NOT NULL,
    Crop_ID INT NOT NULL,
    FOREIGN KEY (Crop_ID) REFERENCES Crops(Crop_ID)
);

INSERT INTO Farmers (Farmer_ID, Farmer_Name, Phone) VALUES
(1, 'SAAD', '0558795474'),
(2, 'AHMED', '0554698525'),
(3, 'SAUDE', '0554897168');

INSERT INTO Farms (Farm_ID, Farm_Name, Location, Area, Farmer_ID) VALUES
(101, 'AL-WAHA FARM', 'JAZAN', 25.00, 1),
(102, 'GREEN FARM', 'ABU ARISH', 18.00, 2),
(103, 'AL-NAKHEEL FARM', 'JAZAN', 30.00, 3);

INSERT INTO Crops (Crop_ID, Crop_Name, Crop_Type, Planting_Date, Harvest_Date, Farm_ID) VALUES
(201, 'Tomato', 'Vegetable', '2026-09-01', '2026-11-15', 101),
(202, 'Mango', 'Fruit', '2026-08-10', '2026-12-01', 102),
(203, 'Cucumber', 'Vegetable', '2026-09-05', '2026-11-10', 103);

INSERT INTO Sales (Sale_ID, Sale_Date, Quantity_Sold, Total_Amount, Crop_ID) VALUES
(401, '2026-11-18', 50.00, 225.00, 201),
(402, '2026-12-03', 20.00, 160.00, 202),
(403, '2026-11-14', 40.00, 140.00, 203);

-- 1. عرض كل الجداول (مطلوب في قائمة الاختبار)
SELECT * FROM Farmers;
SELECT * FROM Farms;
SELECT * FROM Crops;
SELECT * FROM Sales;

-- 2. استعلام JOIN الأساسي في الملف (عرض المبيعات مع اسم المحصول)
SELECT s.Sale_ID, s.Sale_Date, c.Crop_Name,
       s.Quantity_Sold, s.Total_Amount
FROM Sales AS s
JOIN Crops AS c
  ON s.Crop_ID = c.Crop_ID;

-- 3. استعلام ربط كامل من المزارع حتى المبيعات
SELECT f.Farmer_Name, fm.Farm_Name, fm.Location,
       c.Crop_Name, s.Quantity_Sold, s.Total_Amount
FROM Farmers AS f
JOIN Farms AS fm ON f.Farmer_ID = fm.Farmer_ID
JOIN Crops AS c ON fm.Farm_ID = c.Farm_ID
JOIN Sales AS s ON c.Crop_ID = s.Crop_ID;

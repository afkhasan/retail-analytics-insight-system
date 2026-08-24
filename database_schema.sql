-- =====================================================
-- Retail Analytics Insight System  
-- Database Schema
-- Mohammed Hasan
-- =====================================================

CREATE TABLE `suppliers` (
  `Supplier_ID` int NOT NULL AUTO_INCREMENT,
  `Supplier_Name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`Supplier_ID`),
  UNIQUE KEY `Supplier_Name` (`Supplier_Name`)
);

CREATE TABLE `items` (
  `Item_Code` int NOT NULL,
  `Item_Description` varchar(255) DEFAULT NULL,
  `Item_Type` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`Item_Code`)
);

CREATE TABLE `date_dim` (
  `Date_ID` int NOT NULL AUTO_INCREMENT,
  `Year` int DEFAULT NULL,
  `Month` int DEFAULT NULL,
  PRIMARY KEY (`Date_ID`),
  UNIQUE KEY `Year` (`Year`,`Month`)
);

CREATE TABLE `sales_info` (
  `Sales_ID` int NOT NULL AUTO_INCREMENT,
  `Date_ID` int DEFAULT NULL,
  `Supplier_ID` int DEFAULT NULL,
  `Item_Code` int DEFAULT NULL,
  `Retail_Sales` decimal(12,2) DEFAULT NULL,
  `Retail_Transfers` decimal(12,2) DEFAULT NULL,
  `Warehouse_Sales` decimal(12,2) DEFAULT NULL,
  PRIMARY KEY (`Sales_ID`),
  KEY `Date_ID` (`Date_ID`),
  KEY `Supplier_ID` (`Supplier_ID`),
  KEY `Item_Code` (`Item_Code`),
  CONSTRAINT `sales_info_ibfk_1` FOREIGN KEY (`Date_ID`) REFERENCES `date_dim` (`Date_ID`),
  CONSTRAINT `sales_info_ibfk_2` FOREIGN KEY (`Supplier_ID`) REFERENCES `suppliers` (`Supplier_ID`),
  CONSTRAINT `sales_info_ibfk_3` FOREIGN KEY (`Item_Code`) REFERENCES `items` (`Item_Code`)
);



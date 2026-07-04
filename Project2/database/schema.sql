CREATE DATABASE IF NOT EXISTS Automobile_Company;
USE Automobile_Company;

CREATE TABLE Brands (
    ID INT,
    Name VARCHAR(50) NOT NULL,
    PRIMARY KEY (ID)
);

CREATE TABLE Customers (
    Customer_ID INT,
    Name VARCHAR(50) NOT NULL,
    Phone_Number VARCHAR(20) UNIQUE,
    Gender VARCHAR(10),
    Anuual_Income INT,
    PRIMARY KEY (Customer_ID),
    CONSTRAINT Check_Customer_Income CHECK (Anuual_Income >= 0),
    CONSTRAINT Check_Customer_Gender CHECK (Gender IN ('Male', 'Female', 'Others'))
);

CREATE TABLE Dealers (
    Dealer_ID INT,
    Name VARCHAR(100) NOT NULL,
    Address VARCHAR(255),
    PRIMARY KEY (Dealer_ID)
);

CREATE TABLE Vehicle_Option (
    ID INT,
    Option_Type VARCHAR(50) NOT NULL,
    Option_Name VARCHAR(100) NOT NULL,
    Price INT NOT NULL,
    PRIMARY KEY (ID),
    CONSTRAINT Check_Option_Price CHECK (Price >= 0)
);

CREATE TABLE Parts_Catalog (
    Catalog INT,
    PRIMARY KEY (Catalog)
);

CREATE TABLE Suppliers (
    ID INT,
    Name VARCHAR(100) NOT NULL,
    Contact_Information VARCHAR(255),
    PRIMARY KEY (ID)
);

CREATE TABLE Manufacture_Location (
    Name VARCHAR(100),
    Location VARCHAR(255) NOT NULL,
    PRIMARY KEY (Name)
);

CREATE TABLE Model (
    ID INT,
    Name VARCHAR(50) NOT NULL,
    Year INT NOT NULL,
    Body_Style VARCHAR(50) NOT NULL,
    Base_Price INT NOT NULL,
    Brand_ID INT,
    PRIMARY KEY (ID),
    FOREIGN KEY (Brand_ID) REFERENCES Brands(ID) ON DELETE SET NULL,
    CONSTRAINT Check_Model_Price CHECK (Base_Price > 0)
);

CREATE TABLE Manufacture_Plant (
    ID INT,
    Name VARCHAR(100) NOT NULL,
    PRIMARY KEY (ID),
    FOREIGN KEY (Name) REFERENCES Manufacture_Location(Name) ON DELETE CASCADE
);

CREATE TABLE Supplier_Plant (
    ID INT,
    Name VARCHAR(100) NOT NULL,
    PRIMARY KEY (ID),
    FOREIGN KEY (Name) REFERENCES Manufacture_Location(Name) ON DELETE CASCADE
);

CREATE TABLE Available (
    Option_ID INT,
    Model_ID INT,
    PRIMARY KEY (Option_ID, Model_ID),
    FOREIGN KEY (Option_ID) REFERENCES Vehicle_Option(ID) ON DELETE CASCADE,
    FOREIGN KEY (Model_ID) REFERENCES Model(ID) ON DELETE CASCADE
);

CREATE TABLE Required (
    ID INT,
    Catalog INT,
    PRIMARY KEY (ID, Catalog),
    FOREIGN KEY (ID) REFERENCES Model(ID) ON DELETE CASCADE,
    FOREIGN KEY (Catalog) REFERENCES Parts_Catalog(Catalog) ON DELETE CASCADE
);

CREATE TABLE Composed (
    ID INT,
    Catalog INT,
    PRIMARY KEY (ID, Catalog),
    FOREIGN KEY (ID) REFERENCES Vehicle_Option(ID) ON DELETE CASCADE,
    FOREIGN KEY (Catalog) REFERENCES Parts_Catalog(Catalog) ON DELETE CASCADE
);

CREATE TABLE Supply_Catalog (
    ID INT,
    Catalog INT,
    PRIMARY KEY (ID, Catalog),
    FOREIGN KEY (ID) REFERENCES Suppliers(ID) ON DELETE CASCADE,
    FOREIGN KEY (Catalog) REFERENCES Parts_Catalog(Catalog) ON DELETE CASCADE
);

CREATE TABLE Company_Catalog (
    ID INT,
    Catalog INT,
    PRIMARY KEY (ID, Catalog),
    FOREIGN KEY (ID) REFERENCES Manufacture_Plant(ID) ON DELETE CASCADE,
    FOREIGN KEY (Catalog) REFERENCES Parts_Catalog(Catalog) ON DELETE CASCADE
);

CREATE TABLE Vehicle (
    VIN CHAR(17),
    Manufacturing_Date DATE NOT NULL,
    Current_Status VARCHAR(30) NOT NULL,
    Model_ID INT,
    Manufacture_Plant_ID INT,
    PRIMARY KEY (VIN),
    FOREIGN KEY (Model_ID) REFERENCES Model(ID) ON DELETE SET NULL,
    FOREIGN KEY (Manufacture_Plant_ID) REFERENCES Manufacture_Plant(ID) ON DELETE SET NULL
);

CREATE TABLE Inventory (
    VIN CHAR(17),
    Dealer_ID INT,
    ADDED_DATE DATE NOT NULL,
    PRIMARY KEY (VIN),
    FOREIGN KEY (VIN) REFERENCES Vehicle(VIN) ON DELETE CASCADE,
    FOREIGN KEY (Dealer_ID) REFERENCES Dealers(Dealer_ID) ON DELETE SET NULL
);

CREATE TABLE Sale_Transactions (
    Transaction_ID INT,
    Dealer_ID INT,
    VIN CHAR(17),
    Payment_Method VARCHAR(30),
    Year INT,
    Month INT,
    Week INT,
    Customer_ID INT,
    PRIMARY KEY (Transaction_ID),
    FOREIGN KEY (Dealer_ID) REFERENCES Dealers(Dealer_ID) ON DELETE SET NULL,
    FOREIGN KEY (VIN) REFERENCES Vehicle(VIN) ON DELETE CASCADE,
    FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID) ON DELETE SET NULL
);

CREATE TABLE Sale_Price (
    Dealer_ID INT,
    VIN CHAR(17),
    Sale_Price INT NOT NULL,
    PRIMARY KEY (Dealer_ID, VIN),
    FOREIGN KEY (VIN) REFERENCES Vehicle(VIN) ON DELETE CASCADE,
    CONSTRAINT Check_Sale_Price CHECK (Sale_Price >= 0)
);

CREATE TABLE Equipped (
    VIN CHAR(17),
    ID INT,
    PRIMARY KEY (VIN, ID),
    FOREIGN KEY (VIN) REFERENCES Vehicle(VIN) ON DELETE CASCADE,
    FOREIGN KEY (ID) REFERENCES Vehicle_Option(ID) ON DELETE CASCADE
);

CREATE TABLE Physical_Manufacture (
    VIN CHAR(17),
    Manufacture_Plant_ID INT,
    PRIMARY KEY (VIN),
    FOREIGN KEY (VIN) REFERENCES Vehicle(VIN) ON DELETE CASCADE,
    FOREIGN KEY (Manufacture_Plant_ID) REFERENCES Manufacture_Plant(ID) ON DELETE SET NULL
);

CREATE TABLE Physical_Parts (
    Serial_Number VARCHAR(50),
    Manufacturing_Date DATE NOT NULL,
    Catalog INT,
    VIN CHAR(17),
    PRIMARY KEY (Serial_Number),
    FOREIGN KEY (Catalog) REFERENCES Parts_Catalog(Catalog) ON DELETE SET NULL,
    FOREIGN KEY (VIN) REFERENCES Vehicle(VIN) ON DELETE SET NULL
);

CREATE TABLE Plant_made (
    Serial_Number VARCHAR(50),
    ID INT,
    PRIMARY KEY (Serial_Number),
    FOREIGN KEY (Serial_Number) REFERENCES Physical_Parts(Serial_Number) ON DELETE CASCADE,
    FOREIGN KEY (ID) REFERENCES Manufacture_Plant(ID) ON DELETE SET NULL
);

CREATE TABLE Supplier_made (
    Serial_Number VARCHAR(50),
    ID INT,
    PRIMARY KEY (Serial_Number),
    FOREIGN KEY (Serial_Number) REFERENCES Physical_Parts(Serial_Number) ON DELETE CASCADE,
    FOREIGN KEY (ID) REFERENCES Supplier_Plant(ID) ON DELETE SET NULL
);

CREATE TABLE Supplier_Registry (
    Name VARCHAR(100),
    Location VARCHAR(255),
    Suppliers_ID INT,
    PRIMARY KEY (Name, Suppliers_ID),
    FOREIGN KEY (Name) REFERENCES Manufacture_Location(Name) ON DELETE CASCADE,
    FOREIGN KEY (Suppliers_ID) REFERENCES Suppliers(ID) ON DELETE CASCADE
);

CREATE INDEX IDX_Vehicle_Status ON Vehicle(Current_Status);
CREATE INDEX IDX_Sales_Date ON Sale_Transactions(Year, Month);
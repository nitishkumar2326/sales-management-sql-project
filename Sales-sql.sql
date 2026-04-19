create database sales_management;
use sales_management;

CREATE TABLE productline (
    productline VARCHAR(50) PRIMARY KEY,
    textdescription VARCHAR(50) DEFAULT NULL,
    htmldescription MEDIUMTEXT DEFAULT NULL,
    image BLOB DEFAULT NULL
);

CREATE TABLE product (
    productcode VARCHAR(15) PRIMARY KEY,
    productname VARCHAR(70) NOT NULL,
    productscale VARCHAR(50) NOT NULL,
    productvendor VARCHAR(50) NOT NULL,
    productdescription TEXT NOT NULL,
    quantityinstock SMALLINT NOT NULL,
    buyprice DECIMAL(10,2) NOT NULL,
    msrp DECIMAL(10,2) NOT NULL,
    productline VARCHAR(50),

    FOREIGN KEY (productline) REFERENCES productline(productline)
);

CREATE TABLE offices (
    officecode INT PRIMARY KEY,
    city VARCHAR(50) NOT NULL,
    phone VARCHAR(50) NOT NULL,
    addressline1 VARCHAR(50) NOT NULL,
    addressline2 VARCHAR(50) DEFAULT NULL,
    state VARCHAR(50) DEFAULT NULL,
    country VARCHAR(50) NOT NULL,
    postalcode VARCHAR(50) NOT NULL,
    territory VARCHAR(50) NOT NULL
);

CREATE TABLE employees (
    employeenumber INT PRIMARY KEY,
    lastname VARCHAR(50) NOT NULL,
    firstname VARCHAR(50) NOT NULL,
    extension VARCHAR(10) NOT NULL,
    email VARCHAR(100) NOT NULL,
    officecode INT NOT NULL,
    reportsto INT DEFAULT NULL,
    jobtitle VARCHAR(50) NOT NULL,

    FOREIGN KEY (officecode) REFERENCES offices(officecode),
    FOREIGN KEY (reportsto) REFERENCES employees(employeenumber)
);

CREATE TABLE customers (
    customernumber INT PRIMARY KEY,
    customername VARCHAR(50) NOT NULL,
    contactlastname VARCHAR(50) NOT NULL,
    contactfirstname VARCHAR(50) NOT NULL,
    phone VARCHAR(50) NOT NULL,
    addressline1 VARCHAR(50) NOT NULL,
    addressline2 VARCHAR(50) DEFAULT NULL,
    city VARCHAR(50) NOT NULL,
    state VARCHAR(50) DEFAULT NULL,
    postalcode VARCHAR(15) DEFAULT NULL,
    country VARCHAR(50) NOT NULL,
    salesrepemployeenumber INT DEFAULT NULL,
    creditlimit DECIMAL(10,2) DEFAULT NULL,

    FOREIGN KEY (salesrepemployeenumber) REFERENCES employees(employeenumber)
);

CREATE TABLE orders (
    ordernumber INT PRIMARY KEY,
    orderdate DATE NOT NULL,
    requireddate DATE NOT NULL,
    shippeddate DATE DEFAULT NULL,
    status VARCHAR(15) NOT NULL,
    comments TEXT DEFAULT NULL,
    customernumber INT NOT NULL,

    FOREIGN KEY (customernumber) REFERENCES customers(customernumber)
);

CREATE TABLE orderdetails (
    ordernumber INT NOT NULL,
    productcode VARCHAR(15) NOT NULL,
    quantityordered INT NOT NULL,
    priceeach DECIMAL(10,2) NOT NULL,
    orderlinenumber SMALLINT NOT NULL,

    PRIMARY KEY (ordernumber, productcode),

    FOREIGN KEY (ordernumber) REFERENCES orders(ordernumber),
    FOREIGN KEY (productcode) REFERENCES product(productcode)
);

create table payments(
customernumber int not null,
checknumber varchar(50) not null,
paymentdate date not null,
amount decimal(10, 2) not null,
primary key (customernumber, checknumber),
foreign key (customernumber) references customers(customernumber)
);

insert into productline (productline, textdescription, htmldescription, image) values
('classic cars' , 'classic automobiles' , '<p>classic automobiles<p>' , null),
('Motorcycles', 'Two wheeler models', '<p>Motorcycles collection</p>', NULL),
('Planes', 'Aircraft models', '<p>Planes collection</p>', NULL),
('Ships', 'Ship models', '<p>Ships collection</p>', NULL),
('Trains', 'Train models', '<p>Trains collection</p>', NULL),
('Vintage Cars', 'Old car models', '<p>Vintage cars</p>', NULL),
('Trucks', 'Truck models', '<p>Trucks collection</p>', NULL),
('Buses', 'Bus models', '<p>Buses collection</p>', NULL),
('Helicopters', 'Helicopter models', '<p>Helicopters collection</p>', NULL),
('Electric Cars', 'EV models', '<p>Electric cars</p>', NULL);

INSERT INTO product 
(productcode, productname, productscale, productvendor, productdescription, quantityinstock, buyprice, msrp, productline)
VALUES
('S10_1678', '1969 Harley Davidson Ultimate Chopper', '1:10', 'Min Lin Diecast', 'Replica with detailed engine and wheels', 7933, 48.81, 95.70, 'Motorcycles'),
('S10_1949', '1952 Alpine Renault 1300', '1:10', 'Classic Metal Creations', 'Turnable front wheels and detailed interior', 7305, 98.58, 214.30, 'Classic Cars'),
('S12_1099', '1968 Ford Mustang', '1:12', 'Autoart Studio Design', 'Highly detailed classic muscle car model', 6801, 68.99, 110.54, 'Classic Cars'),
('S12_3891', '1928 Ford Phaeton Deluxe', '1:12', 'Classic Metal Creations', 'Fully detailed interior and exterior', 136, 33.30, 50.00, 'Vintage Cars'),
('S18_2238', '1936 Mercedes Benz 500K', '1:18', 'Highway 66 Mini Classics', 'Luxury vintage car replica', 2189, 24.26, 53.91, 'Vintage Cars'),
('S18_2325', '1932 Model A Ford J-Coupe', '1:18', 'Red Start Diecast', 'Classic styling with realistic detailing', 9354, 58.48, 95.70, 'Classic Cars'),
('S18_2795', '1928 Mercedes-Benz SSK', '1:18', 'Autoart Studio Design', 'Detailed undercarriage and interior', 548, 72.56, 120.00, 'Vintage Cars'),
('S18_2870', '1999 Indy 500 Monte Carlo SS', '1:18', 'Red Start Diecast', 'Modern racing car model', 8164, 32.77, 56.76, 'Classic Cars'),
('S24_1937', '1939 Chevrolet Deluxe Coupe', '1:24', 'Highway 66 Mini Classics', 'Classic American coupe', 7332, 22.57, 45.00, 'Classic Cars'),
('S24_2022', '1962 Volkswagen Microbus', '1:24', 'Classic Metal Creations', 'Popular vintage van model', 2323, 35.29, 61.20, 'Classic Cars');

INSERT INTO offices 
(officecode, city, phone, addressline1, addressline2, state, country, postalcode, territory)
VALUES
(1, 'San Francisco', '+1 650 219 4782', '100 Market Street', 'Suite 300', 'CA', 'USA', '94080', 'NA'),
(2, 'Boston', '+1 617 555 4782', '1550 Parkway Street', NULL, 'MA', 'USA', '02116', 'NA'),
(3, 'Chicago', '+1 312 219 4782', '2233 N. Erie Street', NULL, 'IL', 'USA', '60610', 'NA'),
(4, 'New York', '+1 212 555 3000', '350 5th Avenue', NULL, 'NY', 'USA', '10118', 'NA'),
(5, 'Los Angeles', '+1 310 555 4000', '200 Sunset Blvd', NULL, 'CA', 'USA', '90001', 'NA'),
(6, 'Paris', '+33 14 723 4404', '43 Rue Jouffroy D Abbans', NULL, NULL, 'France', '75017', 'EMEA'),
(7, 'London', '+44 20 7946 0958', '221B Baker Street', NULL, NULL, 'UK', 'NW1 6XE', 'EMEA'),
(8, 'Berlin', '+49 30 123456', 'Unter den Linden 77', NULL, NULL, 'Germany', '10117', 'EMEA'),
(9, 'Tokyo', '+81 33 224 5000', '4-1 Kioicho', NULL, 'Chiyoda-Ku', 'Japan', '102-8578', 'APAC'),
(10, 'Sydney', '+61 2 9264 2451', '5-11 Wentworth Avenue', 'Floor 2', NULL, 'Australia', 'NSW 2010', 'APAC');

INSERT INTO employees
(employeenumber, lastname, firstname, extension, email, officecode, reportsto, jobtitle)
VALUES
(1001, 'Sharma', 'Raj', 'x101', 'raj.sharma@company.com', 1, NULL, 'Manager'),
(1002, 'Verma', 'Amit', 'x102', 'amit.verma@company.com', 2, 1001, 'Sales Rep'),
(1003, 'Reddy', 'Suresh', 'x103', 'suresh.reddy@company.com', 3, 1001, 'Sales Rep'),
(1004, 'Singh', 'Karan', 'x104', 'karan.singh@company.com', 4, 1001, 'Sales Rep'),
(1005, 'Patel', 'Ravi', 'x105', 'ravi.patel@company.com', 5, 1001, 'Sales Rep'),
(1006, 'Nair', 'Arun', 'x106', 'arun.nair@company.com', 6, 1001, 'Sales Rep'),
(1007, 'Das', 'Sanjay', 'x107', 'sanjay.das@company.com', 7, 1001, 'Sales Rep'),
(1008, 'Yadav', 'Vikas', 'x108', 'vikas.yadav@company.com', 8, 1002, 'Sales Rep'),
(1009, 'Joshi', 'Manoj', 'x109', 'manoj.joshi@company.com', 9, 1002, 'Sales Rep'),
(1010, 'Kumar', 'Anil', 'x110', 'anil.kumar@company.com', 10, 1003, 'Sales Rep');

INSERT INTO customers
(customernumber, customername, contactlastname, contactfirstname, phone, addressline1, addressline2, city, state, postalcode, country, salesrepemployeenumber, creditlimit)
VALUES
(101, 'Alpha Corp', 'Sharma', 'Rahul', '9876543210', 'MG Road', NULL, 'Bangalore', 'KA', '560001', 'India', 1002, 50000.00),
(102, 'Beta Ltd', 'Verma', 'Amit', '9876543211', 'Anna Salai', NULL, 'Chennai', 'TN', '600002', 'India', 1003, 60000.00),
(103, 'Gamma Pvt Ltd', 'Reddy', 'Suresh', '9876543212', 'Banjara Hills', NULL, 'Hyderabad', 'TS', '500034', 'India', 1004, 75000.00),
(104, 'Delta Enterprises', 'Singh', 'Karan', '9876543213', 'Connaught Place', NULL, 'Delhi', 'DL', '110001', 'India', 1005, 80000.00),
(105, 'Epsilon Traders', 'Patel', 'Ravi', '9876543214', 'SG Highway', NULL, 'Ahmedabad', 'GJ', '380015', 'India', 1006, 55000.00),
(106, 'Zeta Solutions', 'Kumar', 'Anil', '9876543215', 'Sector 18', NULL, 'Noida', 'UP', '201301', 'India', 1007, 90000.00),
(107, 'Eta Services', 'Nair', 'Arun', '9876543216', 'Marine Drive', NULL, 'Mumbai', 'MH', '400002', 'India', 1008, 65000.00),
(108, 'Theta Systems', 'Das', 'Sanjay', '9876543217', 'Salt Lake', NULL, 'Kolkata', 'WB', '700091', 'India', 1009, 70000.00),
(109, 'Iota Technologies', 'Yadav', 'Vikas', '9876543218', 'Hazratganj', NULL, 'Lucknow', 'UP', '226001', 'India', 1010, 72000.00),
(110, 'Kappa Industries', 'Joshi', 'Manoj', '9876543219', 'FC Road', NULL, 'Pune', 'MH', '411004', 'India', 1002, 68000.00);

INSERT INTO orders
(ordernumber, orderdate, requireddate, shippeddate, status, comments, customernumber)
VALUES
(10001, '2024-01-10', '2024-01-20', '2024-01-15', 'Shipped', 'Delivered on time', 101),
(10002, '2024-01-12', '2024-01-22', '2024-01-18', 'Shipped', 'No issues', 102),
(10003, '2024-01-15', '2024-01-25', NULL, 'In Process', 'Processing order', 103),
(10004, '2024-01-18', '2024-01-28', '2024-01-25', 'Shipped', NULL, 104),
(10005, '2024-01-20', '2024-01-30', NULL, 'In Process', NULL, 105),
(10006, '2024-01-22', '2024-02-01', '2024-01-29', 'Shipped', 'Delivered early', 106),
(10007, '2024-01-25', '2024-02-05', NULL, 'In Process', NULL, 107),
(10008, '2024-01-28', '2024-02-07', '2024-02-02', 'Shipped', NULL, 108),
(10009, '2024-02-01', '2024-02-10', NULL, 'Cancelled', 'Customer cancelled', 109),
(10010, '2024-02-05', '2024-02-15', NULL, 'In Process', NULL, 110);

INSERT INTO orderdetails
(ordernumber, productcode, quantityordered, priceeach, orderlinenumber)
VALUES
(10001, 'S10_1678', 30, 95.70, 1),
(10001, 'S10_1949', 50, 214.30, 2),
(10002, 'S12_1099', 25, 110.54, 1),
(10002, 'S18_2238', 40, 53.91, 2),
(10004, 'S18_2795', 20, 120.00, 1),
(10004, 'S24_1937', 45, 45.00, 2),
(10005, 'S24_2022', 60, 61.20, 1),
(10006, 'S10_1678', 15, 95.70, 1),
(10007, 'S12_1099', 10, 110.54, 1);

INSERT INTO payments
(customernumber, checknumber, paymentdate, amount)
VALUES
(101, 'CHK1001', '2024-01-15', 25000.50),
(102, 'CHK1002', '2024-01-18', 30000.00),
(103, 'CHK1003', '2024-01-20', 45000.75),
(104, 'CHK1004', '2024-01-25', 50000.00),
(105, 'CHK1005', '2024-01-28', 28000.25),
(106, 'CHK1006', '2024-02-01', 60000.00),
(107, 'CHK1007', '2024-02-03', 35000.40),
(108, 'CHK1008', '2024-02-05', 42000.60),
(109, 'CHK1009', '2024-02-07', 39000.00),
(110, 'CHK1010', '2024-02-10', 47000.80);

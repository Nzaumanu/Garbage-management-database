-- CREATE DATABASE
CREATE DATABASE IF NOT EXISTS GarbageManagementSystem;
USE GarbageManagementSystem;

-- RESIDENTS TABLE
CREATE TABLE Residents (
resident_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100),
phone VARCHAR(15),
email VARCHAR(100),
address TEXT,
area VARCHAR(50),
registration_date DATE
);

-- EMPLOYEES TABLE
CREATE TABLE Employees (
employee_id INT AUTO_INCREMENT PRIMARY KEY,
employee_name VARCHAR(100),
role VARCHAR(50),
phone VARCHAR(15),
hire_date DATE
);

-- TRUCKS TABLE
CREATE TABLE Trucks (
truck_id INT AUTO_INCREMENT PRIMARY KEY,
plate_number VARCHAR(20) UNIQUE,
capacity_kg INT,
status VARCHAR(50)
);

-- WASTE TYPES TABLE
CREATE TABLE WasteTypes (
type_id INT AUTO_INCREMENT PRIMARY KEY,
type_name VARCHAR(50),
description TEXT
);

-- COLLECTION SCHEDULE TABLE
CREATE TABLE CollectionSchedules (
schedule_id INT AUTO_INCREMENT PRIMARY KEY,
resident_id INT,
truck_id INT,
employee_id INT,
collection_date DATE,
status VARCHAR(50),

FOREIGN KEY (resident_id) REFERENCES Residents(resident_id),
FOREIGN KEY (truck_id) REFERENCES Trucks(truck_id),
FOREIGN KEY (employee_id) REFERENCES Employees(employee_id)
);

-- COLLECTION RECORDS TABLE
CREATE TABLE CollectionRecords (
record_id INT AUTO_INCREMENT PRIMARY KEY,
schedule_id INT,
type_id INT,
weight_kg DECIMAL(10,2),

FOREIGN KEY (schedule_id) REFERENCES CollectionSchedules(schedule_id),
FOREIGN KEY (type_id) REFERENCES WasteTypes(type_id)
);

-- SORTING CENTERS TABLE
CREATE TABLE SortingCenters (
center_id INT AUTO_INCREMENT PRIMARY KEY,
center_name VARCHAR(100),
location VARCHAR(100)
);

-- SORTED WASTE TABLE
CREATE TABLE SortedWaste (
sorted_id INT AUTO_INCREMENT PRIMARY KEY,
record_id INT,
center_id INT,
recyclable BOOLEAN,
disposal_method VARCHAR(100),

FOREIGN KEY (record_id) REFERENCES CollectionRecords(record_id),
FOREIGN KEY (center_id) REFERENCES SortingCenters(center_id)
);

-- PAYMENTS TABLE
CREATE TABLE Payments (
payment_id INT AUTO_INCREMENT PRIMARY KEY,
resident_id INT,
amount DECIMAL(10,2),
payment_date DATE,
payment_method VARCHAR(50),

FOREIGN KEY (resident_id) REFERENCES Residents(resident_id)
);

-- COMPLAINTS TABLE
CREATE TABLE Complaints (
complaint_id INT AUTO_INCREMENT PRIMARY KEY,
resident_id INT,
complaint_text TEXT,
complaint_date DATE,
status VARCHAR(50),

FOREIGN KEY (resident_id) REFERENCES Residents(resident_id)
);

-- SAMPLE DATA

INSERT INTO WasteTypes (type_name, description) VALUES
('Plastic','Plastic waste'),
('Organic','Food and biodegradable waste'),
('Glass','Glass materials'),
('Metal','Metal waste');

INSERT INTO Residents (name, phone, email, address, area, registration_date) VALUES
('James Mwangi','0712345678','james@gmail.com','Westlands','Zone A','2026-03-01'),
('Mary Wanjiku','0723456789','mary@gmail.com','Kilimani','Zone B','2026-03-02');

INSERT INTO Employees (employee_name, role, phone, hire_date) VALUES
('Peter Kariuki','Driver','0711111111','2025-05-10'),
('David Otieno','Collector','0722222222','2025-06-12');

INSERT INTO Trucks (plate_number, capacity_kg, status) VALUES
('KDA123A',5000,'Available'),
('KDB456B',6000,'In Use');

INSERT INTO SortingCenters (center_name, location) VALUES
('Nairobi Recycling Center','Industrial Area'),
('Green Earth Sorting','Embakasi');
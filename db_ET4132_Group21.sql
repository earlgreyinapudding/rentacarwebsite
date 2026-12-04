-- ============================================================
-- ET4132 Final Assignment - DRIVE NOW car rental
-- Database dump: db_ET4132_Group21
-- ============================================================

DROP DATABASE IF EXISTS db_ET4132_Group21;
CREATE DATABASE db_ET4132_Group21 CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE db_ET4132_Group21;

-- ------------------------------------------------------------
-- 1. brands  (BMW, Audi, Renault, Mercedes)
-- ------------------------------------------------------------
CREATE TABLE brands (
  brand_id    INT AUTO_INCREMENT PRIMARY KEY,
  brand_name  VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 2. car_models  (one row per model; price depends on model)
-- ------------------------------------------------------------
CREATE TABLE car_models (
  model_id      INT AUTO_INCREMENT PRIMARY KEY,
  brand_id      INT NOT NULL,
  model_name    VARCHAR(50) NOT NULL,
  seats         TINYINT NOT NULL,
  transmission  ENUM('Manual','Automatic') NOT NULL,
  fuel_type     ENUM('Petrol','Diesel','Hybrid','Electric') NOT NULL,
  daily_rate    DECIMAL(8,2) NOT NULL,
  is_popular    BOOLEAN NOT NULL DEFAULT FALSE,
  image_file    VARCHAR(100) NULL,
  UNIQUE (brand_id, model_name),
  CONSTRAINT fk_model_brand FOREIGN KEY (brand_id) REFERENCES brands(brand_id)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 3. cars  (individual physical vehicles in the fleet)
-- ------------------------------------------------------------
CREATE TABLE cars (
  car_id      INT AUTO_INCREMENT PRIMARY KEY,
  model_id    INT NOT NULL,
  reg_plate   VARCHAR(15) NOT NULL UNIQUE,
  car_year    YEAR NOT NULL,
  colour      VARCHAR(30) NOT NULL,
  available   BOOLEAN NOT NULL DEFAULT TRUE,
  CONSTRAINT fk_car_model FOREIGN KEY (model_id) REFERENCES car_models(model_id)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 4. customers  (filled in by the YOUR DETAILS form -> connect.php)
--    Column names match the form fields:
--    FNAME, LNAME, YEAR(date of birth), ADDRESS, DRIVINGLICENCENO, PHONENO, EMAIL
-- ------------------------------------------------------------
CREATE TABLE customers (
  customer_id     INT AUTO_INCREMENT PRIMARY KEY,
  first_name      VARCHAR(50)  NOT NULL,
  last_name       VARCHAR(50)  NOT NULL,
  date_of_birth   DATE         NOT NULL,
  address         VARCHAR(150) NOT NULL,
  licence_no      VARCHAR(30)  NOT NULL UNIQUE,
  phone_no        VARCHAR(20)  NOT NULL,
  email           VARCHAR(100) NOT NULL UNIQUE,
  registered_on   TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 5. deals  (the 6 offers on the DEALS page)
-- ------------------------------------------------------------
CREATE TABLE deals (
  deal_id         INT AUTO_INCREMENT PRIMARY KEY,
  deal_name       VARCHAR(80) NOT NULL UNIQUE,
  benefit_type    ENUM('Percent off','Free pickup','Free child seat') NOT NULL,
  discount_pct    DECIMAL(4,1) NOT NULL DEFAULT 0.0,   -- only used for 'Percent off'
  description     VARCHAR(200) NULL
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 6. rentals  (a customer renting a car for a period)
-- ------------------------------------------------------------
CREATE TABLE rentals (
  rental_id     INT AUTO_INCREMENT PRIMARY KEY,
  customer_id   INT NOT NULL,
  car_id        INT NOT NULL,
  start_date    DATE NOT NULL,
  end_date      DATE NOT NULL,
  status        ENUM('Booked','Active','Completed','Cancelled') NOT NULL DEFAULT 'Booked',
  booked_on     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT chk_dates CHECK (end_date >= start_date),
  CONSTRAINT fk_rental_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  CONSTRAINT fk_rental_car      FOREIGN KEY (car_id)      REFERENCES cars(car_id)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 7. rental_deals  (many-to-many: a rental can use several deals)
-- ------------------------------------------------------------
CREATE TABLE rental_deals (
  rental_id  INT NOT NULL,
  deal_id    INT NOT NULL,
  PRIMARY KEY (rental_id, deal_id),
  CONSTRAINT fk_rd_rental FOREIGN KEY (rental_id) REFERENCES rentals(rental_id) ON DELETE CASCADE,
  CONSTRAINT fk_rd_deal   FOREIGN KEY (deal_id)   REFERENCES deals(deal_id)
) ENGINE=InnoDB;

-- ============================================================
-- SAMPLE DATA
-- ============================================================

INSERT INTO brands (brand_name) VALUES
('BMW'),('Audi'),('Renault'),('Mercedes');

INSERT INTO car_models (brand_id, model_name, seats, transmission, fuel_type, daily_rate, is_popular, image_file) VALUES
(1,'M3',        5,'Automatic','Petrol',160.00,TRUE ,'BMW.png'),
(1,'3 Series',  5,'Automatic','Diesel', 95.00,FALSE,'BMW.png'),
(2,'RS6',       5,'Automatic','Petrol',185.00,TRUE ,'Audi.png'),
(2,'A3',        5,'Manual',   'Petrol', 70.00,FALSE,'Audi.png'),
(3,'Clio',      5,'Manual',   'Petrol', 45.00,TRUE ,'Renault.png'),
(3,'Captur',    5,'Manual',   'Diesel', 60.00,FALSE,'Renault.png'),
(4,'C63',       5,'Automatic','Petrol',175.00,TRUE ,'Merc.png'),
(4,'A-Class',   5,'Automatic','Petrol', 85.00,FALSE,'Merc.png');

INSERT INTO cars (model_id, reg_plate, car_year, colour, available) VALUES
(1,'241-D-10001',2024,'Black',TRUE),
(1,'232-D-20002',2023,'Blue',FALSE),
(2,'241-D-10003',2024,'White',TRUE),
(3,'242-D-30004',2024,'Grey',TRUE),
(3,'231-D-40005',2023,'Black',TRUE),
(4,'241-D-50006',2024,'Red',TRUE),
(5,'242-D-60007',2024,'Yellow',TRUE),
(5,'231-D-70008',2023,'White',FALSE),
(6,'241-D-80009',2024,'Orange',TRUE),
(7,'242-D-90010',2024,'Silver',TRUE),
(7,'232-D-10011',2023,'Black',TRUE),
(8,'241-D-10012',2024,'White',TRUE);

INSERT INTO deals (deal_name, benefit_type, discount_pct, description) VALUES
('10 years driving experience','Percent off', 5.0,'5% off for drivers with 10+ years experience'),
('Regular customer',           'Percent off',10.0,'10% off for returning customers'),
('First time with DRIVE NOW',  'Free pickup',  0.0,'Free vehicle pickup on first rental'),
('Over age 30',                'Percent off', 5.0,'5% off for drivers over 30'),
('Family booking',             'Free child seat',0.0,'Free child seat with a family booking'),
('14+ Days Renting',           'Percent off',15.0,'15% off rentals of 14 days or more');

INSERT INTO customers (first_name,last_name,date_of_birth,address,licence_no,phone_no,email) VALUES
('Aoife','Murphy', '1990-04-12','12 Main St, Portlaoise, Co. Laois','IE-DL-100234','0851234567','aoife.murphy@example.com'),
('Sean', 'Byrne',  '1985-09-30','4 Castle Rd, Limerick',            'IE-DL-200345','0869876543','sean.byrne@example.com'),
('Niamh','Kelly',  '2001-01-22','27 River View, Cork',              'IE-DL-300456','0831122334','niamh.kelly@example.com'),
('Conor','Walsh',  '1978-07-05','9 Park Ave, Galway',               'IE-DL-400567','0875566778','conor.walsh@example.com');

INSERT INTO rentals (customer_id, car_id, start_date, end_date, status) VALUES
(1, 2,'2026-11-20','2026-11-23','Completed'),
(2, 8,'2026-12-01','2026-12-16','Active'),
(3, 7,'2026-12-10','2026-12-12','Booked'),
(4, 4,'2026-12-18','2026-12-20','Booked');

INSERT INTO rental_deals (rental_id, deal_id) VALUES
(1,2),(1,4),
(2,6),(2,4),
(3,3),
(4,1),(4,5);

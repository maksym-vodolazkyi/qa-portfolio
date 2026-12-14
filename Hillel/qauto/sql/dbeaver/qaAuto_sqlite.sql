-- 1. Create car_brands table
CREATE TABLE car_brands (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title VARCHAR(100) NOT NULL UNIQUE
);

-- 2. Create car_models table
CREATE TABLE car_models (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    carBrandId INTEGER NOT NULL,
    title VARCHAR(100) NOT NULL,
    FOREIGN KEY (carBrandId) REFERENCES car_brands(id)
);

-- 3. Create users table
CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    firstName VARCHAR(100) NOT NULL,
    lastName VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
);

-- 4. Create cars table
CREATE TABLE cars (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    userId INTEGER NOT NULL,
    carBrandId INTEGER NOT NULL,
    carModelId INTEGER NOT NULL,
    mileage INTEGER NOT NULL DEFAULT 0,
    initialMileage INTEGER NOT NULL DEFAULT 0,
    FOREIGN KEY (userId) REFERENCES users(id),
    FOREIGN KEY (carBrandId) REFERENCES car_brands(id),
    FOREIGN KEY (carModelId) REFERENCES car_models(id)
);

-- 5. Insert test data into car_brands
INSERT INTO car_brands (title) VALUES
    ('Toyota'),
    ('BMW'),
    ('Volkswagen');

-- 6. Insert test data into car_models
INSERT INTO car_models (carBrandId, title) VALUES
    (1, 'Corolla'),
    (1, 'Camry'),
    (2, 'X5'),
    (3, 'Golf');

-- 7. Insert test data into users
INSERT INTO users (firstName, lastName, email, password) VALUES
    ('Qwerty', 'Qwerty11', 'qwerty@qwerty.com', 'qwerty123'),
    ('Test1', 'Test2', 'Testl@test.com', 'Test123');

-- 8. Insert test data into cars
INSERT INTO cars (userId, carBrandId, carModelId, mileage, initialMileage) VALUES
    (1, 1, 1, 35000, 10000),
    (1, 2, 3, 72000, 25000),
    (2, 3, 4, 18500, 5000);

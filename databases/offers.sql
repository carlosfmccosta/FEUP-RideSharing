DROP TABLE IF EXISTS location;
DROP TABLE IF EXISTS user;
DROP TABLE IF EXISTS ride;

.mode columns
.headers on
PRAGMA foreign_keys=ON;

CREATE TABLE location (
    latitude NUMERIC(9,6) NOT NULL CHECK (latitude >= -90 AND latitude <= 90),
    longitude NUMERIC(9,6) NOT NULL CHECK (longitude >= -180 AND longitude <= 180),
    country VARCHAR(100),
    city VARCHAR(100),
    PRIMARY KEY (latitude, longitude)
);

CREATE TABLE user (
    username VARCHAR(50) PRIMARY KEY,
    student_number VARCHAR(20) NOT NULL,
    password VARCHAR(50) NOT NULL,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    phone VARCHAR(20),
    number NUMERIC(2,1),
    vehicle VARCHAR(50),
    plate VARCHAR(50)
);

CREATE TABLE ride (
    driver VARCHAR(50) PRIMARY KEY  REFERENCES user(username),
    capacity NUMERIC(5,2),
    start_latitude NUMERIC(9,6),
    start_longitude NUMERIC(9,6),
    end_latitude NUMERIC(9,6),
    end_longitude NUMERIC(9,6),
    departure TEXT,
    arrival TEXT,
    duration NUMERIC
);

CREATE TRIGGER update_duration
AFTER UPDATE OF departure, arrival ON ride
BEGIN
    UPDATE ride
    SET duration = strftime('%s', NEW.arrival) - strftime('%s', NEW.departure)
    WHERE driver = OLD.driver;
END;

DROP TABLE IF EXISTS location
DROP TABLE IF EXISTS user
DROP TABLE IF EXISTS ride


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
    number NUMERIC(2,1)
);

CREATE TABLE ride (
    driver VARCHAR(20) PRIMARY KEY  REFERENCES user(student_number),
    capacity NUMERIC(5,2),
    vehicle VARCHAR(50),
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





INSERT INTO location (latitude, longitude, country, city) 
VALUES 
    (41.1496, -8.6109, 'Portugal', 'Porto'),
    (38.7223, -9.1393, 'Portugal', 'Lisboa'),
    (41.1336, -8.6176, 'Portugal', 'Vila Nova de Gaia'),
    (41.5331, -8.6215, 'Portugal', 'Braga');



INSERT INTO user (student_number, username, password, name, email, phone, number)
VALUES 
    ('202207429', 'alexandre', 'password1', 'Alexandre Chouzende', 'up202207429@edu.fe.up.pt', '924485842', 4.1),
    ('202205774', 'hugo', 'password2', 'Hugo Barbosa', 'up202205774@edu.fe.up.pt', '960417714', 4.6),
    ('202205908', 'carlos', 'password3', 'Carlos Costa', 'up202205908@edu.fe.up.pt', '964939247', 2.0),
    ('202208340', 'miguel', 'password4', 'Miguel Oliveira', 'up202208340@edu.fe.up.pt', '934786636', 4.3),
    ('202205013', 'rafael', 'password5', 'Rafael Costa', 'up202205013@edu.fe.up.pt', '919856697', 4.0);


INSERT INTO ride (driver, capacity, vehicle, start_latitude, start_longitude, end_latitude, end_longitude, departure, arrival, duration)
VALUES 
    ('202207429', 4, 'Toyota Corolla', 41.1496, -8.6109, 38.7223, -9.1393, '2024-03-26 09:00:00', '2024-03-26 12:00:00', strftime('%s', '2024-03-26 12:00:00') - strftime('%s', '2024-03-26 09:00:00')),
    ('202205774', 3, 'Honda Civic', 41.1336, -8.6176, 41.5331, -8.6215, '2024-03-26 10:00:00', '2024-03-26 15:00:00', strftime('%s', '2024-03-26 15:00:00') - strftime('%s', '2024-03-26 10:00:00')),
    ('202205908', 2, 'Ford Fiesta', 38.7223, -9.1393, 41.1496, -8.6109, '2024-03-26 11:00:00', '2024-03-26 14:00:00', strftime('%s', '2024-03-26 14:00:00') - strftime('%s', '2024-03-26 11:00:00')),
    ('202208340', 3, 'Volkswagen Golf', 41.5331, -8.6215, 41.1496, -8.6109, '2024-03-26 12:00:00', '2024-03-26 17:00:00', strftime('%s', '2024-03-26 17:00:00') - strftime('%s', '2024-03-26 12:00:00')),
    ('202205013', 4, 'Chevrolet Cruze', 41.1496, -8.6109, 41.1336, -8.6176, '2024-03-26 13:00:00', '2024-03-26 16:00:00', strftime('%s', '2024-03-26 16:00:00') - strftime('%s', '2024-03-26 13:00:00'));

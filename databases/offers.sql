DROP TABLE IF EXISTS user;
DROP TABLE IF EXISTS ride;

.mode columns
.headers on
PRAGMA foreign_keys=ON;


CREATE TABLE user (
    username VARCHAR(50),
    student_number INT CHECK (student_number >= 0),
    name VARCHAR(255),
    email VARCHAR(100),
    phone VARCHAR(20),
    description TEXT,
    PRIMARY KEY (username)
);

CREATE TABLE ride (
    driver VARCHAR(50) PRIMARY KEY  REFERENCES user(username),

    capacity TINYINT NOT NULL CHECK (capacity >= 0),
    curent_ocupation TINYINT NOT NULL CHECK (curent_ocupation <= capacity AND curent_ocupation >= 0)

    start_latitude NUMERIC(16,13) NOT NULL CHECK (latitude >= -90 AND latitude <= 90),
    start_longitude NUMERIC(16,13) NOT NULL CHECK (longitude >= -180 AND longitude <= 180),
    end_latitude NUMERIC(16,13) NOT NULL CHECK (latitude >= -90 AND latitude <= 90),
    end_longitude NUMERIC(16,13) NOT NULL CHECK (longitude >= -180 AND longitude <= 180),
    startCity VARCHAR(60) NOT NULL DEFAULT 'Porto',
    endCity VARCHAR(60) NOT NULL DEFAULT 'Porto',

    car_plate VARCHAR(15) NOT NULL DEFAULT '00AM00'

    departure DATETIME NOT NULL,
    duration TIMESTAMP NOT NULL,
    arrival DATETIME NOT NULL
);

--CRIAR TABELA DE PASSENGER, CADA LINHA TEM UM DRIVER E UM USER(PASSENGER)
--CRIAR TRIGGER QUE AUMENTA A CAPACIDADE ATUAL DA RIDE À MEDIDA QUE VÃO APARECENTDO PASSENGERS

CREATE TRIGGER update_duration
AFTER UPDATE OF departure, duration ON ride
BEGIN
    UPDATE ride
    SET arrival = datetime(strftime('%s', NEW.departure) + NEW.duration)
    WHERE driver = OLD.driver;
END;

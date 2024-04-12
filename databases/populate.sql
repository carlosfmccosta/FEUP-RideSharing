INSERT INTO location (latitude, longitude, country, city) 
VALUES 
    (41.1496, -8.6109, 'Portugal', 'Porto'),
    (38.7223, -9.1393, 'Portugal', 'Lisboa'),
    (41.1336, -8.6176, 'Portugal', 'Vila Nova de Gaia'),
    (41.5331, -8.6215, 'Portugal', 'Braga');



INSERT INTO user (username, student_number, password, name, email, phone, number, vehicle, plate)
VALUES 
    ('alexandre', '202207429', 'password1', 'Alexandre Chouzende', 'up202207429@edu.fe.up.pt', '924485842', 4.1, 'Toyota Corolla', 'AA1111'),
    ('hugo', '202205774', 'password2', 'Hugo Barbosa', 'up202205774@edu.fe.up.pt', '960417714', 4.6, 'Honda Civic', 'BB2222'),
    ('carlos', '202205908', 'password3', 'Carlos Costa', 'up202205908@edu.fe.up.pt', '964939247', 2.0, 'Ford Fiesta', 'CC3333'),
    ('miguel', '202208340', 'password4', 'Miguel Oliveira', 'up202208340@edu.fe.up.pt', '934786636', 4.3, 'Volkswagen Golf', 'DD4444'),
    ('rafael', '202205013', 'password5', 'Rafael Costa', 'up202205013@edu.fe.up.pt', '919856697', 4.0, 'Chevrolet Cruze', 'EE5555');


INSERT INTO ride (driver, capacity, start_latitude, start_longitude, end_latitude, end_longitude, departure, arrival, duration)
VALUES 
    ('alexandre', 4, 41.1496, -8.6109, 38.7223, -9.1393, '2024-03-26 09:00:00', '2024-03-26 12:00:00', strftime('%s', '2024-03-26 12:00:00') - strftime('%s', '2024-03-26 09:00:00')),
    ('hugo', 3, 41.1336, -8.6176, 41.5331, -8.6215, '2024-03-26 10:00:00', '2024-03-26 15:00:00', strftime('%s', '2024-03-26 15:00:00') - strftime('%s', '2024-03-26 10:00:00')),
    ('carlos', 2, 38.7223, -9.1393, 41.1496, -8.6109, '2024-03-26 11:00:00', '2024-03-26 14:00:00', strftime('%s', '2024-03-26 14:00:00') - strftime('%s', '2024-03-26 11:00:00')),
    ('miguel', 3, 41.5331, -8.6215, 41.1496, -8.6109, '2024-03-26 12:00:00', '2024-03-26 17:00:00', strftime('%s', '2024-03-26 17:00:00') - strftime('%s', '2024-03-26 12:00:00')),
    ('rafael', 4, 41.1496, -8.6109, 41.1336, -8.6176, '2024-03-26 13:00:00', '2024-03-26 16:00:00', strftime('%s', '2024-03-26 16:00:00') - strftime('%s', '2024-03-26 13:00:00'));

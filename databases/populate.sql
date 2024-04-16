
INSERT INTO user (username, student_number, name, email, phone, description)
VALUES 
    ('alexandre', '202207429', 'Alexandre Chouzende', 'up202207429@edu.fe.up.pt', '924485842', 'aaaaa'),
    ('hugo', '202205774', 'Hugo Barbosa', 'up202205774@edu.fe.up.pt', '960417714', 'aaaaa'),
    ('carlos', '202205908', 'Carlos Costa', 'up202205908@edu.fe.up.pt', '964939247', 'aaaaa'),
    ('miguel', '202208340', 'Miguel Oliveira', 'up202208340@edu.fe.up.pt', '934786636', 'aaaaa'),
    ('rafael', '202205013', 'Rafael Costa', 'up202205013@edu.fe.up.pt', '919856697', 'aaaaa');


INSERT INTO ride (driver, capacity, curent_ocupation, start_latitude, start_longitude, end_latitude, end_longitude, departure, arrival, duration)
VALUES 
    ('alexandre', 4, 0, 41.1496, -8.6109, 38.7223, -9.1393, '2024-03-26 09:00:00', '2024-03-26 12:00:00', strftime('%s', '2024-03-26 12:00:00') - strftime('%s', '2024-03-26 09:00:00')),
    ('hugo', 3, 0, 41.1336, -8.6176, 41.5331, -8.6215, '2024-03-26 10:00:00', '2024-03-26 15:00:00', strftime('%s', '2024-03-26 15:00:00') - strftime('%s', '2024-03-26 10:00:00')),
    ('carlos', 2, 0, 38.7223, -9.1393, 41.1496, -8.6109, '2024-03-26 11:00:00', '2024-03-26 14:00:00', strftime('%s', '2024-03-26 14:00:00') - strftime('%s', '2024-03-26 11:00:00')),
    ('miguel', 3, 0, 41.5331, -8.6215, 41.1496, -8.6109, '2024-03-26 12:00:00', '2024-03-26 17:00:00', strftime('%s', '2024-03-26 17:00:00') - strftime('%s', '2024-03-26 12:00:00')),
    ('rafael', 4, 0, 41.1496, -8.6109, 41.1336, -8.6176, '2024-03-26 13:00:00', '2024-03-26 16:00:00', strftime('%s', '2024-03-26 16:00:00') - strftime('%s', '2024-03-26 13:00:00'));

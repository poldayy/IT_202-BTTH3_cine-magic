create database CINE_MAGIC;
use CINE_MAGIC;


CREATE TABLE movies (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    duration_minutes INT NOT NULL CHECK (duration_minutes > 0),
    age_restriction INT NOT NULL DEFAULT 0 CHECK (age_restriction IN (0, 13, 16, 18))
);


CREATE TABLE rooms (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    max_seats INT NOT NULL CHECK (max_seats > 0),
    status ENUM('active', 'maintenance') DEFAULT 'active'
);


CREATE TABLE showtimes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    movie_id INT NOT NULL,
    room_id INT NOT NULL,
    show_time DATETIME NOT NULL,
    ticket_price DECIMAL(10,2) NOT NULL CHECK (ticket_price >= 0),

    FOREIGN KEY (movie_id) REFERENCES movies(id),
    FOREIGN KEY (room_id) REFERENCES rooms(id)
);


CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    showtime_id INT NOT NULL,
    customer_name VARCHAR(255) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (showtime_id) REFERENCES showtimes(id)
);

INSERT INTO movies (title, duration_minutes, age_restriction) VALUES
('Avengers: Secret Wars', 150, 13),
('Dune: Part Two', 166, 13),
('Deadpool 3', 120, 18), -- phim 18+
('Kung Fu Panda 4', 95, 0);

INSERT INTO rooms (name, max_seats, status) VALUES
('Phòng 1', 100, 'active'),
('Phòng 2', 80, 'active'),
('Phòng 3', 120, 'maintenance'); -- phòng bảo trì

INSERT INTO showtimes (movie_id, room_id, show_time, ticket_price) VALUES
(1, 1, '2026-05-03 09:00:00', 90000),
(2, 2, '2026-05-03 13:00:00', 100000),
(3, 1, '2026-05-03 18:00:00', 120000),
(4, 2, '2026-05-04 10:00:00', 80000),
(1, 1, '2026-05-04 20:00:00', 110000);

INSERT INTO bookings (showtime_id, customer_name, phone) VALUES
(1, 'Nguyen Van A', '0900000001'),
(1, 'Tran Thi B', '0900000002'),
(2, 'Le Van C', '0900000003'),
(2, 'Pham Thi D', '0900000004'),
(3, 'Hoang Van E', '0900000005'),
(3, 'Do Thi F', '0900000006'),
(4, 'Nguyen Van G', '0900000007'),
(4, 'Tran Thi H', '0900000008'),
(5, 'Le Van I', '0900000009'),
(5, 'Pham Thi K', '0987654321');


-- update phòng 1 bảo trì 
UPDATE rooms
SET status = 'maintenance'
WHERE name = 'Phòng 1';

-- update lịch phòng 1 qua phòng 2
UPDATE showtimes
SET room_id = 2
WHERE room_id = 1;

-- hủy vé của khách có số điện thoại là 0987654321
DELETE FROM bookings
WHERE phone = '0987654321';

-- xóa phim có id là 3
DELETE FROM bookings
WHERE showtime_id = 3;

DELETE FROM showtimes
WHERE movie_id = 3;

DELETE FROM movies
WHERE id = 3;
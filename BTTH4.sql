CREATE DATABASE MovieManagement;
USE MovieManagement;

CREATE TABLE movies (
	movie_id VARCHAR(10) PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    duration_mins float,
    age_restrictions ENUM ('0','13','16','18') DEFAULT '0'
);
CREATE TABLE rooms (
	room_id VARCHAR(10) PRIMARY KEY,
    room_name VARCHAR(255) NOT NULL UNIQUE,
    max_seats INT CHECK (max_seats > 0 ),
    status ENUM ('active' , 'maintanance' ) DEFAULT 'active'
);
CREATE TABLE showtimes (
	showtime_id VARCHAR(10) PRIMARY KEY,
    movie_id VARCHAR(10) NOT NULL ,
    room_id VARCHAR(10) NOT NULL ,
    show_time DATETIME DEFAULT CURRENT_TIMESTAMP,
    ticket_price DECIMAL(12,2) CHECK (ticket_price > 0 ),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);
CREATE TABLE bookings (
	booking_id	VARCHAR(10) PRIMARY KEY,
    showtime_id VARCHAR(10) NOT NULL ,
	customer_name VARCHAR(255) NOT NULL,
    phone char(11),
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (showtime_id) REFERENCES showtimes(showtime_id)
);

INSERT INTO movies (movie_id, title, duration_mins, age_restrictions) VALUES
('M001', 'Chiến Binh Đất Hứa: Phần 3', 145, '13'),
('M002', 'Bóng Đè Trong Đêm', 110, '18'),
('M003', 'Siêu Nhân Đại Chiến Gấu Trúc', 95, '0'),
('M004', 'Kẻ Du Hành Không Gian', 160, '16');

INSERT INTO rooms (room_id, room_name, max_seats, status) VALUES
('R001', 'Phòng IMAX 01', 150, 'active'),
('R002', 'Phòng Gold Class', 50, 'active'),
('R003', 'Phòng Standard 03', 200, 'maintanance');

INSERT INTO showtimes (showtime_id, movie_id, room_id, show_time, ticket_price) VALUES
('S001', 'M001', 'R001', '2026-05-10 18:30:00', 120000),
('S002', 'M002', 'R002', '2026-05-10 21:00:00', 250000),
('S003', 'M003', 'R001', '2026-05-11 09:00:00', 90000),
('S004', 'M004', 'R001', '2026-05-11 14:00:00', 120000),
('S005', 'M001', 'R002', '2026-05-11 20:00:00', 250000);

INSERT INTO bookings (booking_id, showtime_id, customer_name, phone) VALUES
('B001', 'S001', 'Nguyễn Văn A', '0901234567'),
('B002', 'S001', 'Trần Thị B', '0912345678'),
('B003', 'S002', 'Lê Văn C', '0987654321'),
('B004', 'S002', 'Phạm Minh D', '0933445566'),
('B005', 'S003', 'Hoàng Anh E', '0944556677'),
('B006', 'S004', 'Đỗ Thùy F', '0955667788'),
('B007', 'S004', 'Ngô Kiến G', '0966778899'),
('B008', 'S005', 'Vũ Văn H', '0977889900'),
('B009', 'S005', 'Bùi Thị I', '0988990011'),
('B010', 'S005', 'Trương Văn J', '0999001122');

UPDATE rooms SET status = 'maintanance' WHERE room_id = 'R001' ;
UPDATE showtimes SET room_id = 'R002' WHERE room_id = 'R001';
DELETE FROM bookings WHERE phone = '0987654321'; 
DELETE FROM bookings WHERE showtime_id IN (SELECT showtime_id FROM showtimes WHERE movie_id = 'M003');
DELETE FROM showtimes WHERE movie_id = 'M003';
DELETE FROM movies WHERE movie_id = 'M003';

SELECT * FROM movies WHERE duration_mins BETWEEN 90 AND 120;
SELECT * FROM bookings WHERE showtime_id = 'S002' ORDER BY booking_date DESC;
SELECT * FROM movies WHERE age_restrictions = '18' OR duration_mins > 150;
SELECT * FROM showtimes WHERE ticket_price > 100000 OR MONTH(show_time) = MONTH(CURDATE());
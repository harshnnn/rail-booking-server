CREATE TABLE timings (
    train_no INT NOT NULL,
    station_code VARCHAR(10) NOT NULL,
    station_order INT NOT NULL,
    arrival_time TIME,
    departure_time TIME,
    day_number INT NOT NULL DEFAULT 1,
    distance_km INT,
    platform_no INT,
    PRIMARY KEY (train_no, station_code),
    FOREIGN KEY (train_no) REFERENCES train_mst(train_no),
    FOREIGN KEY (station_code) REFERENCES stations(station_code)
);

INSERT INTO timings (
    train_no, station_code, station_order, arrival_time,
    departure_time, day_number, distance_km, platform_no
) VALUES
(12009, 'NDLS', 1, NULL, '06:25:00', 1, 0, 16),
(12009, 'JP', 2, '09:05:00', '09:10:00', 1, 303, 3),
(12009, 'ADI', 3, '12:30:00', NULL, 1, 947, 1),

(12627, 'NDLS', 1, NULL, '21:15:00', 1, 0, 3),
(12627, 'BPL', 2, '05:20:00', '05:25:00', 2, 701, 1),
(12627, 'BZA', 3, '15:35:00', '15:45:00', 2, 1430, 6),
(12627, 'SBC', 4, '06:00:00', NULL, 3, 2264, 8),

(12951, 'MMCT', 1, NULL, '17:00:00', 1, 0, 5),
(12951, 'BPL', 2, '21:45:00', '21:50:00', 1, 788, 1),
(12951, 'AGC', 3, '02:30:00', '02:35:00', 2, 1200, 2),
(12951, 'NDLS', 4, '08:35:00', NULL, 2, 1384, 4),

(12296, 'PNBE', 1, NULL, '12:30:00', 1, 0, 1),
(12296, 'GKP', 2, '16:35:00', '16:40:00', 1, 289, 3),
(12296, 'CNB', 3, '22:10:00', '22:15:00', 1, 634, 4),
(12296, 'BPL', 4, '03:40:00', '03:45:00', 2, 1044, 2),
(12296, 'SBC', 5, '10:45:00', NULL, 2, 2075, 7),

(22439, 'NDLS', 1, NULL, '06:00:00', 1, 0, 6),
(22439, 'CNB', 2, '07:52:00', '07:54:00', 1, 441, 3),
(22439, 'BSB', 3, '14:00:00', NULL, 1, 793, 2),

(16531, 'SBC', 1, NULL, '12:50:00', 1, 0, 6),
(16531, 'PUNE', 2, '20:10:00', '20:15:00', 1, 735, 4),
(16531, 'BPL', 3, '01:20:00', '01:25:00', 2, 1339, 1),
(16531, 'AGC', 4, '06:30:00', '06:35:00', 2, 1765, 2),
(16531, 'NDLS', 5, '08:10:00', NULL, 2, 2134, 9);

SELECT *
FROM timings
ORDER BY train_no, station_order;
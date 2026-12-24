INSERT INTO train_mst (
    train_no, train_name, train_type, source, desitnation,
    arrival_time, departure_time, total_seats, total_buggy, running_days
) VALUES
(12009, 'Shatabdi Express', 'EXP', 'Mumbai', 'Ahmedabad', '12:30:00', '06:25:00', 1200, 18, 'Mon-Sat'),
(12627, 'Karnataka Express', 'EXP', 'New Delhi', 'Bengaluru', '06:00:00', '21:15:00', 1500, 22, 'Daily'),
(12951, 'Mumbai Rajdhani', 'RAJ', 'Mumbai', 'New Delhi', '08:35:00', '17:00:00', 1100, 16, 'Tue-Fri-Sun'),
(12296, 'Sanghamitra Express', 'EXP', 'Patna', 'Bengaluru', '10:45:00', '12:30:00', 1400, 20, 'Daily'),
(22439, 'Vande Bharat Express', 'VB', 'New Delhi', 'Varanasi', '14:00:00', '06:00:00', 900, 12, 'Tue-Sat'),
(16531, 'Garib Rath Express', 'GAR', 'KSR Bengaluru', 'Hazarat Nizamuddin', '08:10:00', '12:50:00', 1800, 24, 'Wed-Sat');

SELECT * from train_mst;


-- to search trains between two stations--
SELECT t1.train_no FROM timings t1 JOIN timings t2 ON t1.station_code = 'NDLS' AND t2.station_code = 'CNB' WHERE t1.station_order < t2.station_order AND t1.train_no = t2.train_no; 

--to get the train data--
SELECT * FROM train_mst WHERE train_no in (SELECT t1.train_no FROM timings t1 JOIN timings t2 ON t1.station_code = 'NDLS' AND t2.station_code = 'CNB' WHERE t1.station_order < t2.station_order AND t1.train_no = t2.train_no) 
CREATE TABLE stations (
    station_code VARCHAR(10) PRIMARY KEY,
    station_name VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    zone VARCHAR(10) NOT NULL,
    latitude DECIMAL(9,6),
    longitude DECIMAL(9,6)
);

INSERT INTO stations (
    station_code, station_name, city, state, zone, latitude, longitude
) VALUES
('NDLS', 'New Delhi', 'New Delhi', 'Delhi', 'NR', 28.642600, 77.219500),
('MMCT', 'Mumbai Central', 'Mumbai', 'Maharashtra', 'WR', 18.969000, 72.819400),
('ADI', 'Ahmedabad Junction', 'Ahmedabad', 'Gujarat', 'WR', 23.026200, 72.601600),
('SBC', 'KSR Bengaluru', 'Bengaluru', 'Karnataka', 'SWR', 12.977800, 77.569400),
('PNBE', 'Patna Junction', 'Patna', 'Bihar', 'ECR', 25.601100, 85.137600),
('BSB', 'Varanasi Junction', 'Varanasi', 'Uttar Pradesh', 'NR', 25.327900, 82.986100),
('CSTM', 'Chhatrapati Shivaji Maharaj Terminus', 'Mumbai', 'Maharashtra', 'CR', 18.940200, 72.835400),
('PUNE', 'Pune Junction', 'Pune', 'Maharashtra', 'CR', 18.528900, 73.874400),
('HWH', 'Howrah Junction', 'Howrah', 'West Bengal', 'ER', 22.584500, 88.342600),
('SDAH', 'Sealdah', 'Kolkata', 'West Bengal', 'ER', 22.567000, 88.371200),
('MAS', 'Chennai Central', 'Chennai', 'Tamil Nadu', 'SR', 13.082700, 80.275700),
('HYB', 'Hyderabad Deccan', 'Hyderabad', 'Telangana', 'SCR', 17.390900, 78.505900),
('SC', 'Secunderabad Junction', 'Secunderabad', 'Telangana', 'SCR', 17.434500, 78.501400),
('VSKP', 'Visakhapatnam Junction', 'Visakhapatnam', 'Andhra Pradesh', 'ECoR', 17.722700, 83.290500),
('BBS', 'Bhubaneswar', 'Bhubaneswar', 'Odisha', 'ECoR', 20.271700, 85.820100),
('CNB', 'Kanpur Central', 'Kanpur', 'Uttar Pradesh', 'NCR', 26.449923, 80.331873),
('LKO', 'Lucknow Junction', 'Lucknow', 'Uttar Pradesh', 'NR', 26.832300, 80.919500),
('BCT', 'Mumbai Central', 'Mumbai', 'Maharashtra', 'WR', 18.969000, 72.819400),
('JP', 'Jaipur Junction', 'Jaipur', 'Rajasthan', 'NWR', 26.920900, 75.787300),
('JAT', 'Jammu Tawi', 'Jammu', 'Jammu and Kashmir', 'NR', 32.706400, 74.880300),
('ASR', 'Amritsar Junction', 'Amritsar', 'Punjab', 'NR', 31.634000, 74.873700),
('GKP', 'Gorakhpur Junction', 'Gorakhpur', 'Uttar Pradesh', 'NER', 26.759200, 83.378800),
('GHY', 'Guwahati', 'Guwahati', 'Assam', 'NFR', 26.156500, 91.696100),
('TVC', 'Thiruvananthapuram Central', 'Thiruvananthapuram', 'Kerala', 'SR', 8.486000, 76.956000),
('ERS', 'Ernakulam Junction', 'Kochi', 'Kerala', 'SR', 9.968100, 76.293200),
('JHS', 'Jhansi Junction', 'Jhansi', 'Uttar Pradesh', 'NCR', 25.443100, 78.553200),
('AGC', 'Agra Cantt', 'Agra', 'Uttar Pradesh', 'NCR', 27.158700, 77.984600),
('BZA', 'Vijayawada Junction', 'Vijayawada', 'Andhra Pradesh', 'SCR', 16.519400, 80.620200),
('BPL', 'Bhopal Junction', 'Bhopal', 'Madhya Pradesh', 'WCR', 23.268100, 77.413000),
('INDB', 'Indore Junction', 'Indore', 'Madhya Pradesh', 'WR', 22.717600, 75.864100);

SELECT * FROM stations;
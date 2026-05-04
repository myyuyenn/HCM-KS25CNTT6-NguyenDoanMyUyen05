CREATE DATABASE ESportsManagement;
USE ESportsManagement;

CREATE TABLE Team(
team_id CHAR(5) PRIMARY KEY,
team_name VARCHAR(100) NOT NULL,
country VARCHAR(100) NOT NULL,
team_owner VARCHAR(50) NOT NULL,
team_date DATE NOT NULL
);

CREATE TABLE Player(
player_id CHAR(5) PRIMARY KEY,
player_name VARCHAR(100) NOT NULL,
nickname VARCHAR(100) NOT NULL,
competition_venue VARCHAR(100) NOT NULL,
price DECIMAL(10,2),
team_id CHAR(5),
FOREIGN KEY (team_id) REFERENCES Team(team_id)
);

CREATE TABLE Matchh(
match_id CHAR(5) PRIMARY KEY,
match_time DATETIME NOT NULL,
result VARCHAR(50),
team_id CHAR(5),
FOREIGN KEY (team_id) REFERENCES Team(team_id)
);

CREATE TABLE Match_Statistic(
stat_id INT PRIMARY KEY AUTO_INCREMENT,
match_id CHAR(7),
kills INT NOT NULL,
Deaths INT NOT NULL,
Assists INT NOT NULL,
FOREIGN KEY (match_id) REFERENCES Matchh(match_id)
);

ALTER TABLE Matchh ADD GiaiThuong INT;

ALTER TABLE Team CHANGE country KhuVuc VARCHAR(50);

DROP TABLE Match_Statistic;
DROP TABLE Matchh;

INSERT INTO Team VALUES
('A001','ĐỘI 1','Việt Nam','A','2026-01-01'),
('A002','Đội 2','Hà Lan',' ','2026-02-01'),
('A003','Đội 3','Lào','C','2026-03-01'),
('A004','Đội 4','Thái Lan',' ','2026-04-01'),
('A005','Đội 5','Hàn Quốc','E','2026-05-01');

INSERT INTO Player VALUES
('B001','Nguyễn Văn A','Số 1','Jungler','100000000'),
('B002','Nguyễn Văn B','Số 2','Top','20000000'),
('B003','Nguyễn Văn C','Số 3','Mid','30000000'),
('B004','Nguyễn Văn D','Số 4','Support','70000000'),
('B005','Nguyễn Văn E','Số 5','Ad','50000000');

INSERT INTO Matchh VALUES
('MS_007','2026-01-01 13:00','Win','A001',5000000),
('MS_008','2026-02-01 14:00','Lose','A002',3000000),
('MS_009','2026-03-01 15:00','Draw','A003',2000000);


INSERT INTO Match_Statistic VALUES 
('MS_007',10,2,5),
('MS_008',3,8,2),
('MS_009',5,5,5);


UPDATE Player
SET price=pice*1.2
WHERE competition_venue='Jungler';

DELETE FROM Team 
WHERE team_owner IS NULL;

SELECT * FROM Player
WHERE price BETWEEN 50000000 AND 150000000;

SELECT  match_id,match_time,result FROM Matchh WHERE match_id='MS_007';

SELECT nickname,competition_venue FROM Player WHERE competition_venue='Việt Nam';

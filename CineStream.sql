mysql> CREATE DATABASE CineStream;
Query OK, 1 row affected (0.13 sec)

mysql> USE CineStream;
Database changed
mysql> CREATE TABLE Movies (
    ->     movie_id INT AUTO_INCREMENT PRIMARY KEY,
    ->     title VARCHAR(100) NOT NULL,
    ->     genre VARCHAR(50) NOT NULL,
    ->     release_year INT,
    ->     rental_rate DECIMAL(5,2)
    -> );
Query OK, 0 rows affected (0.11 sec)

mysql> DESC Movies;
+--------------+--------------+------+-----+---------+----------------+
| Field        | Type         | Null | Key | Default | Extra          |
+--------------+--------------+------+-----+---------+----------------+
| movie_id     | int          | NO   | PRI | NULL    | auto_increment |
| title        | varchar(100) | NO   |     | NULL    |                |
| genre        | varchar(50)  | NO   |     | NULL    |                |
| release_year | int          | YES  |     | NULL    |                |
| rental_rate  | decimal(5,2) | YES  |     | NULL    |                |
+--------------+--------------+------+-----+---------+----------------+
5 rows in set (0.05 sec)

mysql> INSERT INTO Movies (movie_id, title, genre, release_year, rental_rate)
    -> VALUES
    -> (1, 'Dangal', 'Sports Drama', 2016, 3.99),
    -> (2, '3 Idiots', 'Comedy Drama', 2009, 3.49),
    -> (3, 'Sholay', 'Action', 1975, 2.99),
    -> (4, 'PK', 'Comedy', 2014, 3.99),
    -> (5, 'Lagaan', 'Sports Drama', 2001, 3.49),
    -> (6, 'Kabir Singh', 'Romance', 2019, 4.49),
    -> (7, 'Bajrangi Bhaijaan', 'Drama', 2015, 4.99),
    -> (8, 'Pathaan', 'Action Thriller', 2023, 5.99),
    -> (9, 'Bhool Bhulaiyaa 2', 'Horror Comedy', 2022, 4.49),
    -> (10, 'Chhichhore', 'Comedy Drama', 2019, 3.99);
Query OK, 10 rows affected (0.02 sec)
Records: 10  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM Movies;
+----------+-------------------+-----------------+--------------+-------------+
| movie_id | title             | genre           | release_year | rental_rate |
+----------+-------------------+-----------------+--------------+-------------+
|        1 | Dangal            | Sports Drama    |         2016 |        3.99 |
|        2 | 3 Idiots          | Comedy Drama    |         2009 |        3.49 |
|        3 | Sholay            | Action          |         1975 |        2.99 |
|        4 | PK                | Comedy          |         2014 |        3.99 |
|        5 | Lagaan            | Sports Drama    |         2001 |        3.49 |
|        6 | Kabir Singh       | Romance         |         2019 |        4.49 |
|        7 | Bajrangi Bhaijaan | Drama           |         2015 |        4.99 |
|        8 | Pathaan           | Action Thriller |         2023 |        5.99 |
|        9 | Bhool Bhulaiyaa 2 | Horror Comedy   |         2022 |        4.49 |
|       10 | Chhichhore        | Comedy Drama    |         2019 |        3.99 |
+----------+-------------------+-----------------+--------------+-------------+
10 rows in set (0.01 sec)

mysql> CREATE TABLE Users (
    ->     user_id INT AUTO_INCREMENT PRIMARY KEY,
    ->     username VARCHAR(50) UNIQUE NOT NULL,
    ->     email VARCHAR(100) UNIQUE NOT NULL,
    ->     join_date DATE,
    ->     status VARCHAR(10)
    -> );
Query OK, 0 rows affected (0.05 sec)

mysql> DESC Users;
+-----------+--------------+------+-----+---------+----------------+
| Field     | Type         | Null | Key | Default | Extra          |
+-----------+--------------+------+-----+---------+----------------+
| user_id   | int          | NO   | PRI | NULL    | auto_increment |
| username  | varchar(50)  | NO   | UNI | NULL    |                |
| email     | varchar(100) | NO   | UNI | NULL    |                |
| join_date | date         | YES  |     | NULL    |                |
| status    | varchar(10)  | YES  |     | NULL    |                |
+-----------+--------------+------+-----+---------+----------------+
5 rows in set (0.01 sec)

mysql> INSERT INTO Users (user_id, username, email, join_date, status)
    -> VALUES
    -> (1, 'rahul01', 'rahul01@gmail.com', '2025-01-15', 'Active'),
    -> (2, 'priya02', 'priya02@gmail.com', '2025-02-10', 'Active'),
    -> (3, 'amit03', 'amit03@gmail.com', '2024-12-20', 'Inactive'),
    -> (4, 'neha04', 'neha04@gmail.com', '2025-03-05', 'Active'),
    -> (5, 'rohan05', 'rohan05@gmail.com', '2025-04-12', 'Inactive'),
    -> (6, 'sneha06', 'sneha06@gmail.com', '2025-05-18', 'Active'),
    -> (7, 'vikas07', 'vikas07@gmail.com', '2024-11-25', 'Inactive'),
    -> (8, 'pooja08', 'pooja08@gmail.com', '2025-06-01', 'Active'),
    -> (9, 'arjun09', 'arjun09@gmail.com', '2025-02-28', 'Active'),
    -> (10, 'kavya10', 'kavya10@gmail.com', '2025-06-10', 'Inactive');
Query OK, 10 rows affected (0.01 sec)
Records: 10  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM Users;
+---------+----------+-------------------+------------+----------+
| user_id | username | email             | join_date  | status   |
+---------+----------+-------------------+------------+----------+
|       1 | rahul01  | rahul01@gmail.com | 2025-01-15 | Active   |
|       2 | priya02  | priya02@gmail.com | 2025-02-10 | Active   |
|       3 | amit03   | amit03@gmail.com  | 2024-12-20 | Inactive |
|       4 | neha04   | neha04@gmail.com  | 2025-03-05 | Active   |
|       5 | rohan05  | rohan05@gmail.com | 2025-04-12 | Inactive |
|       6 | sneha06  | sneha06@gmail.com | 2025-05-18 | Active   |
|       7 | vikas07  | vikas07@gmail.com | 2024-11-25 | Inactive |
|       8 | pooja08  | pooja08@gmail.com | 2025-06-01 | Active   |
|       9 | arjun09  | arjun09@gmail.com | 2025-02-28 | Active   |
|      10 | kavya10  | kavya10@gmail.com | 2025-06-10 | Inactive |
+---------+----------+-------------------+------------+----------+
10 rows in set (0.00 sec)

mysql> CREATE TABLE WatchLog (
    ->     log_id INT AUTO_INCREMENT PRIMARY KEY,
    ->     user_id INT,
    ->     movie_id INT,
    ->     watch_date DATETIME,
    ->     duration_minutes INT,
    ->     FOREIGN KEY (user_id) REFERENCES Users(user_id),
    ->     FOREIGN KEY (movie_id) REFERENCES Movies(movie_id)
    -> );
Query OK, 0 rows affected (0.06 sec)

mysql> DESC WatchLog ;
+------------------+----------+------+-----+---------+----------------+
| Field            | Type     | Null | Key | Default | Extra          |
+------------------+----------+------+-----+---------+----------------+
| log_id           | int      | NO   | PRI | NULL    | auto_increment |
| user_id          | int      | YES  | MUL | NULL    |                |
| movie_id         | int      | YES  | MUL | NULL    |                |
| watch_date       | datetime | YES  |     | NULL    |                |
| duration_minutes | int      | YES  |     | NULL    |                |
+------------------+----------+------+-----+---------+----------------+
5 rows in set (0.00 sec)

mysql> INSERT INTO WatchLog (log_id, user_id, movie_id, watch_date, duration_minutes)
    -> VALUES
    -> (1, 1, 1, '2025-06-01 10:15:00', 145),
    -> (2, 2, 2, '2025-06-02 14:30:00', 160),
    -> (3, 3, 3, '2025-06-03 18:00:00', 180),
    -> (4, 4, 4, '2025-06-04 20:10:00', 140),
    -> (5, 5, 5, '2025-06-05 09:45:00', 155),
    -> (6, 6, 6, '2025-06-06 16:20:00', 172),
    -> (7, 7, 7, '2025-06-07 19:00:00', 163),
    -> (8, 8, 8, '2025-06-08 21:15:00', 146),
    -> (9, 9, 9, '2025-06-09 11:30:00', 143),
    -> (10, 10, 10, '2025-06-10 17:45:00', 149);
Query OK, 10 rows affected (0.01 sec)
Records: 10  Duplicates: 0  Warnings: 0

mysql> SELECT * FROM WatchLog;
+--------+---------+----------+---------------------+------------------+
| log_id | user_id | movie_id | watch_date          | duration_minutes |
+--------+---------+----------+---------------------+------------------+
|      1 |       1 |        1 | 2025-06-01 10:15:00 |              145 |
|      2 |       2 |        2 | 2025-06-02 14:30:00 |              160 |
|      3 |       3 |        3 | 2025-06-03 18:00:00 |              180 |
|      4 |       4 |        4 | 2025-06-04 20:10:00 |              140 |
|      5 |       5 |        5 | 2025-06-05 09:45:00 |              155 |
|      6 |       6 |        6 | 2025-06-06 16:20:00 |              172 |
|      7 |       7 |        7 | 2025-06-07 19:00:00 |              163 |
|      8 |       8 |        8 | 2025-06-08 21:15:00 |              146 |
|      9 |       9 |        9 | 2025-06-09 11:30:00 |              143 |
|     10 |      10 |       10 | 2025-06-10 17:45:00 |              149 |
+--------+---------+----------+---------------------+------------------+
10 rows in set (0.00 sec)

mysql> INSERT INTO Movies (movie_id, title, genre, release_year, rental_rate)
    -> VALUES (11, 'Interstellar', 'Sci-Fi', 2014, 4.99);
Query OK, 1 row affected (0.01 sec)

mysql> SELECT * FROM Movies;
+----------+-------------------+-----------------+--------------+-------------+
| movie_id | title             | genre           | release_year | rental_rate |
+----------+-------------------+-----------------+--------------+-------------+
|        1 | Dangal            | Sports Drama    |         2016 |        3.99 |
|        2 | 3 Idiots          | Comedy Drama    |         2009 |        3.49 |
|        3 | Sholay            | Action          |         1975 |        2.99 |
|        4 | PK                | Comedy          |         2014 |        3.99 |
|        5 | Lagaan            | Sports Drama    |         2001 |        3.49 |
|        6 | Kabir Singh       | Romance         |         2019 |        4.49 |
|        7 | Bajrangi Bhaijaan | Drama           |         2015 |        4.99 |
|        8 | Pathaan           | Action Thriller |         2023 |        5.99 |
|        9 | Bhool Bhulaiyaa 2 | Horror Comedy   |         2022 |        4.49 |
|       10 | Chhichhore        | Comedy Drama    |         2019 |        3.99 |
|       11 | Interstellar      | Sci-Fi          |         2014 |        4.99 |
+----------+-------------------+-----------------+--------------+-------------+
11 rows in set (0.00 sec)

mysql> SELECT *
    -> FROM Users
    -> WHERE join_date > '2025-01-01'
    -> AND status = 'Active';
+---------+----------+-------------------+------------+--------+
| user_id | username | email             | join_date  | status |
+---------+----------+-------------------+------------+--------+
|       1 | rahul01  | rahul01@gmail.com | 2025-01-15 | Active |
|       2 | priya02  | priya02@gmail.com | 2025-02-10 | Active |
|       4 | neha04   | neha04@gmail.com  | 2025-03-05 | Active |
|       6 | sneha06  | sneha06@gmail.com | 2025-05-18 | Active |
|       8 | pooja08  | pooja08@gmail.com | 2025-06-01 | Active |
|       9 | arjun09  | arjun09@gmail.com | 2025-02-28 | Active |
+---------+----------+-------------------+------------+--------+
6 rows in set (0.01 sec)

mysql> UPDATE Users
    -> SET status = 'Active'
    -> WHERE username = 'amit03';
Query OK, 1 row affected (0.01 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> SELECT * FROM Users WHERE username = 'amit03';
+---------+----------+------------------+------------+--------+
| user_id | username | email            | join_date  | status |
+---------+----------+------------------+------------+--------+
|       3 | amit03   | amit03@gmail.com | 2024-12-20 | Active |
+---------+----------+------------------+------------+--------+
1 row in set (0.00 sec)

mysql> DELETE FROM Users
    -> WHERE status = 'Inactive'
    -> AND user_id NOT IN (
    ->     SELECT user_id
    ->     FROM WatchLog
    -> );
Query OK, 0 rows affected (0.01 sec)

mysql> SELECT * FROM Users;
+---------+----------+-------------------+------------+----------+
| user_id | username | email             | join_date  | status   |
+---------+----------+-------------------+------------+----------+
|       1 | rahul01  | rahul01@gmail.com | 2025-01-15 | Active   |
|       2 | priya02  | priya02@gmail.com | 2025-02-10 | Active   |
|       3 | amit03   | amit03@gmail.com  | 2024-12-20 | Active   |
|       4 | neha04   | neha04@gmail.com  | 2025-03-05 | Active   |
|       5 | rohan05  | rohan05@gmail.com | 2025-04-12 | Inactive |
|       6 | sneha06  | sneha06@gmail.com | 2025-05-18 | Active   |
|       7 | vikas07  | vikas07@gmail.com | 2024-11-25 | Inactive |
|       8 | pooja08  | pooja08@gmail.com | 2025-06-01 | Active   |
|       9 | arjun09  | arjun09@gmail.com | 2025-02-28 | Active   |
|      10 | kavya10  | kavya10@gmail.com | 2025-06-10 | Inactive |
+---------+----------+-------------------+------------+----------+
10 rows in set (0.00 sec)

mysql> SELECT
    ->     M.genre AS Genre_Name,
    ->     COUNT(W.log_id) AS Total_Watch_Count
    -> FROM Movies M
    -> INNER JOIN WatchLog W
    -> ON M.movie_id = W.movie_id
    -> GROUP BY M.genre
    -> ORDER BY Total_Watch_Count DESC;
+-----------------+-------------------+
| Genre_Name      | Total_Watch_Count |
+-----------------+-------------------+
| Sports Drama    |                 2 |
| Comedy Drama    |                 2 |
| Action          |                 1 |
| Comedy          |                 1 |
| Romance         |                 1 |
| Drama           |                 1 |
| Action Thriller |                 1 |
| Horror Comedy   |                 1 |
+-----------------+-------------------+
8 rows in set (0.01 sec)

mysql> SELECT
    ->     U.user_id,
    ->     U.username,
    ->     M.title,
    ->     W.watch_date,
    ->     W.duration_minutes
    -> FROM Users U
    -> INNER JOIN WatchLog W
    -> ON U.user_id = W.user_id
    -> INNER JOIN Movies M
    -> ON W.movie_id = M.movie_id;
+---------+----------+-------------------+---------------------+------------------+
| user_id | username | title             | watch_date          | duration_minutes |
+---------+----------+-------------------+---------------------+------------------+
|       3 | amit03   | Sholay            | 2025-06-03 18:00:00 |              180 |
|       9 | arjun09  | Bhool Bhulaiyaa 2 | 2025-06-09 11:30:00 |              143 |
|      10 | kavya10  | Chhichhore        | 2025-06-10 17:45:00 |              149 |
|       4 | neha04   | PK                | 2025-06-04 20:10:00 |              140 |
|       8 | pooja08  | Pathaan           | 2025-06-08 21:15:00 |              146 |
|       2 | priya02  | 3 Idiots          | 2025-06-02 14:30:00 |              160 |
|       1 | rahul01  | Dangal            | 2025-06-01 10:15:00 |              145 |
|       5 | rohan05  | Lagaan            | 2025-06-05 09:45:00 |              155 |
|       6 | sneha06  | Kabir Singh       | 2025-06-06 16:20:00 |              172 |
|       7 | vikas07  | Bajrangi Bhaijaan | 2025-06-07 19:00:00 |              163 |
+---------+----------+-------------------+---------------------+------------------+
10 rows in set (0.00 sec)

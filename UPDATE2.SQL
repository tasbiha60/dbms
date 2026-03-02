
Setting environment for using XAMPP for Windows.
Dell@DESKTOP-ANJ0URC c:\xampp
# mysql -u root -p
Enter password:
Welcome to the MariaDB monitor.  Commands end with ; or \g.
Your MariaDB connection id is 8
Server version: 10.4.32-MariaDB mariadb.org binary distribution

Copyright (c) 2000, 2018, Oracle, MariaDB Corporation Ab and others.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

MariaDB [(none)]> show databases;
+--------------------+
| Database           |
+--------------------+
| information_schema |
| mysql              |
| performance_schema |
| phpmyadmin         |
| test               |
+--------------------+
5 rows in set (0.030 sec)

MariaDB [(none)]> create database UPDATES;
Query OK, 1 row affected (0.002 sec)

MariaDB [(none)]> show databases;
+--------------------+
| Database           |
+--------------------+
| information_schema |
| mysql              |
| performance_schema |
| phpmyadmin         |
| test               |
| updates            |
+--------------------+
6 rows in set (0.001 sec)

MariaDB [(none)]> use UPDATES;
Database changed
MariaDB [UPDATES]> create table LAB_GRADES(
    -> student_id CHAR(4),
    -> name VARCHAR(30),
    -> major CHAR(3),
    -> section CHAR(1),
    -> days_present INT,
    -> project_marks DOUBLE,
    -> cgpa DECIMAL(3,2),
    -> submission_date DATE
    -> );
Query OK, 0 rows affected (0.046 sec)

MariaDB [UPDATES]> show tables;
+-------------------+
| Tables_in_updates |
+-------------------+
| lab_grades        |
+-------------------+
1 row in set (0.001 sec)

MariaDB [UPDATES]> describe LAB_GRADES;
+-----------------+--------------+------+-----+---------+-------+
| Field           | Type         | Null | Key | Default | Extra |
+-----------------+--------------+------+-----+---------+-------+
| student_id      | char(4)      | YES  |     | NULL    |       |
| name            | varchar(30)  | YES  |     | NULL    |       |
| major           | char(3)      | YES  |     | NULL    |       |
| section         | char(1)      | YES  |     | NULL    |       |
| days_present    | int(11)      | YES  |     | NULL    |       |
| project_marks   | double       | YES  |     | NULL    |       |
| cgpa            | decimal(3,2) | YES  |     | NULL    |       |
| submission_date | date         | YES  |     | NULL    |       |
+-----------------+--------------+------+-----+---------+-------+
8 rows in set (0.014 sec)

MariaDB [UPDATES]> insert into LAB_GRADES valuse('s001','Abir','CS','1',10,18.5,3.91,'2018-09-15'),('s019','Naima','CSE','2',12,20,3.7,'2018-08-14'),('s002','Nafis','CSE','1',12,20,3.86,'2018-08-15'),('s003','Tasneem','CS','1',8,18,3.57,'2018-09-18'),('s004','Nahid','ECE','2',7,16.5,3.25,'2018-08-20'),('s005','Arafat','CS','2',11,20,4.0,'2018-09-13'),('s006','Tasneem','CSE','1',12,17.5,3.7,'2018-08-15'),('s007','Muhtadi','ECE','1',10,19,3.67,'2018-09-16'),('s008','Farhana','CSE','2',6,15,2.67,'2018-08-16');
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near 'valuse('s001','Abir','CS','1',10,18.5,3.91,'2018-09-15'),('s019','Naima','CSE...' at line 1
MariaDB [UPDATES]> insert into LAB_GRADES values('s001','Abir','CS','1',10,18.5,3.91,'2018-09-15'),('s019','Naima','CSE','2',12,20,3.7,'2018-08-14'),('s002','Nafis','CSE','1',12,20,3.86,'2018-08-15'),('s003','Tasneem','CS','1',8,18,3.57,'2018-09-18'),('s004','Nahid','ECE','2',7,16.5,3.25,,'2018-08-20'),('s005','Arafat','CS','2',11,20,4.0,'2018-09-13'),('s006','Tasneem','CSE','1',12,17.5,3.7,'2018-08-15'),('s007','Muhtadi','ECE','1',10,19,3.67,'2018-09-16'),('s008','Farhana','CSE','2',6,15,2.67,'2018-08-16');
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near ''2018-08-20'),('s005','Arafat','CS','2',11,20,4.0,'2018-09-13'),('s006','Tasn...' at line 1
MariaDB [UPDATES]> INSERT INTO Lab_grades VALUES ('s001', 'Abir',
    -> 'CS', '1', 10, 18.5, 3.91, '2018-09-15'),('s019','Naima','CSE','2',12,20,3.7,'2018-09-15'),('s002','Nafis','CSE','1',12,20,3.86,'2018-08-15'),('s003','Tasneem','CS','1',8,18,3.57,'2018-09-18'),('s004','Nahid','ECE','2',7,16.5,3.25,'2018-08-20'),('s005','Arafat','CS','2',11,20,4.0,'2018-09-13'),('s006','Tasneem','CSE','1',12,17.5,3.7,'2018-08-15'),('s007','Muhtadi','ECE','1',10,19,3.67,'2018-09-16'),('s008','Farhana','CSE','2',6,15,2.67,'2018-08-16');
Query OK, 9 rows affected (0.081 sec)
Records: 9  Duplicates: 0  Warnings: 0

MariaDB [UPDATES]> SELECT * FROM LAB_GRADES;
+------------+---------+-------+---------+--------------+---------------+------+-----------------+
| student_id | name    | major | section | days_present | project_marks | cgpa | submission_date |
+------------+---------+-------+---------+--------------+---------------+------+-----------------+
| s001       | Abir    | CS    | 1       |           10 |          18.5 | 3.91 | 2018-09-15      |
| s019       | Naima   | CSE   | 2       |           12 |            20 | 3.70 | 2018-09-15      |
| s002       | Nafis   | CSE   | 1       |           12 |            20 | 3.86 | 2018-08-15      |
| s003       | Tasneem | CS    | 1       |            8 |            18 | 3.57 | 2018-09-18      |
| s004       | Nahid   | ECE   | 2       |            7 |          16.5 | 3.25 | 2018-08-20      |
| s005       | Arafat  | CS    | 2       |           11 |            20 | 4.00 | 2018-09-13      |
| s006       | Tasneem | CSE   | 1       |           12 |          17.5 | 3.70 | 2018-08-15      |
| s007       | Muhtadi | ECE   | 1       |           10 |            19 | 3.67 | 2018-09-16      |
| s008       | Farhana | CSE   | 2       |            6 |            15 | 2.67 | 2018-08-16      |
+------------+---------+-------+---------+--------------+---------------+------+-----------------+
9 rows in set (0.001 sec)

MariaDB [UPDATES]> ALTER TABLE LAB_GRADES ADD PROJECT_TITLE CHAR(10);
Query OK, 0 rows affected (0.044 sec)
Records: 0  Duplicates: 0  Warnings: 0

MariaDB [UPDATES]> ALTER TABLE LAB_GRADES MODIFY PROJECT_TITLE VARCHAR(50);
Query OK, 9 rows affected (0.088 sec)
Records: 9  Duplicates: 0  Warnings: 0

MariaDB [UPDATES]> ALTER TABLE LAB_GRADES MODIFY COLUMN PROJECT_TITLE VARCHAR(50);
Query OK, 0 rows affected (0.005 sec)
Records: 0  Duplicates: 0  Warnings: 0

MariaDB [UPDATES]> UPDATE LAB_GRADES SET MAJOR='CSE', WHERE NAME='ARAFAT';
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near 'WHERE NAME='ARAFAT'' at line 1
MariaDB [UPDATES]> UPDATE LAB_GRADES SET MAJOR='CSE' WHERE NAME='ARAFAT';
Query OK, 1 row affected (0.005 sec)
Rows matched: 1  Changed: 1  Warnings: 0

MariaDB [UPDATES]> UPDATE LAB_GRADES SET NAME='Naheed', PROJECT_MARKS=16 WHERE STUDENT_ID='s004';
Query OK, 1 row affected (0.006 sec)
Rows matched: 1  Changed: 1  Warnings: 0

MariaDB [UPDATES]> DELETE FROM LAB_GRADES WHERE NAME='Naima';
Query OK, 1 row affected (0.005 sec)

MariaDB [UPDATES]> SELECT * FROM LAB_GRADES;
+------------+---------+-------+---------+--------------+---------------+------+-----------------+---------------+
| student_id | name    | major | section | days_present | project_marks | cgpa | submission_date | PROJECT_TITLE |
+------------+---------+-------+---------+--------------+---------------+------+-----------------+---------------+
| s001       | Abir    | CS    | 1       |           10 |          18.5 | 3.91 | 2018-09-15      | NULL          |
| s002       | Nafis   | CSE   | 1       |           12 |            20 | 3.86 | 2018-08-15      | NULL          |
| s003       | Tasneem | CS    | 1       |            8 |            18 | 3.57 | 2018-09-18      | NULL          |
| s004       | Naheed  | ECE   | 2       |            7 |            16 | 3.25 | 2018-08-20      | NULL          |
| s005       | Arafat  | CSE   | 2       |           11 |            20 | 4.00 | 2018-09-13      | NULL          |
| s006       | Tasneem | CSE   | 1       |           12 |          17.5 | 3.70 | 2018-08-15      | NULL          |
| s007       | Muhtadi | ECE   | 1       |           10 |            19 | 3.67 | 2018-09-16      | NULL          |
| s008       | Farhana | CSE   | 2       |            6 |            15 | 2.67 | 2018-08-16      | NULL          |
+------------+---------+-------+---------+--------------+---------------+------+-----------------+---------------+
8 rows in set (0.001 sec)

MariaDB [UPDATES]> SELECT STUDENT_ID,NAME,PROJRCT_MARKS FROM LAB_GRADES;
ERROR 1054 (42S22): Unknown column 'PROJRCT_MARKS' in 'field list'
MariaDB [UPDATES]> SELECT STUDENT_ID,NAME,PROJECT_MARKS FROM LAB_GRADES;
+------------+---------+---------------+
| STUDENT_ID | NAME    | PROJECT_MARKS |
+------------+---------+---------------+
| s001       | Abir    |          18.5 |
| s002       | Nafis   |            20 |
| s003       | Tasneem |            18 |
| s004       | Naheed  |            16 |
| s005       | Arafat  |            20 |
| s006       | Tasneem |          17.5 |
| s007       | Muhtadi |            19 |
| s008       | Farhana |            15 |
+------------+---------+---------------+
8 rows in set (0.000 sec)

MariaDB [UPDATES]> SELECT NAME,PROJECT_MARKS+DAYS_PRESENT*5/12 AS TOTAL_MARKS FROM LAB_GRADES;
+---------+--------------+
| NAME    | TOTAL_MARKS  |
+---------+--------------+
| Abir    | 22.666666666 |
| Nafis   |           25 |
| Tasneem | 21.333333333 |
| Naheed  | 18.916666666 |
| Arafat  | 24.583333333 |
| Tasneem |         22.5 |
| Muhtadi | 23.166666666 |
| Farhana |         17.5 |
+---------+--------------+
8 rows in set (0.001 sec)

MariaDB [UPDATES]> SELECT UPPER(NAME),LOWER(NAME) FROM LAB_GRADES;
+-------------+-------------+
| UPPER(NAME) | LOWER(NAME) |
+-------------+-------------+
| ABIR        | abir        |
| NAFIS       | nafis       |
| TASNEEM     | tasneem     |
| NAHEED      | naheed      |
| ARAFAT      | arafat      |
| TASNEEM     | tasneem     |
| MUHTADI     | muhtadi     |
| FARHANA     | farhana     |
+-------------+-------------+
8 rows in set (0.001 sec)

MariaDB [UPDATES]> SELECT MAJOR FROM LAB_GRADES;
+-------+
| MAJOR |
+-------+
| CS    |
| CSE   |
| CS    |
| ECE   |
| CSE   |
| CSE   |
| ECE   |
| CSE   |
+-------+
8 rows in set (0.000 sec)

MariaDB [UPDATES]> SELECT DISTINCT MAJOR FROM LAB_GRADES;
+-------+
| MAJOR |
+-------+
| CS    |
| CSE   |
| ECE   |
+-------+
3 rows in set (0.001 sec)

MariaDB [UPDATES]> SELECT * FROM LAB_GRADES ORDER BY NAME;
+------------+---------+-------+---------+--------------+---------------+------+-----------------+---------------+
| student_id | name    | major | section | days_present | project_marks | cgpa | submission_date | PROJECT_TITLE |
+------------+---------+-------+---------+--------------+---------------+------+-----------------+---------------+
| s001       | Abir    | CS    | 1       |           10 |          18.5 | 3.91 | 2018-09-15      | NULL          |
| s005       | Arafat  | CSE   | 2       |           11 |            20 | 4.00 | 2018-09-13      | NULL          |
| s008       | Farhana | CSE   | 2       |            6 |            15 | 2.67 | 2018-08-16      | NULL          |
| s007       | Muhtadi | ECE   | 1       |           10 |            19 | 3.67 | 2018-09-16      | NULL          |
| s002       | Nafis   | CSE   | 1       |           12 |            20 | 3.86 | 2018-08-15      | NULL          |
| s004       | Naheed  | ECE   | 2       |            7 |            16 | 3.25 | 2018-08-20      | NULL          |
| s003       | Tasneem | CS    | 1       |            8 |            18 | 3.57 | 2018-09-18      | NULL          |
| s006       | Tasneem | CSE   | 1       |           12 |          17.5 | 3.70 | 2018-08-15      | NULL          |
+------------+---------+-------+---------+--------------+---------------+------+-----------------+---------------+
8 rows in set (0.001 sec)

MariaDB [UPDATES]> SELECT  * FROM LAB_GRADES ORDER BY NAME DESC,SUBMISSION_DATE ASC;
+------------+---------+-------+---------+--------------+---------------+------+-----------------+---------------+
| student_id | name    | major | section | days_present | project_marks | cgpa | submission_date | PROJECT_TITLE |
+------------+---------+-------+---------+--------------+---------------+------+-----------------+---------------+
| s006       | Tasneem | CSE   | 1       |           12 |          17.5 | 3.70 | 2018-08-15      | NULL          |
| s003       | Tasneem | CS    | 1       |            8 |            18 | 3.57 | 2018-09-18      | NULL          |
| s004       | Naheed  | ECE   | 2       |            7 |            16 | 3.25 | 2018-08-20      | NULL          |
| s002       | Nafis   | CSE   | 1       |           12 |            20 | 3.86 | 2018-08-15      | NULL          |
| s007       | Muhtadi | ECE   | 1       |           10 |            19 | 3.67 | 2018-09-16      | NULL          |
| s008       | Farhana | CSE   | 2       |            6 |            15 | 2.67 | 2018-08-16      | NULL          |
| s005       | Arafat  | CSE   | 2       |           11 |            20 | 4.00 | 2018-09-13      | NULL          |
| s001       | Abir    | CS    | 1       |           10 |          18.5 | 3.91 | 2018-09-15      | NULL          |
+------------+---------+-------+---------+--------------+---------------+------+-----------------+---------------+
8 rows in set (0.000 sec)

MariaDB [UPDATES]> SELECT NAME ,DAYS_PRESENT,PROJECT_MARKS FROM LAB_GRADES WHERE PROJECT_MARKS>17;
+---------+--------------+---------------+
| NAME    | DAYS_PRESENT | PROJECT_MARKS |
+---------+--------------+---------------+
| Abir    |           10 |          18.5 |
| Nafis   |           12 |            20 |
| Tasneem |            8 |            18 |
| Arafat  |           11 |            20 |
| Tasneem |           12 |          17.5 |
| Muhtadi |           10 |            19 |
+---------+--------------+---------------+
6 rows in set (0.001 sec)

MariaDB [UPDATES]> SELECT NAME , PROJECT_MARKS FROM LAB_GRADES WHERE MAJOR='CSE';
+---------+---------------+
| NAME    | PROJECT_MARKS |
+---------+---------------+
| Nafis   |            20 |
| Arafat  |            20 |
| Tasneem |          17.5 |
| Farhana |            15 |
+---------+---------------+
4 rows in set (0.000 sec)

MariaDB [UPDATES]> SELECT NAME,PROJECT_MARKS FROM LAB_GRADES WHERE PROJECT_MARKS BETWEEN 17&19;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MariaDB server version for the right syntax to use near '' at line 1
MariaDB [UPDATES]> SELECT NAME,PROJECT_MARKS FROM LAB_GRADES WHERE PROJECT_MARKS BETWEEN 17 AND 19;
+---------+---------------+
| NAME    | PROJECT_MARKS |
+---------+---------------+
| Abir    |          18.5 |
| Tasneem |            18 |
| Tasneem |          17.5 |
| Muhtadi |            19 |
+---------+---------------+
4 rows in set (0.001 sec)

MariaDB [UPDATES]> SELECT * FROM LAB_GRADES WHERE MAJOR IN('CS','CSE');
+------------+---------+-------+---------+--------------+---------------+------+-----------------+---------------+
| student_id | name    | major | section | days_present | project_marks | cgpa | submission_date | PROJECT_TITLE |
+------------+---------+-------+---------+--------------+---------------+------+-----------------+---------------+
| s001       | Abir    | CS    | 1       |           10 |          18.5 | 3.91 | 2018-09-15      | NULL          |
| s002       | Nafis   | CSE   | 1       |           12 |            20 | 3.86 | 2018-08-15      | NULL          |
| s003       | Tasneem | CS    | 1       |            8 |            18 | 3.57 | 2018-09-18      | NULL          |
| s005       | Arafat  | CSE   | 2       |           11 |            20 | 4.00 | 2018-09-13      | NULL          |
| s006       | Tasneem | CSE   | 1       |           12 |          17.5 | 3.70 | 2018-08-15      | NULL          |
| s008       | Farhana | CSE   | 2       |            6 |            15 | 2.67 | 2018-08-16      | NULL          |
+------------+---------+-------+---------+--------------+---------------+------+-----------------+---------------+
6 rows in set (0.001 sec)

MariaDB [UPDATES]> SELECT*FROM LAB_GRADES WHERE PROJECT_MARKS>18 AND SUBMISSION_DATE BETWEEN '2018-08-01' AND '2018-08-31';
+------------+-------+-------+---------+--------------+---------------+------+-----------------+---------------+
| student_id | name  | major | section | days_present | project_marks | cgpa | submission_date | PROJECT_TITLE |
+------------+-------+-------+---------+--------------+---------------+------+-----------------+---------------+
| s002       | Nafis | CSE   | 1       |           12 |            20 | 3.86 | 2018-08-15      | NULL          |
+------------+-------+-------+---------+--------------+---------------+------+-----------------+---------------+
1 row in set (0.001 sec)

MariaDB [UPDATES]> SELECT * FROM LAB_GRADES WHERE NAME LIKE 'A%';
+------------+--------+-------+---------+--------------+---------------+------+-----------------+---------------+
| student_id | name   | major | section | days_present | project_marks | cgpa | submission_date | PROJECT_TITLE |
+------------+--------+-------+---------+--------------+---------------+------+-----------------+---------------+
| s001       | Abir   | CS    | 1       |           10 |          18.5 | 3.91 | 2018-09-15      | NULL          |
| s005       | Arafat | CSE   | 2       |           11 |            20 | 4.00 | 2018-09-13      | NULL          |
+------------+--------+-------+---------+--------------+---------------+------+-----------------+---------------+
2 rows in set (0.001 sec)

MariaDB [UPDATES]> SELECT * FROM LAB_GRADES WHERE NAME LIKE '%A%A%';
+------------+---------+-------+---------+--------------+---------------+------+-----------------+---------------+
| student_id | name    | major | section | days_present | project_marks | cgpa | submission_date | PROJECT_TITLE |
+------------+---------+-------+---------+--------------+---------------+------+-----------------+---------------+
| s005       | Arafat  | CSE   | 2       |           11 |            20 | 4.00 | 2018-09-13      | NULL          |
| s008       | Farhana | CSE   | 2       |            6 |            15 | 2.67 | 2018-08-16      | NULL          |
+------------+---------+-------+---------+--------------+---------------+------+-----------------+---------------+
2 rows in set (0.000 sec)

MariaDB [UPDATES]> SELECT * FROM LAB_GRADES WHERE NAME LIKE'A___';
+------------+------+-------+---------+--------------+---------------+------+-----------------+---------------+
| student_id | name | major | section | days_present | project_marks | cgpa | submission_date | PROJECT_TITLE |
+------------+------+-------+---------+--------------+---------------+------+-----------------+---------------+
| s001       | Abir | CS    | 1       |           10 |          18.5 | 3.91 | 2018-09-15      | NULL          |
+------------+------+-------+---------+--------------+---------------+------+-----------------+---------------+
1 row in set (0.001 sec)

MariaDB [UPDATES]>

CREATE DATABASE photo_sharing;
use photo_sharing;

 CREATE TABLE users(
  id INT PRIMARY KEY AUTO_INCREMENT,
  username VARCHAR(255) NOT NULL,
  email VARCHAR(255) NOT NULL
 );
 
 
 CREATE TABLE photos(
id INT PRIMARY KEY AUTO_INCREMENT,
url VARCHAR(255) NOT NULL,
user_id INT,
FOREIGN KEY (user_id) REFERENCES users(id)
 );
 
 
 CREATE TABLE comments(
  Id INT PRIMARY KEY AUTO_INCREMENT,
  text VARCHAR(255) NOT NULL,
  user_id INT,
  photo_id INT,
  FOREIGN KEY (user_id) REFERENCES users(id),
  FOREIGN KEY (photo_id) REFERENCES photos(id)
 );
 

 -- Insert Fake Data
INSERT INTO photos(url, user_id)
VALUES
 ('photo1.jpg', 1),
  ('photo2.jpg', 1),
  ('photo3.jpg', 2),
  ('photo4.jpg', 3);
  ('photo5.jpg', 4);
  ('photo6.jpg', 2);
  ('photo7.jpg', 1);


INSERT INTO comments(text, user_id, photo_id)
VALUES
 ('Great photo!', 2, 1)
 ('Awesome!', 1, 2),
 ('I love this place',4 , 1),
 ('What nice sport', 3, 2),
 ('Nature is ours', 1, 7),
 ('cute baby', 3, 5),
 ('Love it!', 4, 1),

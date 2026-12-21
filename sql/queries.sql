-- Crée deux tables :
CREATE TABLE couriers(id INT AUTO_INCREMENT PRIMARY KEY ,
 name VARCHAR(50) NOT NULL UNIQUE, 
 phone VARCHAR(20) NOT NULL , 
 vehicle_type ENUM('car' , 'motorcycle') NOT NULL,
 description TEXT NOT NULL);

CREATE TABLE deliveries(id INT AUTO_INCREMENT PRIMARY KEY ,
order_reference VARCHAR(50) NOT NULL ,
description TEXT NOT NULL,
amount DECIMAL(8,3) NOT NULL CHECK (amount > 0), 
status ENUM('pending' ,'delivered') NOT NULL  DEFAULT 'pending',
delivery_date DATE NOT NULL ,
courier_id INT NOT NULL ,
FOREIGN KEY (courier_id) REFERENCES couriers(id))
CREATE TABLE guest (
    id_guest INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(150) NOT NULL,
    cpf VARCHAR(20),
    telephone VARCHAR(30),
    email VARCHAR(150),
    birth_date DATE
);

CREATE TABLE employee (
    id_employee INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(150) NOT NULL,
    position VARCHAR(100)
);

CREATE TABLE booking (
    id_booking INT PRIMARY KEY AUTO_INCREMENT,
    id_guest INT NOT NULL,
    data_reserva DATETIME NOT NULL,
    status VARCHAR(50),
    FOREIGN KEY (id_guest) REFERENCES guest(id_guest)
);

CREATE TABLE bedroom (
    id_bedroom INT PRIMARY KEY AUTO_INCREMENT,
    type VARCHAR(100),
    status VARCHAR(50)
);

CREATE TABLE bed (
    id_bed INT PRIMARY KEY AUTO_INCREMENT,
    id_bedroom INT NOT NULL,
    identification VARCHAR(50),
    status VARCHAR(50),
    FOREIGN KEY (id_bedroom) REFERENCES bedroom(id_bedroom)
);

CREATE TABLE bed_booking (
    id_bed_booking INT PRIMARY KEY AUTO_INCREMENT,
    id_bed INT NOT NULL,
    id_booking INT NOT NULL,
    diary_value DECIMAL(10,2),
    number_of_nights INT,
    FOREIGN KEY (id_bed) REFERENCES bed(id_bed),
    FOREIGN KEY (id_booking) REFERENCES booking(id_booking)
);

CREATE TABLE services (
    id_service INT PRIMARY KEY AUTO_INCREMENT,
    description VARCHAR(200),
    value DECIMAL(10,2)
);

CREATE TABLE consume_service (
    id_consume_service INT PRIMARY KEY AUTO_INCREMENT,
    id_booking INT NOT NULL,
    id_service INT NOT NULL,
    quantity INT,
    total_value DECIMAL(10,2),
    FOREIGN KEY (id_booking) REFERENCES booking(id_booking),
    FOREIGN KEY (id_service) REFERENCES services(id_service)
);

CREATE TABLE checkin (
    id_checkin INT PRIMARY KEY AUTO_INCREMENT,
    id_employee INT NOT NULL,
    id_booking INT NOT NULL,
    date_time_checkin DATETIME NOT NULL,
    FOREIGN KEY (id_employee) REFERENCES employee(id_employee),
    FOREIGN KEY (id_booking) REFERENCES booking(id_booking)
);

CREATE TABLE checkout (
    id_checkout INT PRIMARY KEY AUTO_INCREMENT,
    id_employee INT NOT NULL,
    id_booking INT NOT NULL,
    date_time_checkout DATETIME NOT NULL,
    FOREIGN KEY (id_employee) REFERENCES employee(id_employee),
    FOREIGN KEY (id_booking) REFERENCES booking(id_booking)
);

CREATE TABLE payment (
    id_payment INT PRIMARY KEY AUTO_INCREMENT,
    id_booking INT NOT NULL,
    total_value DECIMAL(10,2) NOT NULL,
    method VARCHAR(50),
    payment_date DATETIME NOT NULL,
    FOREIGN KEY (id_booking) REFERENCES booking(id_booking)
);
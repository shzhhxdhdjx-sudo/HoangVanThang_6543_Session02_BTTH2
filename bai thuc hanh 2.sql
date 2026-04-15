CREATE TABLE Persons (
    personId INT NOT NULL,
    lastName VARCHAR(255) NOT NULL,
    firstName VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE,
    address VARCHAR(255),
    city VARCHAR(255),
    PRIMARY KEY (personId)
);

CREATE TABLE hobbies (
    id INT,
    name VARCHAR(100),
    personId INT,
    PRIMARY KEY (id),
    CHECK (LENGTH(name) > 4),
    FOREIGN KEY (personId) REFERENCES Persons(personId)
);

ALTER TABLE Persons
ADD phone VARCHAR(20);
ALTER TABLE Persons
DROP COLUMN city;
ALTER TABLE Persons
ADD phone VARCHAR(20) NOT NULL;

-- CREATE TABLES
CREATE TABLE tblSpecies (
    SpeciesID TEXT(5) NOT NULL,
    SpeciesType TEXT(20) NOT NULL,
    SpeciesGroup TEXT(15),
    Lifestyle TEXT(15),
    ConservationStatus TEXT(25),
    PRIMARY KEY (SpeciesID)
);

CREATE TABLE tblDiet (
    DietID TEXT(5) NOT NULL,
    DietType TEXT(15),
    NumberOfFeedsPerDay INTEGER,
    PRIMARY KEY (DietID)
);

CREATE TABLE tblKeeper (
    KeeperID TEXT(5) NOT NULL,
    KeeperName TEXT(20) NOT NULL,
    KeeperDoB TEXT(10),
    KeeperRank TEXT(10),
    PRIMARY KEY (KeeperID)
);

CREATE TABLE tblEnclosure (
    EnclosureID TEXT(5) NOT NULL,
    EnclosureType TEXT(15),
    EnclosureLocation TEXT(10),
    PRIMARY KEY (EnclosureID)
);

CREATE TABLE tblAnimal (
    AnimalID TEXT(5) NOT NULL,
    AnimalName TEXT(20) NOT NULL,
    Gender TEXT(1),
    YearOfArrival INTEGER,
    SpeciesID TEXT(5),
    DietID TEXT(5),
    KeeperID TEXT(5),
    EnclosureID TEXT(5),
    PRIMARY KEY (AnimalID)
);

-- INSERT INTO tblSpecies
INSERT INTO tblSpecies VALUES ('S3', 'Gorilla', 'Mammal', 'Troop', 'Threatened');
INSERT INTO tblSpecies VALUES ('S4', 'Orang-utan', 'Mammal', 'Solitary', 'Critically Endangered');
INSERT INTO tblSpecies VALUES ('S6', 'Rhinoceros', 'Mammal', 'Solitary', 'Critically Endangered');
INSERT INTO tblSpecies VALUES ('S7', 'Crocodile', 'Reptile', 'Social', 'Vulnerable');
INSERT INTO tblSpecies VALUES ('S8', 'Elephant', 'Mammal', 'Herd', 'Threatened');
INSERT INTO tblSpecies VALUES ('S9', 'Armadillo', 'Mammal', 'Solitary', 'Endangered');
INSERT INTO tblSpecies VALUES ('S10', 'Giant Tortoise', 'Reptile', 'Herd', 'Vulnerable');
INSERT INTO tblSpecies VALUES ('S11', 'Lion', 'Mammal', 'Pride', 'Vulnerable');
INSERT INTO tblSpecies VALUES ('S12', 'Raccoon', 'Mammal', 'Solitary', 'Least Concern');
INSERT INTO tblSpecies VALUES ('S13', 'Leopard', 'Mammal', 'Solitary', 'Threatened');
INSERT INTO tblSpecies VALUES ('S14', 'Chinchilla', 'Mammal', 'Solitary', 'Endangered');
INSERT INTO tblSpecies VALUES ('S15', 'Tamarin', 'Mammal', 'Troop', 'Critically Endangered');
INSERT INTO tblSpecies VALUES ('S16', 'Penguin', 'Bird', 'Group', 'Threatened');
INSERT INTO tblSpecies VALUES ('S17', 'Sea Turtle', 'Reptile', 'Solitary', 'Endangered');
INSERT INTO tblSpecies VALUES ('S18', 'Sloth', 'Mammal', 'Solitary', 'Endangered');
INSERT INTO tblSpecies VALUES ('S19', 'Kakapo', 'Bird', 'Solitary', 'Endangered');
INSERT INTO tblSpecies VALUES ('S20', 'Hippopotamus', 'Mammal', 'Herd', 'Vulnerable');

-- INSERT INTO tblDiet
INSERT INTO tblDiet VALUES ('D1', 'Omnivore', 6);
INSERT INTO tblDiet VALUES ('D2', 'Herbivore', 6);
INSERT INTO tblDiet VALUES ('D3', 'Carnivore', 4);

-- INSERT INTO tblKeeper
INSERT INTO tblKeeper VALUES ('K1', 'Dave', '1964-06-18', 'Senior');
INSERT INTO tblKeeper VALUES ('K2', 'Kayden', '1985-01-21', 'Junior');
INSERT INTO tblKeeper VALUES ('K3', 'Suki', '1998-08-09', 'Standard');
INSERT INTO tblKeeper VALUES ('K4', 'Temi', '2000-04-16', 'Senior');

-- INSERT INTO tblEnclosure
INSERT INTO tblEnclosure VALUES ('E1', 'Moat', 'North');
INSERT INTO tblEnclosure VALUES ('E2', 'Glass', 'North');
INSERT INTO tblEnclosure VALUES ('E3', 'Fence', 'South');
INSERT INTO tblEnclosure VALUES ('E4', 'Walled', 'South');
INSERT INTO tblEnclosure VALUES ('E5', 'Pen', 'South');

-- INSERT INTO tblAnimal
INSERT INTO tblAnimal VALUES ('A3', 'Geoffrey', 'M', 2018, 'S3', 'D1', 'K1', 'E2');
INSERT INTO tblAnimal VALUES ('A4', 'Oliver', 'M', 2011, 'S4', 'D1', 'K1', 'E1');
INSERT INTO tblAnimal VALUES ('A6', 'Roger', 'M', 2000, 'S6', 'D2', 'K2', 'E3');
INSERT INTO tblAnimal VALUES ('A7', 'Clive', 'M', 2013, 'S7', 'D3', 'K2', 'E3');
INSERT INTO tblAnimal VALUES ('A8', 'Eddie', 'M', 2016, 'S8', 'D2', 'K2', 'E4');
INSERT INTO tblAnimal VALUES ('A9', 'Arnie', 'M', 2012, 'S9', 'D1', 'K2', 'E5');
INSERT INTO tblAnimal VALUES ('A10', 'Gavin', 'M', 2015, 'S10', 'D2', 'K2', 'E5');
INSERT INTO tblAnimal VALUES ('A11', 'Lucy', 'F', 2011, 'S11', 'D3', 'K3', 'E4');
INSERT INTO tblAnimal VALUES ('A12', 'Robbie', 'M', 2017, 'S12', 'D1', 'K3', 'E5');
INSERT INTO tblAnimal VALUES ('A13', 'Laura', 'F', 2018, 'S13', 'D3', 'K3', 'E3');
INSERT INTO tblAnimal VALUES ('A14', 'Casey', 'F', 2013, 'S14', 'D2', 'K3', 'E5');
INSERT INTO tblAnimal VALUES ('A15', 'Trevor', 'M', 2000, 'S15', 'D1', 'K3', 'E3');
INSERT INTO tblAnimal VALUES ('A16', 'Polly', 'F', 2017, 'S16', 'D1', 'K4', 'E2');
INSERT INTO tblAnimal VALUES ('A17', 'Sarah', 'F', 2015, 'S17', 'D1', 'K4', 'E2');
INSERT INTO tblAnimal VALUES ('A18', 'Stan', 'M', 2018, 'S18', 'D1', 'K4', 'E3');
INSERT INTO tblAnimal VALUES ('A19', 'Kara', 'F', 2001, 'S19', 'D2', 'K4', 'E4');
INSERT INTO tblAnimal VALUES ('A20', 'Henry', 'M', 2003, 'S20', 'D2', 'K4', 'E3');
INSERT INTO tblAnimal VALUES ('A22', 'Eliza', 'F', 2003, 'S8', 'D2', 'K2', 'E4');
INSERT INTO tblAnimal VALUES ('A23', 'George', 'M', 2000, 'S3', 'D1', 'K1', 'E2');
INSERT INTO tblAnimal VALUES ('A24', 'Carlos', 'M', 2017, 'S7', 'D3', 'K2', 'E3');
INSERT INTO tblAnimal VALUES ('A25', 'Lenie', 'F', 2015, 'S11', 'D3', 'K3', 'E4');
INSERT INTO tblAnimal VALUES ('A26', 'Roberta', 'F', 2018, 'S12', 'D1', 'K3', 'E5');
INSERT INTO tblAnimal VALUES ('A27', 'Peter', 'M', 2001, 'S16', 'D1', 'K4', 'E2');
INSERT INTO tblAnimal VALUES ('A28', 'Percy', 'M', 2003, 'S16', 'D1', 'K4', 'E2');
INSERT INTO tblAnimal VALUES ('A29', 'Petal', 'F', 2003, 'S16', 'D1', 'K4', 'E2');
INSERT INTO tblAnimal VALUES ('A30', 'Sammie', 'F', 2013, 'S18', 'D1', 'K4', 'E3');
INSERT INTO tblAnimal VALUES ('A31', 'Lionel', 'M', 2016, 'S11', 'D3', 'K3', 'E4');
INSERT INTO tblAnimal VALUES ('A32', 'Gertrude', 'F', 2012, 'S3', 'D1', 'K1', 'E2');
INSERT INTO tblAnimal VALUES ('A33', 'Olive', 'F', 2015, 'S4', 'D1', 'K1', 'E1');
INSERT INTO tblAnimal VALUES ('A34', 'Ossie', 'M', 2011, 'S4', 'D1', 'K1', 'E1');
INSERT INTO tblAnimal VALUES ('A35', 'Lena', 'F', 2017, 'S13', 'D3', 'K3', 'E3');
INSERT INTO tblAnimal VALUES ('A36', 'Rommy', 'F', 2018, 'S6', 'D2', 'K2', 'E3');
INSERT INTO tblAnimal VALUES ('A37', 'Tulisa', 'F', 2013, 'S15', 'D1', 'K3', 'E3');
INSERT INTO tblAnimal VALUES ('A38', 'Chrissie', 'F', 2000, 'S7', 'D3', 'K2', 'E3');
INSERT INTO tblAnimal VALUES ('A39', 'Elsie', 'F', 2017, 'S8', 'D2', 'K2', 'E4');
INSERT INTO tblAnimal VALUES ('A40', 'Colin', 'M', 2015, 'S7', 'D3', 'K2', 'E3');
INSERT INTO tblAnimal VALUES ('A41', 'Hattie', 'F', 2018, 'S20', 'D2', 'K4', 'E3');
INSERT INTO tblAnimal VALUES ('A42', 'Robbie', 'M', 2017, 'S6', 'D2', 'K2', 'E3');
INSERT INTO tblAnimal VALUES ('A43', 'Luna', 'F', 2018, 'S11', 'D3', 'K3', 'E4');
INSERT INTO tblAnimal VALUES ('A44', 'Rebbi', 'M', 2013, 'S12', 'D1', 'K3', 'E5');
INSERT INTO tblAnimal VALUES ('A45', 'Penni', 'F', 2000, 'S16', 'D1', 'K4', 'E2');
INSERT INTO tblAnimal VALUES ('A46', 'Emmie', 'F', 2000, 'S8', 'D2', 'K2', 'E4');
INSERT INTO tblAnimal VALUES ('A47', 'Lope', 'M', 2017, 'S13', 'D3', 'K3', 'E3');
INSERT INTO tblAnimal VALUES ('A48', 'Cressida', 'F', 2015, 'S14', 'D2', 'K3', 'E5');
INSERT INTO tblAnimal VALUES ('A49', 'Tommy', 'M', 2018, 'S15', 'D1', 'K3', 'E3');
INSERT INTO tblAnimal VALUES ('A50', 'Gareth', 'M', 2017, 'S3', 'D1', 'K1', 'E2');

-- QUERY 1
SELECT '=== QUERY 1: Alphabetical list of keepers ===' AS '';
SELECT KeeperID, KeeperName, KeeperRank FROM tblKeeper ORDER BY KeeperName;

-- QUERY 2
SELECT '=== QUERY 2: Number of animals per enclosure type ===' AS '';
SELECT tblEnclosure.EnclosureType, COUNT(tblAnimal.AnimalID) AS NumberOfAnimals
FROM tblEnclosure INNER JOIN tblAnimal ON tblEnclosure.EnclosureID = tblAnimal.EnclosureID
GROUP BY tblEnclosure.EnclosureType;

-- QUERY 3
SELECT '=== QUERY 3: Senior keepers ===' AS '';
SELECT KeeperName, KeeperDoB FROM tblKeeper WHERE KeeperRank = 'Senior';

-- QUERY 4
SELECT '=== QUERY 4: Species with more than 3 feeds per day ===' AS '';
SELECT tblSpecies.SpeciesType, tblDiet.NumberOfFeedsPerDay
FROM tblAnimal 
INNER JOIN tblSpecies ON tblAnimal.SpeciesID = tblSpecies.SpeciesID
INNER JOIN tblDiet ON tblAnimal.DietID = tblDiet.DietID
GROUP BY tblSpecies.SpeciesType, tblDiet.NumberOfFeedsPerDay
HAVING tblDiet.NumberOfFeedsPerDay > 3;

-- QUERY 5
SELECT '=== QUERY 5: Omnivores who are critically endangered ===' AS '';
SELECT tblAnimal.AnimalID, tblAnimal.YearOfArrival, tblAnimal.SpeciesID, tblAnimal.KeeperID
FROM tblAnimal 
INNER JOIN tblSpecies ON tblAnimal.SpeciesID = tblSpecies.SpeciesID
INNER JOIN tblDiet ON tblAnimal.DietID = tblDiet.DietID
WHERE tblDiet.DietType = 'Omnivore' AND tblSpecies.ConservationStatus = 'Critically Endangered';

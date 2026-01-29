-- Stwp : 01
-- ***************************
-- Doel: Maak een nieuwe database aan Rollercoaster
-- Versie       Datum          Auteur           Omschrijving
-- ******       *****         *******           ************
-- 01         04-12-2025     Ahmet Ihsan         Database met de hoogste achtbanen van Europa
-- ********************************************************************

-- Verwijder de database
DROP DATABASE IF EXISTS Rollercoaster;

-- Maak de database aan
CREATE DATABASE Rollercoaster
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

-- Gebruik de database Rollercoaster
USE Rollercoaster;


-- Stwp : 02
-- ***************************
-- Doel: Maak een nieuwe tabel aan Rollercoaster
-- Versie       Datum          Auteur           Omschrijving
-- ******       *****         *******           ************
-- 01         04-12-2025     Ahmet Ihsan         Tabel met hoogste achtbanen van Europa
-- ********************************************************************

-- Maak de tabel Rollercoaster aan
-- Stwp : 01
-- ***************************
-- Doel: Maak een nieuwe database aan Rollercoaster
-- Versie       Datum          Auteur           Omschrijving
-- ******       *****         *******           ************
-- 01         04-12-2025     Ahmet Ihsan         Database met de hoogste achtbanen van Europa
-- ********************************************************************

-- Verwijder de database
DROP DATABASE IF EXISTS Rollercoaster;

-- Maak de database aan
CREATE DATABASE Rollercoaster
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;

-- Gebruik de database Rollercoaster
USE Rollercoaster;


-- Stwp : 02
-- ***************************
-- Doel: Maak een nieuwe tabel aan Rollercoaster
-- Versie       Datum          Auteur           Omschrijving
-- ******       *****         *******           ************
-- 01         04-12-2025     Ahmet Ihsan         Tabel met hoogste achtbanen van Europa
-- ********************************************************************

-- Maak de tabel Rollercoaster aan
CREATE TABLE Rollercoaster (
    Id SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Primary Key of the ROLLERCOASTER table',
    Rollercoaster VARCHAR(50) NOT NULL COMMENT 'Name of the rollercoaster',
    Amusementpark VARCHAR(50) NOT NULL COMMENT 'Name of the amusement park',
 
    Country VARCHAR(50) NOT NULL COMMENT 'Country where the rollercoaster is located',
    Topspeed DECIMAL(5,2) NOT NULL COMMENT 'Top speed in km/h (optional)',
    Height DECIMAL(5,2) NOT NULL COMMENT 'Height in meters',
    YearOfConstruction DATETIME  NOT NULL COMMENT 'Year opened (optional)',

    CONSTRAINT PK_Rollercoaster_Id PRIMARY KEY (Id)
) ENGINE=InnoDB;

INSERT INTO Rollercoaster
(Rollercoaster, Amusementpark, Country, Topspeed, Height, YearOfConstruction)
VALUES
('Red Force', 'Ferrari Land', 'Spanje', 112, 180, '2017-08-08'),
('Hyperion', 'Energylandia', 'Polen', 77, 142, '2018-09-05'),
('Silver Star', 'Europa-Park', 'Duitsland', 73, 130, '2002-02-04'),
('Shambhala', 'PortAventura Park', 'Spanje', 76, 134,'2012-12-11'),
('Fury 325 (EU equiv demo)', 'Demo Park', 'Nederland', 90, 153, '2025-03-07');







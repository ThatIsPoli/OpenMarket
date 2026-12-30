-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Creato il: Mag 27, 2026 alle 11:37
-- Versione del server: 10.4.32-MariaDB
-- Versione PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `progetto`
--
CREATE DATABASE IF NOT EXISTS `progetto` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `progetto`;

-- --------------------------------------------------------

--
-- Struttura della tabella `categoria`
--

CREATE TABLE `categoria` (
  `ID` int(11) NOT NULL,
  `nome` varchar(15) NOT NULL,
  `descrizione` varchar(50) NOT NULL,
  `percentuale_sconto` decimal(3,2) NOT NULL
) ;

--
-- Dump dei dati per la tabella `categoria`
--

INSERT INTO `categoria` (`ID`, `nome`, `descrizione`, `percentuale_sconto`) VALUES
(1, 'Standard', 'Cliente base, nessuno sconto applicato', 1.00),
(2, 'Premium', 'Cliente premium, sconto del 10% su ogni ordine', 0.90),
(3, 'VIP', 'Cliente VIP, sconto del 20% su ogni ordine', 0.80);

-- --------------------------------------------------------

--
-- Struttura della tabella `cliente`
--

CREATE TABLE `cliente` (
  `ID_utente` int(11) NOT NULL,
  `ID_categoria` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dump dei dati per la tabella `cliente`
--

INSERT INTO `cliente` (`ID_utente`, `ID_categoria`) VALUES
(2, 1),
(4, 1),
(7, 1),
(8, 1),
(10, 1),
(12, 1),
(15, 1),
(1, 2),
(5, 2),
(9, 2),
(3, 3),
(14, 3);

-- --------------------------------------------------------

--
-- Struttura della tabella `offerta`
--

CREATE TABLE `offerta` (
  `partita_IVA` varchar(50) NOT NULL,
  `ID_prodotto` int(11) NOT NULL,
  `prezzo` decimal(8,2) NOT NULL CHECK (`prezzo` > 0),
  `giacenza` int(11) NOT NULL
) ;

--
-- Dump dei dati per la tabella `offerta`
--

INSERT INTO `offerta` (`partita_IVA`, `ID_prodotto`, `prezzo`, `giacenza`) VALUES
('01234567890', 1, 899.00, 30),
('01234567890', 2, 749.00, 25),
('01234567890', 3, 199.00, 50),
('01234567890', 4, 129.00, 40),
('01234567890', 16, 349.00, 15),
('01234567890', 17, 89.00, 60),
('03322114455', 3, 189.00, 15),
('03322114455', 5, 74.00, 12),
('03322114455', 6, 55.00, 20),
('03322114455', 27, 8.00, 100),
('03322114455', 28, 12.00, 80),
('03322114455', 29, 18.00, 60),
('05544332211', 11, 39.00, 40),
('05544332211', 12, 59.00, 25),
('05544332211', 13, 45.00, 30),
('05544332211', 23, 249.00, 10),
('05544332211', 24, 22.00, 55),
('05544332211', 31, 12.00, 200),
('05544332211', 32, 3.50, 300),
('07788996655', 14, 18.00, 100),
('07788996655', 15, 25.00, 80),
('07788996655', 25, 16.00, 90),
('07788996655', 26, 35.00, 70),
('07788996655', 30, 29.00, 50),
('07788996655', 31, 19.00, 40),
('09876543210', 5, 79.00, 20),
('09876543210', 6, 59.00, 35),
('09876543210', 7, 89.00, 18),
('09876543210', 8, 39.00, 50),
('09876543210', 9, 99.00, 22),
('09876543210', 10, 49.00, 30),
('09876543210', 18, 499.00, 8),
('09876543210', 19, 34.00, 45);

-- --------------------------------------------------------

--
-- Struttura della tabella `ordine`
--

CREATE TABLE `ordine` (
  `ID_ordine` int(11) NOT NULL,
  `ID_cliente` int(11) NOT NULL,
  `data_ora_creazione` datetime NOT NULL DEFAULT current_timestamp(),
  `via` varchar(40) NOT NULL,
  `numero_civico` int(5) NOT NULL,
  `citta` varchar(25) NOT NULL,
  `provincia` char(2) NOT NULL,
  `paese` varchar(25) NOT NULL,
  `stato_pagamento` varchar(20) NOT NULL,
  `stato_evasione` varchar(20) NOT NULL
) ;

--
-- Dump dei dati per la tabella `ordine`
--

INSERT INTO `ordine` (`ID_ordine`, `ID_cliente`, `data_ora_creazione`, `via`, `numero_civico`, `citta`, `provincia`, `paese`, `stato_pagamento`, `stato_evasione`) VALUES
(1, 1, '2024-09-10 10:23:00', 'Via Garibaldi', 12, 'Milano', 'MI', 'Italia', 'pagato', 'consegnato'),
(2, 2, '2024-09-15 14:05:00', 'Via Roma', 8, 'Torino', 'TO', 'Italia', 'pagato', 'consegnato'),
(3, 3, '2024-10-01 09:30:00', 'Corso Italia', 45, 'Roma', 'RM', 'Italia', 'pagato', 'consegnato'),
(4, 4, '2024-10-12 16:45:00', 'Via Verdi', 3, 'Firenze', 'FI', 'Italia', 'pagato', 'spedito'),
(5, 5, '2024-10-20 11:00:00', 'Via Manzoni', 19, 'Bologna', 'BO', 'Italia', 'pagato', 'in_preparazione'),
(6, 7, '2024-11-01 08:15:00', 'Via Dante', 7, 'Venezia', 'VE', 'Italia', 'pagato', 'consegnato'),
(7, 9, '2024-11-05 13:30:00', 'Via Leopardi', 22, 'Napoli', 'NA', 'Italia', 'pagato', 'spedito'),
(8, 14, '2024-11-10 17:00:00', 'Via della Pace', 5, 'Bergamo', 'BG', 'Italia', 'pagato', 'consegnato'),
(9, 1, '2024-11-15 09:45:00', 'Via Garibaldi', 12, 'Milano', 'MI', 'Italia', 'da_pagare', 'in_attesa'),
(10, 3, '2024-11-20 14:20:00', 'Corso Italia', 45, 'Roma', 'RM', 'Italia', 'pagato', 'in_preparazione'),
(11, 12, '2024-11-22 10:10:00', 'Via Colombo', 33, 'Genova', 'GE', 'Italia', 'pagato', 'consegnato'),
(12, 15, '2024-11-25 15:55:00', 'Via Foscolo', 11, 'Padova', 'PD', 'Italia', 'rimborsato', 'annullato');

-- --------------------------------------------------------

--
-- Struttura della tabella `prodotto`
--

CREATE TABLE `prodotto` (
  `ID` int(11) NOT NULL,
  `nome` varchar(30) NOT NULL,
  `categoria_merce` varchar(40) NOT NULL,
  `descrizione` varchar(255) NOT NULL,
  `peso_grammi` decimal(8,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dump dei dati per la tabella `prodotto`
--

INSERT INTO `prodotto` (`ID`, `nome`, `categoria_merce`, `descrizione`, `peso_grammi`) VALUES
(1, 'iPhone 15', 'Elettronica', 'Smartphone Apple 128GB colore nero', 174.00),
(2, 'Samsung Galaxy S24', 'Elettronica', 'Smartphone Samsung 256GB colore bianco', 167.00),
(3, 'Auricolari Sony', 'Elettronica', 'Cuffie wireless con cancellazione del rumore', 85.00),
(4, 'Tastiera Logitech', 'Elettronica', 'Tastiera meccanica wireless compatta', 810.00),
(5, 'Zaino da trekking', 'Sport', 'Zaino impermeabile 40L per escursioni', 950.00),
(6, 'Scarpe da running', 'Sport', 'Scarpe ammortizzate per corsa su strada', 310.00),
(7, 'Racchetta da tennis', 'Sport', 'Racchetta in fibra di carbonio 300g', 300.00),
(8, 'Felpa con cappuccio', 'Abbigliamento', 'Felpa unisex in cotone biologico taglia M', 450.00),
(9, 'Giacca invernale', 'Abbigliamento', 'Giacca impermeabile imbottita taglia L', 800.00),
(10, 'Jeans slim fit', 'Abbigliamento', 'Jeans in denim elasticizzato taglia 32', 600.00),
(11, 'Padella antiaderente', 'Casa', 'Padella in alluminio 28cm con manico ergonomico', 680.00),
(12, 'Set coltelli', 'Casa', 'Set 6 coltelli da cucina in acciaio inox', 900.00),
(13, 'Lampada da tavolo', 'Casa', 'Lampada LED dimmerabile con base in legno', 420.00),
(14, 'Romanzo - Dune', 'Libri', 'Edizione italiana del romanzo di Frank Herbert', 320.00),
(15, 'Libro di ricette', 'Libri', 'Cucina italiana: 200 ricette tradizionali', 540.00),
(16, 'Monitor LG 27\"', 'Elettronica', 'Monitor 4K IPS 27 pollici con porta USB-C', 3800.00),
(17, 'SSD Samsung 1TB', 'Elettronica', 'Unità SSD NVMe 1TB velocità 3500MB/s', 100.00),
(18, 'Tapis roulant pieghevole', 'Sport', 'Tapis roulant elettrico con 12 programmi', 25000.00),
(19, 'Guantoni da boxe', 'Sport', 'Guantoni in pelle sintetica 12oz rossi', 400.00),
(20, 'T-shirt tecnica', 'Abbigliamento', 'Maglia sportiva traspirante a manica corta taglia M', 150.00),
(21, 'Cappello invernale', 'Abbigliamento', 'Berretto in lana merino taglia unica', 120.00),
(22, 'Aspirapolvere robot', 'Casa', 'Robot aspirapolvere con mappatura laser', 3200.00),
(23, 'Cuscini decorativi', 'Casa', 'Set 2 cuscini in velluto 45x45cm colore grigio', 600.00),
(24, 'Il nome della rosa', 'Libri', 'Edizione italiana del romanzo di Umberto Eco', 380.00),
(25, 'Clean Code', 'Libri', 'Guida alla scrittura di codice pulito, R. Martin', 450.00),
(26, 'Guanti da giardinaggio', 'Giardino', 'Guanti resistenti alle spine taglia M', 120.00),
(27, 'Annaffiatoio 10L', 'Giardino', 'Annaffiatoio in plastica riciclata con beccuccio', 450.00),
(28, 'Vaso terracotta 30cm', 'Giardino', 'Vaso in terracotta artigianale diametro 30cm', 800.00),
(29, 'Monopoly Classic', 'Giochi', 'Gioco da tavolo edizione italiana', 650.00),
(30, 'Puzzle 1000 pezzi', 'Giochi', 'Puzzle panorama delle Dolomiti 70x50cm', 400.00),
(31, 'Olio EVO 750ml', 'Alimentari', 'Olio extravergine di oliva DOP Sicilia', 900.00),
(32, 'Pasta artigianale 500g', 'Alimentari', 'Spaghetti trafilati al bronzo grano duro', 500.00);

-- --------------------------------------------------------

--
-- Struttura della tabella `rigaordine`
--

CREATE TABLE `rigaordine` (
  `ID_ordine` int(11) NOT NULL,
  `partita_IVA` varchar(50) NOT NULL,
  `ID_prodotto` int(11) NOT NULL,
  `quantita` int(11) NOT NULL CHECK (`quantita` > 0)
) ;

--
-- Dump dei dati per la tabella `rigaordine`
--

INSERT INTO `rigaordine` (`ID_ordine`, `partita_IVA`, `ID_prodotto`, `quantita`) VALUES
(1, '01234567890', 1, 1),
(1, '01234567890', 3, 2),
(2, '07788996655', 14, 1),
(2, '07788996655', 25, 1),
(2, '07788996655', 26, 1),
(3, '03322114455', 27, 3),
(3, '09876543210', 6, 2),
(3, '09876543210', 7, 1),
(4, '05544332211', 11, 1),
(4, '05544332211', 12, 1),
(4, '05544332211', 31, 2),
(5, '01234567890', 16, 1),
(5, '01234567890', 17, 2),
(6, '07788996655', 30, 1),
(6, '07788996655', 31, 2),
(7, '09876543210', 8, 1),
(7, '09876543210', 9, 1),
(7, '09876543210', 10, 2),
(8, '01234567890', 2, 1),
(8, '01234567890', 4, 1),
(8, '05544332211', 23, 1),
(8, '07788996655', 26, 1),
(9, '09876543210', 18, 1),
(10, '03322114455', 29, 3),
(10, '05544332211', 13, 2),
(10, '05544332211', 24, 4),
(11, '05544332211', 24, 1),
(11, '05544332211', 31, 3),
(11, '05544332211', 32, 5),
(12, '09876543210', 5, 1),
(12, '09876543210', 19, 1);

-- --------------------------------------------------------

--
-- Struttura stand-in per le viste `totale_ordine`
-- (Vedi sotto per la vista effettiva)
--
CREATE TABLE `totale_ordine` (
`ID_ordine` int(11)
,`ID_cliente` int(11)
,`totale` decimal(43,4)
,`stato_pagamento` varchar(20)
,`stato_evasione` varchar(20)
);

-- --------------------------------------------------------

--
-- Struttura della tabella `utente`
--

CREATE TABLE `utente` (
  `ID` int(11) NOT NULL,
  `nome` varchar(20) NOT NULL,
  `cognome` varchar(30) NOT NULL,
  `email` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `telefono` varchar(10) DEFAULT NULL,
  `data_registrazione` date NOT NULL DEFAULT curdate()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dump dei dati per la tabella `utente`
--

INSERT INTO `utente` (`ID`, `nome`, `cognome`, `email`, `password`, `telefono`, `data_registrazione`) VALUES
(1, 'Marco', 'Rossi', 'marco.rossi@email.it', 'hashed_pw_1', '3201234567', '2022-03-15'),
(2, 'Laura', 'Bianchi', 'laura.bianchi@email.it', 'hashed_pw_2', '3357654321', '2022-07-22'),
(3, 'Giorgio', 'Ferrari', 'giorgio.ferrari@email.it', 'hashed_pw_3', NULL, '2025-09-01'),
(4, 'Anna', 'Colombo', 'anna.colombo@email.it', 'hashed_pw_4', '3481122334', '2023-04-05'),
(5, 'Luca', 'Marino', 'luca.marino@email.it', 'hashed_pw_5', '3669988776', '2023-06-18'),
(6, 'Sofia', 'Ricci', 'sofia.ricci@email.it', 'hashed_pw_6', NULL, '2023-09-30'),
(7, 'Davide', 'Conti', 'davide.conti@email.it', 'hashed_pw_7', '3921234567', '2025-09-13'),
(8, 'Elena', 'Gallo', 'elena.gallo@email.it', 'hashed_pw_8', '3774433221', '2024-02-28'),
(9, 'Roberto', 'Esposito', 'roberto.esposito@email.it', 'hashed_pw_9', '3555544433', '2024-05-03'),
(10, 'Chiara', 'Barbieri', 'chiara.barbieri@email.it', 'hashed_pw_10', NULL, '2024-08-19'),
(11, 'Matteo', 'Ferretti', 'matteo.ferretti@email.it', 'hashed_pw_11', '3401234567', '2024-09-01'),
(12, 'Giulia', 'Moretti', 'giulia.moretti@email.it', 'hashed_pw_12', NULL, '2024-09-15'),
(13, 'Francesco', 'Romano', 'francesco.romano@email.it', 'hashed_pw_13', '3281234567', '2026-05-15'),
(14, 'Valentina', 'Costa', 'valentina.costa@email.it', 'hashed_pw_14', '3456789012', '2024-10-22'),
(15, 'Alessandro', 'Fontana', 'alessandro.fontana@email.it', 'hashed_pw_15', NULL, '2024-11-08');

-- --------------------------------------------------------

--
-- Struttura della tabella `venditore`
--

CREATE TABLE `venditore` (
  `partita_IVA` varchar(50) NOT NULL,
  `ID_utente` int(11) NOT NULL,
  `ragione_sociale` varchar(50) NOT NULL,
  `via` varchar(40) NOT NULL,
  `numero_civico` int(5) NOT NULL,
  `citta` varchar(25) NOT NULL,
  `provincia` char(2) NOT NULL,
  `paese` varchar(25) NOT NULL
) ;

--
-- Dump dei dati per la tabella `venditore`
--

INSERT INTO `venditore` (`partita_IVA`, `ID_utente`, `ragione_sociale`, `via`, `numero_civico`, `citta`, `provincia`, `paese`) VALUES
('01234567890', 1, 'Rossi Tech S.r.l.', 'Via Garibaldi', 12, 'Milano', 'MI', 'Italia'),
('03322114455', 13, 'Romano Outdoor', 'Viale della Repubblica', 67, 'Bergamo', 'BG', 'Italia'),
('05544332211', 6, 'Ricci Casa e Cucina', 'Via Manzoni', 8, 'Napoli', 'NA', 'Italia'),
('07788996655', 11, 'Ferretti Libri S.n.c.', 'Via Dante', 23, 'Torino', 'TO', 'Italia'),
('09876543210', 3, 'Ferrari Sport di G.Ferrari', 'Corso Italia', 45, 'Roma', 'RM', 'Italia');

-- --------------------------------------------------------

--
-- Struttura per vista `totale_ordine`
--
DROP TABLE IF EXISTS `totale_ordine`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `totale_ordine`  AS SELECT `o`.`ID_ordine` AS `ID_ordine`, `c`.`ID_utente` AS `ID_cliente`, sum(`r`.`quantita` * `of`.`prezzo`) * `cat`.`percentuale_sconto` AS `totale`, `o`.`stato_pagamento` AS `stato_pagamento`, `o`.`stato_evasione` AS `stato_evasione` FROM ((((`ordine` `o` join `rigaordine` `r`) join `offerta` `of`) join `cliente` `c`) join `categoria` `cat`) WHERE `o`.`ID_ordine` = `r`.`ID_ordine` AND `r`.`partita_IVA` = `of`.`partita_IVA` AND `r`.`ID_prodotto` = `of`.`ID_prodotto` AND `o`.`ID_cliente` = `c`.`ID_utente` AND `c`.`ID_categoria` = `cat`.`ID` GROUP BY `o`.`ID_ordine` ;

--
-- Indici per le tabelle scaricate
--

--
-- Indici per le tabelle `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`ID`);

--
-- Indici per le tabelle `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`ID_utente`),
  ADD KEY `ID_categoria` (`ID_categoria`);

--
-- Indici per le tabelle `offerta`
--
ALTER TABLE `offerta`
  ADD PRIMARY KEY (`partita_IVA`,`ID_prodotto`),
  ADD KEY `ID_prodotto` (`ID_prodotto`);

--
-- Indici per le tabelle `ordine`
--
ALTER TABLE `ordine`
  ADD PRIMARY KEY (`ID_ordine`),
  ADD KEY `ID_cliente` (`ID_cliente`);

--
-- Indici per le tabelle `prodotto`
--
ALTER TABLE `prodotto`
  ADD PRIMARY KEY (`ID`);

--
-- Indici per le tabelle `rigaordine`
--
ALTER TABLE `rigaordine`
  ADD PRIMARY KEY (`ID_ordine`,`partita_IVA`,`ID_prodotto`),
  ADD KEY `rigaordine_ibfk_2` (`partita_IVA`,`ID_prodotto`);

--
-- Indici per le tabelle `utente`
--
ALTER TABLE `utente`
  ADD PRIMARY KEY (`ID`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indici per le tabelle `venditore`
--
ALTER TABLE `venditore`
  ADD PRIMARY KEY (`partita_IVA`),
  ADD UNIQUE KEY `ID_utente` (`ID_utente`);

--
-- AUTO_INCREMENT per le tabelle scaricate
--

--
-- AUTO_INCREMENT per la tabella `categoria`
--
ALTER TABLE `categoria`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la tabella `ordine`
--
ALTER TABLE `ordine`
  MODIFY `ID_ordine` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT per la tabella `prodotto`
--
ALTER TABLE `prodotto`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT per la tabella `utente`
--
ALTER TABLE `utente`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Limiti per le tabelle scaricate
--

--
-- Limiti per la tabella `cliente`
--
ALTER TABLE `cliente`
  ADD CONSTRAINT `cliente_ibfk_1` FOREIGN KEY (`ID_categoria`) REFERENCES `categoria` (`ID`),
  ADD CONSTRAINT `cliente_ibfk_2` FOREIGN KEY (`ID_utente`) REFERENCES `utente` (`ID`),
  ADD CONSTRAINT `cliente_ibfk_3` FOREIGN KEY (`ID_utente`) REFERENCES `utente` (`ID`);

--
-- Limiti per la tabella `offerta`
--
ALTER TABLE `offerta`
  ADD CONSTRAINT `offerta_ibfk_1` FOREIGN KEY (`partita_IVA`) REFERENCES `venditore` (`partita_IVA`) ON UPDATE CASCADE,
  ADD CONSTRAINT `offerta_ibfk_2` FOREIGN KEY (`ID_prodotto`) REFERENCES `prodotto` (`ID`);

--
-- Limiti per la tabella `ordine`
--
ALTER TABLE `ordine`
  ADD CONSTRAINT `ordine_ibfk_1` FOREIGN KEY (`ID_cliente`) REFERENCES `cliente` (`ID_utente`);

--
-- Limiti per la tabella `rigaordine`
--
ALTER TABLE `rigaordine`
  ADD CONSTRAINT `rigaordine_ibfk_1` FOREIGN KEY (`ID_ordine`) REFERENCES `ordine` (`ID_ordine`),
  ADD CONSTRAINT `rigaordine_ibfk_2` FOREIGN KEY (`partita_IVA`,`ID_prodotto`) REFERENCES `offerta` (`partita_IVA`, `ID_prodotto`) ON UPDATE CASCADE;

--
-- Limiti per la tabella `venditore`
--
ALTER TABLE `venditore`
  ADD CONSTRAINT `venditore_ibfk_1` FOREIGN KEY (`ID_utente`) REFERENCES `utente` (`ID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

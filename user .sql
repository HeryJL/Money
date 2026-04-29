-- phpMyAdmin SQL Dump
-- version 4.9.2
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le :  sam. 30 sep. 2023 à 16:09
-- Version du serveur :  10.4.11-MariaDB
-- Version de PHP :  7.2.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données :  `user`
--

-- --------------------------------------------------------

--
-- Structure de la table `article`
--

CREATE TABLE `article` (
  `id` int(11) NOT NULL,
  `prodname` varchar(25) NOT NULL,
  `prix` int(11) NOT NULL,
  `id_prod` int(11) NOT NULL,
  `nb` int(11) NOT NULL,
  `type` varchar(25) NOT NULL,
  `image` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `article`
--

INSERT INTO `article` (`id`, `prodname`, `prix`, `id_prod`, `nb`, `type`, `image`) VALUES
(40, 'Spider-Man', 450, 0, 3, 'Jeux', 'SMM.jpg'),
(41, 'Spider-Man Remasterised', 400, 0, 8, 'Jeux', 'SP.jpg'),
(42, 'Call of Duty MW II ', 700, 0, 6, 'Type', 'CODMW.jpg'),
(43, 'Age of Empire III', 250, 0, 3, 'Jeux', 'AOE.jpg'),
(44, 'Assassins  Creed ', 450, 0, 5, 'Jeux', 'ACO.jpg'),
(45, 'Efootball', 420, 0, 4, 'Jeux', 'image (1).jpg'),
(46, 'Iphone 12', 1200, 0, 3, 'Smartphone', 'image (6).jpg'),
(47, 'PS5', 750, 0, 3, 'Console', 'image (5).jpg'),
(48, 'Xbox X', 750, 0, 5, 'Console', 'Xbox.jpg'),
(49, 'Mannette Xbox Hallo Editi', 100, 0, 3, 'Manette', 'MannXHallo.jpg'),
(50, 'Manette PS5', 100, 0, 4, 'Type', 'Man3.jpg'),
(51, 'God of war', 375, 0, 2, 'Jeux', 'GOW.jpg');

-- --------------------------------------------------------

--
-- Structure de la table `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `client` varchar(50) NOT NULL,
  `id_prod` int(11) NOT NULL,
  `article` varchar(50) NOT NULL,
  `nb` int(11) NOT NULL,
  `date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `cart`
--

INSERT INTO `cart` (`id`, `client`, `id_prod`, `article`, `nb`, `date`) VALUES
(105, 'hery', 35, 'FIFA 23', 0, '2023-09-23 07:37:42'),
(106, 'hery', 36, 'Forza Horizon 5', 0, '2023-09-23 07:37:42'),
(107, 'hery', 36, 'Forza Horizon 5', 0, '2023-09-23 07:57:56'),
(108, 'hery', 36, 'Forza Horizon 5', 0, '2023-09-23 07:58:15'),
(109, 'hery', 35, 'FIFA 23', 0, '2023-09-23 08:06:40'),
(110, 'hery', 36, 'Forza Horizon 5', 0, '2023-09-23 08:06:40'),
(111, 'hery', 35, 'FIFA 23', 0, '2023-09-23 08:06:58'),
(112, 'hery', 36, 'Forza Horizon 5', 0, '2023-09-23 08:06:58'),
(113, 'hery', 36, 'Forza Horizon 5', 0, '2023-09-23 08:07:05'),
(114, 'hery', 36, 'Forza Horizon 5', 0, '2023-09-23 08:08:04'),
(115, 'hery', 38, 'Horizon Forbiden West', 0, '2023-09-23 10:43:28'),
(116, 'hery', 41, 'Spider-Man Remasterised', 0, '2023-09-23 12:13:41'),
(117, 'hery', 42, 'Call of Duty MW II ', 0, '2023-09-23 12:13:41');

-- --------------------------------------------------------

--
-- Structure de la table `commande`
--

CREATE TABLE `commande` (
  `id` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `article` varchar(50) NOT NULL,
  `total` int(11) NOT NULL,
  `date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Structure de la table `compte`
--

CREATE TABLE `compte` (
  `id` int(11) NOT NULL,
  `name` varchar(25) NOT NULL,
  `numero` int(11) NOT NULL,
  `pass` varchar(25) NOT NULL,
  `sold` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `compte`
--

INSERT INTO `compte` (`id`, `name`, `numero`, `pass`, `sold`) VALUES
(1, 'hery', 123459, '123', 36435),
(2, 'sedera', 123456, 'dera', 3800),
(3, 'fetra', 336326630, '159', 0);

-- --------------------------------------------------------

--
-- Structure de la table `facture`
--

CREATE TABLE `facture` (
  `id` int(11) NOT NULL,
  `nom` varchar(25) NOT NULL,
  `montant` int(11) NOT NULL,
  `nbr` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Structure de la table `liste`
--

CREATE TABLE `liste` (
  `id` int(11) NOT NULL,
  `name` varchar(25) NOT NULL,
  `password` varchar(25) NOT NULL,
  `mail` varchar(255) NOT NULL,
  `date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `liste`
--

INSERT INTO `liste` (`id`, `name`, `password`, `mail`, `date`) VALUES
(1, 'hery', '123', 'hery@gmail.com', '0000-00-00'),
(28, 'mota', '123', 'mota@gmail.com', '0000-00-00'),
(29, 'sedera', 'dera', 'sedera@gmail.com', '0000-00-00'),
(30, 'Mirado', 'qwerty', 'rado@gmail.com', '0000-00-00'),
(39, 'avosoa', 'avosoa', 'avosoa@gmail.com', '1963-12-15'),
(40, 'mamitiana', 'qwerty', 'mamitiana@gmail.com', '2003-03-08'),
(42, 'Avotra', '15121610', 'avotriniainadinah@gmail.com', '2002-12-15'),
(43, 'tiana', '456', 'mota@gmail.com', '1972-08-15');

-- --------------------------------------------------------

--
-- Structure de la table `message`
--

CREATE TABLE `message` (
  `id_m` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `msg` text NOT NULL,
  `date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Structure de la table `transaction`
--

CREATE TABLE `transaction` (
  `id` int(11) NOT NULL,
  `name` varchar(25) NOT NULL,
  `trans` varchar(25) NOT NULL,
  `montant` int(11) NOT NULL,
  `date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `transaction`
--

INSERT INTO `transaction` (`id`, `name`, `trans`, `montant`, `date`) VALUES
(1, 'sedera', 'Transfert', -100, '2023-09-23 00:00:46'),
(2, 'sedera', 'Transfert', -120, '2023-09-23 00:02:37'),
(3, 'sedera', 'Transfert', -100, '2023-09-23 00:04:55'),
(4, 'sedera', 'Transfert', -100, '2023-09-23 00:06:09'),
(5, 'sedera', 'Transfert', -100, '2023-09-23 00:07:52'),
(6, 'sedera', 'Transfert', -100, '2023-09-23 00:08:28'),
(7, 'sedera', 'Recharge', 400, '2023-09-23 00:29:57'),
(8, 'hery', 'Recharge', 2000, '2023-09-23 07:54:31'),
(9, 'hery', 'Recharge', 2000, '2023-09-23 10:35:29'),
(10, 'hery', 'Transfert', -2000, '2023-09-23 10:35:56'),
(11, 'hery', 'Transfert', -500, '2023-09-23 10:37:24'),
(12, 'hery', 'Recharge', 5000, '2023-09-23 11:36:29'),
(13, 'hery', 'Recharge', 2000, '2023-09-23 11:44:06'),
(14, 'fetra', 'Recharge', 5000, '2023-09-23 12:12:10'),
(15, 'fetra', 'Transfert', -10000, '2023-09-23 12:12:41'),
(16, 'fetra', 'Recharge', 15000, '2023-09-23 12:17:47'),
(17, 'fetra', 'Transfert', -20000, '2023-09-23 12:36:17'),
(18, 'fetra', 'Recharge', 10000, '2023-09-23 12:37:13'),
(19, 'fetra', 'Transfert', -20000, '2023-09-23 12:37:42'),
(20, 'fetra', 'Transfert', -2147483648, '2023-09-23 12:39:02'),
(21, 'fetra', 'Transfert', -1000, '2023-09-23 12:41:10');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `article`
--
ALTER TABLE `article`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `cart`
--
ALTER TABLE `cart`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `commande`
--
ALTER TABLE `commande`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `compte`
--
ALTER TABLE `compte`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `facture`
--
ALTER TABLE `facture`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `liste`
--
ALTER TABLE `liste`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `message`
--
ALTER TABLE `message`
  ADD PRIMARY KEY (`id_m`);

--
-- Index pour la table `transaction`
--
ALTER TABLE `transaction`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `article`
--
ALTER TABLE `article`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT pour la table `cart`
--
ALTER TABLE `cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=118;

--
-- AUTO_INCREMENT pour la table `commande`
--
ALTER TABLE `commande`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `compte`
--
ALTER TABLE `compte`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `facture`
--
ALTER TABLE `facture`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `liste`
--
ALTER TABLE `liste`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT pour la table `message`
--
ALTER TABLE `message`
  MODIFY `id_m` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT pour la table `transaction`
--
ALTER TABLE `transaction`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

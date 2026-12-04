-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : localhost
-- Généré le : ven. 04 déc. 2026 à 10:23
-- Version du serveur : 8.4.9
-- Version de PHP : 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `biblio26`
--

-- --------------------------------------------------------

--
-- Structure de la table `auteur`
--

CREATE TABLE `auteur` (
  `createdAt` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updatedAt` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  `deletedAt` datetime(6) DEFAULT NULL,
  `id` int NOT NULL,
  `prenom` varchar(20) COLLATE utf8mb4_general_ci NOT NULL,
  `nom` varchar(20) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `auteur`
--

INSERT INTO `auteur` (`createdAt`, `updatedAt`, `deletedAt`, `id`, `prenom`, `nom`) VALUES
('2026-08-19 16:15:16.000000', '2026-08-20 16:15:16.000000', NULL, 1, 'Albert', 'Camus'),
('2026-08-19 16:17:02.000000', '2026-08-20 16:17:02.000000', NULL, 2, 'Victor', 'Hugo'),
('2026-08-18 16:17:36.000000', '2026-08-20 16:17:36.000000', NULL, 3, 'Jose', 'Rodrigues'),
('2026-08-18 16:18:20.000000', '2026-08-19 16:18:20.000000', NULL, 6, 'Sam', 'Holland'),
('2026-08-17 16:18:20.000000', '2026-08-19 16:18:20.000000', NULL, 7, 'David', 'Foenkinos');

-- --------------------------------------------------------

--
-- Structure de la table `favori`
--

CREATE TABLE `favori` (
  `id` int NOT NULL,
  `createdAt` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `userId` int DEFAULT NULL,
  `bookId` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `favori`
--

INSERT INTO `favori` (`id`, `createdAt`, `userId`, `bookId`) VALUES
(1, '2026-08-20 20:40:35.921990', 34, 2),
(5, '2026-08-20 23:00:53.538202', 34, 5);

-- --------------------------------------------------------

--
-- Structure de la table `livre`
--

CREATE TABLE `livre` (
  `createdAt` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  `updatedAt` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  `deletedAt` datetime(6) DEFAULT NULL,
  `id` int NOT NULL,
  `titre` varchar(30) COLLATE utf8mb4_general_ci NOT NULL,
  `editeur` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `annee` int NOT NULL,
  `image` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `description` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `auteurId` int DEFAULT NULL,
  `userId` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `livre`
--

INSERT INTO `livre` (`createdAt`, `updatedAt`, `deletedAt`, `id`, `titre`, `editeur`, `annee`, `image`, `description`, `auteurId`, `userId`) VALUES
('2026-08-19 16:13:01.000000', '2026-08-21 12:00:45.014003', NULL, 1, 'L\'etranger', 'Gallimard', 1942, 'https://images.epagine.fr/429/9782072376429_1_75.jpg', 'Au début de la première partie, Meursault reçoit un télégramme annonçant que sa mère, qu\'il a placée à l’hospice de Marengo, vient de mourir. Il se rend en autocar à l’asile de vieillards, situé près d’Alger. ', 1, 34),
('2026-08-06 16:42:56.000000', '2026-08-20 16:42:56.000000', NULL, 2, 'La formule de dieu', 'Pocket', 2013, 'https://www.hc-editions.com/wp-content/uploads/2020/08/LA_FORMULE_DE_DIEU_100-366x560.png', 'Tomás Noronha, professeur d\'histoire spécialiste en cryptologie à l\'université nouvelle de Lisbonne au Portugal, est sollicité par le ministère de la Science iranien pour décrypter un manuscrit inédit d\'Albert Einstein.', 3, 31),
('2026-08-07 16:44:21.000000', '2026-08-19 16:44:21.000000', NULL, 3, 'L\'imitateur', '\r\nHarpercollins', 2025, 'https://images.epagine.fr/629/9791033919629_1_75.jpg', 'Cara et Noah forment un duo d\'enquêteurs crédible, avec leurs forces et leurs fêlures. Jessica Ambrose, en fuite et en quête de vérité, ajoute une dimension.', 6, 31),
('2026-08-12 16:45:47.000000', '2026-08-20 16:45:47.000000', NULL, 4, 'Les misérables', 'ALbert Lacroix', 1862, 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/40/Cosette-sweeping-les-miserables-emile-bayard-1862.jpg/250px-Cosette-sweeping-les-miserables-emile-bayard-1862.jpg?utm_source=fr.wikipedia.org&utm_campaign=parser&utm_content=thumbnail', 'L\'action se déroule en France au cours du premier tiers du XIXe siècle, entre la bataille de Waterloo (1815) et les émeutes de juin 1832. On y suit, sur cinq tomes[3], la vie de Jean Valjean, de sa sortie du bagne jusqu\'à sa mort. ', 2, 34),
('2026-08-07 16:46:38.000000', '2026-08-08 16:46:38.000000', NULL, 5, 'Numéro Deux', 'Gallimard', 2022, 'https://www.culturel.tn/media/catalog/product/cache/1/image/9df78eab33525d08d6e5fb8d27136e95/9/7/9782073001962-475x500-1_2.jpg', 'En 1999, les producteurs des films Harry Potter auditionnent des centaines d\'enfants pour trouver le garçon qui interprétera le héros imaginé par J. K. Rowling. Au final, la choix se limite à deux candidats : Daniel Radcliffe et Martin Hill[Note 1]. ', 7, 34),
('2026-08-15 16:47:46.000000', '2026-08-20 18:11:09.055760', NULL, 6, 'Monte-Cristo', 'Journal des débats', 1846, 'https://images.epagine.fr/374/9782070405374_1_75.jpg', 'Au début du règne de Louis XVIII, le 24 février 1815, alors que Napoléon se prépare à quitter l\'île d\'Elbe pour les Cent Jours, Edmond Dantès, un jeune marin de dix-neuf ans, second du trois-mâts de marine marchande Le Pharaon, débarque à Marseille.', 2, 31);

-- --------------------------------------------------------

--
-- Structure de la table `user`
--

CREATE TABLE `user` (
  `id` int NOT NULL,
  `email` varchar(30) COLLATE utf8mb4_general_ci NOT NULL,
  `username` varchar(30) COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '',
  `salt` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `role` enum('admin','user') COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `user`
--

INSERT INTO `user` (`id`, `email`, `username`, `password`, `salt`, `role`) VALUES
(30, 'nidhal@gmail.com', 'nidhal', '$2b$10$1r5UtG0Tg3yzAAbt2AXdbOvbYYhYEOwB2XNwR0ZdKyISdM96fDNMK', '$2b$10$1r5UtG0Tg3yzAAbt2AXdbO', 'admin'),
(31, 'davidohn2005@erzi.me', 'azerty', '$2b$10$eNnCYcixG7R0jFQozeCuKOdGXttJBMUED/xIqqjPJllR6wQIA.tGS', '$2b$10$eNnCYcixG7R0jFQozeCuKO', 'user'),
(34, 'khaled@gmail.com', 'khaled', '$2b$10$mDcxqaseIA5BQsJSvzK8KO04.yx8mZhW.zRDn1LF9C.gv3uLbDAoG', '$2b$10$mDcxqaseIA5BQsJSvzK8KO', 'user'),
(37, 'seif@gmail.com', 'seif', '$2b$10$IkakQJJORTnO2uW/chI9f.LJrpM0/7vru.6eJ1QBKjtxFiLuRDlhK', '$2b$10$IkakQJJORTnO2uW/chI9f.', 'user'),
(43, 'youssef@gmail.com', 'youssef', '$2b$10$nXuu3r7rseNI0dS5cLrEj.KbSqrqbASeqotu2JYXKA/ZWooGLpibu', '$2b$10$nXuu3r7rseNI0dS5cLrEj.', 'user'),
(45, 'dali@gmail.com', 'dali', '$2b$10$CZjqOBebIly883japv8stOgLPP/FsOKgdwdXcoA02ZpbV6DL00AgW', '$2b$10$CZjqOBebIly883japv8stO', 'user'),
(46, 'ons@gmail.com', 'ons', '$2b$10$3UKRIlAWLZu/n7adK1/EJO30LKsTHFn2P1fQJWiJwZgjUw1l8Er72', '$2b$10$3UKRIlAWLZu/n7adK1/EJO', 'user');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `auteur`
--
ALTER TABLE `auteur`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `favori`
--
ALTER TABLE `favori`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `IDX_b4f236cdc2ac4c026abe9fb21a` (`userId`,`bookId`),
  ADD KEY `FK_7f499c9be4b2c5b242f72235344` (`bookId`);

--
-- Index pour la table `livre`
--
ALTER TABLE `livre`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK_53e582758d9857b010bab33f374` (`auteurId`),
  ADD KEY `FK_f38a01a3d576eef545617a3670a` (`userId`);

--
-- Index pour la table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `IDX_e12875dfb3b1d92d7d7c5377e2` (`email`),
  ADD UNIQUE KEY `IDX_78a916df40e02a9deb1c4b75ed` (`username`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `auteur`
--
ALTER TABLE `auteur`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT pour la table `favori`
--
ALTER TABLE `favori`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT pour la table `livre`
--
ALTER TABLE `livre`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT pour la table `user`
--
ALTER TABLE `user`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `favori`
--
ALTER TABLE `favori`
  ADD CONSTRAINT `FK_7f499c9be4b2c5b242f72235344` FOREIGN KEY (`bookId`) REFERENCES `livre` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `FK_a7597024041332f14084d760779` FOREIGN KEY (`userId`) REFERENCES `user` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `livre`
--
ALTER TABLE `livre`
  ADD CONSTRAINT `FK_53e582758d9857b010bab33f374` FOREIGN KEY (`auteurId`) REFERENCES `auteur` (`id`),
  ADD CONSTRAINT `FK_f38a01a3d576eef545617a3670a` FOREIGN KEY (`userId`) REFERENCES `user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

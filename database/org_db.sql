-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 12, 2025 at 05:26 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `org_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `post` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`category_id`, `category_name`, `post`) VALUES
(1, 'Sports', 4),
(2, 'Entertainment', 1),
(4, 'Health', 1),
(5, 'Travel', 1);

-- --------------------------------------------------------

--
-- Table structure for table `post`
--

CREATE TABLE `post` (
  `post_id` int(11) NOT NULL,
  `title` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `description` text CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `category` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `post_date` varchar(50) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `author` int(11) NOT NULL,
  `post_img` varchar(100) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `post`
--

INSERT INTO `post` (`post_id`, `title`, `description`, `category`, `post_date`, `author`, `post_img`) VALUES
(1, 'Clutch Performance: Lakers Seal the Win in Final Seconds', '                    In a thrilling NBA showdown, the Los Angeles Lakers edged out the Golden State Warriors with a buzzer-beater by LeBron James. The game was neck-and-neck until the final seconds, when LeBron sank a fadeaway three-pointer to clinch a 108-106 victory. The win pushes the Lakers one step closer to playoff contention.                ', '1', '23 Jul, 2025', 2, '1754544311-ChatGPT Image Aug 7, 2025, 10_55_00 AM.png'),
(2, 'Rising Star: Ayaan Khan s Hat-trick Lights Up the Field', '                                        Seventeen-year-old Ayaan Khan stunned spectators with a sensational hat-trick in the national under-18 football championship. His sharp footwork, vision, and relentless energy helped his team secure a dominant 4-1 victory. Coaches and analysts are already calling him a future star of Indian football.                                ', '1', '23 Jul, 2025', 2, '1754544137-ChatGPT Image Aug 7, 2025, 10_51_23 AM.png'),
(4, 'Blockbuster Alert: Shadow Realm Smashes Box Office Records', '                                        The fantasy-action film Shadow Realm has taken theaters by storm, raking in over $150 million in its opening weekend. With stunning visual effects, a gripping storyline, and a star-studded cast, the film has captivated audiences worldwide. Critics praise its world-building and intense performances, making it a must-watch for fantasy lovers.                                ', '2', '23 Jul, 2025', 2, '1754538585-1753239713-Untitled design (3).png'),
(6, 'India Clinches Gold in Men’s 4x400m Relay at Asian Athletics Championships', 'In a thrilling display of teamwork and speed, India’s men’s 4x400m relay team secured a gold medal at the Asian Athletics Championships 2025 held in Bangkok. The quartet – Amoj Jacob, Rajesh Ramesh, Muhammad Anas, and Arokia Rajiv – clocked an impressive 3:00.91, outrunning competitors from Japan and Sri Lanka.\r\n\r\nThis victory not only added to India\'s growing medal tally but also set a new championship record. The team dedicated their win to late coach H.M. Thomas, a pioneer in Indian sprinting. The Athletics Federation of India praised the effort as a result of consistent training and growing talent in Indian athletics.\r\n\r\nFans across the country celebrated the win, flooding social media with congratulations and pride. The win also boosts India\'s confidence ahead of the Paris 2026 Olympic qualifiers.', '1', '07 Aug, 2025', 5, '1754545029-photo-1468814213359-09c0e70107f8.png'),
(7, 'Neeraj Chopra Crosses 90?m Milestone at Doha Diamond League', 'In a historic achievement at the 2025 Doha Diamond League, Neeraj Chopra became the first Indian to breach the 90?metre barrier in a javelin throw, reaching an incredible 90.23?m on his third attempt. The stadium erupted as Chopra took the early lead, solidifying his reputation as a global powerhouse in the javelin discipline. This milestone was celebrated nationwide and earned heartfelt praise from Prime Minister Modi, who congratulated Chopra on the momentous feat \r\n', '1', '07 Aug, 2025', 5, '1754545143-premium_photo-1664303463162-bbcb5a3cf41c.jpg'),
(8, 'Golden Sunrise Over the Clouds Captivates Viewers Worldwide', '                    In a breathtaking natural spectacle, the rising sun painted the sky with shades of gold and orange above a vast sea of clouds. The rare view, often visible from high-altitude regions and flights, has been shared widely on social media, reminding viewers of nature’s unmatched beauty.                ', '5', '08 Aug, 2025', 3, '1756094374-1755830549-download.jpg'),
(9, 'ghu', 'hjhj', '4', '10 Sep, 2025', 5, '1757480583-images.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` int(11) NOT NULL,
  `websitename` varchar(60) NOT NULL,
  `logo` varchar(50) NOT NULL,
  `footerdesc` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `websitename`, `logo`, `footerdesc`) VALUES
(1, 'News Portal', 'news.jpg', '<span>© Copyright 2025 News | Powered by </span><a href=\"https://youtube.com/shorts/s1qV8nWZx2U?si=RibtDn09cYA6IBPx\"><span class=\"orbitron\">Info Streams</span></a>');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `first_name` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `last_name` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `username` varchar(30) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `password` varchar(40) CHARACTER SET latin1 COLLATE latin1_swedish_ci DEFAULT NULL,
  `role` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`user_id`, `first_name`, `last_name`, `username`, `password`, `role`) VALUES
(2, 'kishan', 'mokariya', 'kishan', '873a2ada718689868ff4f5d6f3bf0278', 1),
(3, 'admin', 'admin', 'admin', '21232f297a57a5a743894a0e4a801fc3', 0),
(4, 'Kishan', 'Rathod', 'RK', '1555065228c45fa4a05dc67bbb156ebc', 1),
(5, 'Mer', 'Nilesh', 'nilu', 'c8cc6e90ccbff44c9cee23611711cdc4', 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `post`
--
ALTER TABLE `post`
  ADD PRIMARY KEY (`post_id`) USING BTREE,
  ADD UNIQUE KEY `post_id` (`post_id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `post`
--
ALTER TABLE `post`
  MODIFY `post_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `user_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

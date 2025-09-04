-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 06, 2025 at 12:02 PM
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
-- Database: `college_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbl_addpkg`
--

CREATE TABLE `tbl_addpkg` (
  `Sno_` int(11) NOT NULL,
  `pkg_id` varchar(30) DEFAULT NULL,
  `destination` varchar(100) DEFAULT NULL,
  `pkg_rate` varchar(20) DEFAULT NULL,
  `duration` varchar(30) DEFAULT NULL,
  `pkg_desc` varchar(300) DEFAULT NULL,
  `pkg_photo` varchar(100) DEFAULT NULL,
  `add_on` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_addpkg`
--

INSERT INTO `tbl_addpkg` (`Sno_`, `pkg_id`, `destination`, `pkg_rate`, `duration`, `pkg_desc`, `pkg_photo`, `add_on`) VALUES
(5, 'Holystic Package', 'Prayagraj', '13999', '4D| 5N', 'Be ready to brave mammoth crowds (more than 40 crore people will be attending the festivities over the next few weeks) and the cold (temperatures dip till 7 degrees), but if you overcome that, the Maha Kumbh is a once-in-a-lifetime opportunity.', 'prayagraj.jpg', '2025-08-06 04:07:29'),
(6, 'Holystic Package', 'Prayagraj', '13999', '4D| 5N', 'Be ready to brave mammoth crowds (more than 40 crore people will be attending the festivities over the next few weeks) and the cold (temperatures dip till 7 degrees), but if you overcome that, the Maha Kumbh is a once-in-a-lifetime opportunity.', 'prayagraj.jpg', '2025-08-06 04:07:29'),
(7, 'Holystic Package', 'Prayagraj', '13999', '4D| 5N', 'Be ready to brave mammoth crowds (more than 40 crore people will be attending the festivities over the next few weeks) and the cold (temperatures dip till 7 degrees), but if you overcome that, the Maha Kumbh is a once-in-a-lifetime opportunity.', 'prayagraj.jpg', '2025-08-06 04:07:29'),
(8, 'PRAYAG001', 'Prayagraj', '3999', '4D| 5N', 'Prayagraj Maha Kumbh is the worlds largest spiritual gathering, held every 12 years at the sacred confluence of the Ganga, Yamuna, and the invisible Saraswati rivers. Millions of devotees visit to take a holy dip and seek spiritual salvation. ', 'prayagraj.jpg', '2025-08-06 04:53:20');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_blog`
--

CREATE TABLE `tbl_blog` (
  `blogid` int(11) NOT NULL,
  `userid` varchar(100) DEFAULT NULL,
  `location` varchar(100) NOT NULL,
  `travel_date` varchar(30) NOT NULL,
  `title` varchar(300) NOT NULL,
  `content` varchar(1000) NOT NULL,
  `photo_file` varchar(100) NOT NULL,
  `wrtten_on` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_blog`
--

INSERT INTO `tbl_blog` (`blogid`, `userid`, `location`, `travel_date`, `title`, `content`, `photo_file`, `wrtten_on`) VALUES
(2, 'Deepak@gmail.com', 'Kedarnath', '2025-08-02', 'Journey to Kedarnath', 'I had never thought that I would embark on this journey so young in life. The truth is, I am still finding faith and I am not even sure what to feel when I go to most religious places in India. But I will be there someday. I planned the trip to Kedarnath Dham for my parents and extended family and I took the opportunity to accompany them. So I learned a lot.', 'holistic.avif', '2025-08-04 17:22:23'),
(3, 'testmail@gmail.com', 'Ayodhya', '2025-08-01', 'Ram Mandi-Ayodhya', 'very best Experience to travel home to ayodhya .very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya .very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya .very best Experience to travel home to ayodhya .  ', 'holistic.avif', '2025-08-04 15:00:24'),
(4, 'testmail@gmail.com', 'Ayodhya', '2025-08-01', 'Ram Mandi-Ayodhya', 'very best Experience to travel home to ayodhya .very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya .very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya . very best Experience to travel home to ayodhya .very best Experience to travel home to ayodhya .  ', 'holistic.avif', '2025-08-04 15:02:03'),
(5, 'testfeed@gmail.com', 'Delhi ', '2025-08-03', 'Visit to Delhi', 'awefyjfwej ghwe djfydge wyd awefyjfwej ghwe djfydge wydawefyjfwej ghwe djfydge wydvawefyjfwej ghwe djfydge wyd awefyjfwej ghwe djfydge wyd awefyjfwej ghwe djfydge wydawefyjfwej ghwe djfydge wydvv awefyjfwej ghwe djfydge wyd awefyjfwej ghwe djfydge wydvawefyjfwej ghwe djfydge wydawefyjfwej ghwe djfydge wydawefyjfwej ghwe djfydge wydawefyjfwej ghwe djfydge wyd', 'honeymoon.avif', '2025-08-04 16:28:21'),
(6, 'testmail@gmail.com', 'Ayodhya', '2025-08-01', 'Ram Mandi-Ayodhya', 'jkygytefdiwydhhwolyfgsdhcthsdghiocydgyjfd', 'beach-2.avif', '2025-08-05 12:21:54'),
(7, 'r@gmail.com', 'khjgf', '2025-08-21', 'kjhgf', 'gfdsrtthjuytfdrtryuiop', 'IMG20240723131754.jpg', '2025-08-05 18:49:10');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_complain`
--

CREATE TABLE `tbl_complain` (
  `cid` int(11) NOT NULL,
  `userid` varchar(100) NOT NULL,
  `subject` varchar(100) NOT NULL,
  `complain_msg` varchar(300) NOT NULL,
  `cdt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_complain`
--

INSERT INTO `tbl_complain` (`cid`, `userid`, `subject`, `complain_msg`, `cdt`) VALUES
(1, 'r@gmail.com', 'Travel', 'I am writing to express my extreme dissatisfaction with my recent booking experience. The website was unclear, the customer service was unhelpful, and the final cost was significantly higher than initially quoted. I expect a full explanation and a partial refund for these issues', '2025-08-06 04:02:54'),
(2, 'rt13115@gmail.com', 'travel package', 'I am writing to express my extreme dissatisfaction with my recent booking experience. The website was unclear, the customer service was unhelpful, and the final cost was significantly higher than initially quoted. I expect a full explanation and a partial refund for these issues', '2025-08-06 04:03:29');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_enquiry`
--

CREATE TABLE `tbl_enquiry` (
  `enquiry_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `mobno` varchar(50) NOT NULL,
  `query` varchar(1000) NOT NULL,
  `enquiry_dt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_enquiry`
--

INSERT INTO `tbl_enquiry` (`enquiry_id`, `name`, `email`, `mobno`, `query`, `enquiry_dt`) VALUES
(1, 'Raj Tripathi', 'rt13115@gmail.com', '06307207158', 'sdfghjkl', '2025-08-01 19:39:57');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_events`
--

CREATE TABLE `tbl_events` (
  `eventid` int(11) NOT NULL,
  `notification` varchar(500) NOT NULL,
  `saved_on` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_events`
--

INSERT INTO `tbl_events` (`eventid`, `notification`, `saved_on`) VALUES
(1, 'jkahxtyguhijskjdc', '2025-08-01 19:37:21'),
(2, 'kjhgf', '2025-08-02 10:09:41'),
(3, 'kjhgf', '2025-08-02 10:09:59'),
(4, 'lmkjhgf', '2025-08-02 10:10:09'),
(5, 'Hello, today is 30% off all packages', '2025-08-03 03:58:37'),
(6, 'jkhgfd', '2025-08-05 15:29:09'),
(7, 'kjhgf', '2025-08-05 19:25:42'),
(8, 'Be ready to brave mammoth crowds (more than 40 crore people will be attending the festivities over the next few weeks) and the cold (temperatures dip till 7 degrees), but if you overcome that, the Maha Kumbh is a once-in-a-lifetime opportunity.', '2025-08-06 04:09:25'),
(9, 'Be ready to brave mammoth crowds (more than 40 crore people will be attending the festivities over the next few weeks) and the cold (temperatures dip till 7 degrees), but if you overcome that, the Maha Kumbh is a once-in-a-lifetime opportunity.', '2025-08-06 04:09:29'),
(10, 'Be ready to brave mammoth crowds (more than 40 crore people will be attending the festivities over the next few weeks) and the cold (temperatures dip till 7 degrees), but if you overcome that, the Maha Kumbh is a once-in-a-lifetime opportunity.', '2025-08-06 04:09:34');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_feedback`
--

CREATE TABLE `tbl_feedback` (
  `fid` int(11) NOT NULL,
  `userid` varchar(100) NOT NULL,
  `title` varchar(100) NOT NULL,
  `feed_msg` varchar(300) NOT NULL,
  `fdt` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_feedback`
--

INSERT INTO `tbl_feedback` (`fid`, `userid`, `title`, `feed_msg`, `fdt`) VALUES
(1, 'r@gmail.com', 'test', 'test msg', '2025-08-02 11:49:08'),
(2, 'r@gmail.com', 'test', 'test msg', '2025-08-02 11:49:16'),
(3, 'r@gmail.com', 'test', 'sfsda f sd  f sdgfs d', '2025-08-02 11:52:06'),
(4, 'r@gmail.com', 'projetc regasrds', 'njhgcfxviaudszqn9gd xgyugd yxyu8wduhs', '2025-08-02 13:19:05'),
(5, 'r@gmail.com', 'lklwghxftg', ';,mwnjgdyusjoiz8yxb7y2d8cdx8uz8n hugydg7z y2geyfg', '2025-08-02 13:47:18'),
(6, 'r@gmail.com', 'kahxvhzjha', 'kzakljjshcxhak', '2025-08-03 02:40:26'),
(7, 'r@gmail.com', 'kahxvhzjha', 'kzakljjshcxhak', '2025-08-03 02:43:31'),
(8, 'r@gmail.com', 'kahxvhzjha', 'kzakljjshcxhak', '2025-08-03 02:44:31'),
(9, 'r@gmail.com', 'projetc regasrds', 'dsdfgfhjkjcvhbnmmdfdghjkl  h raj', '2025-08-03 03:04:54'),
(10, 'rt13115@gmail.com', 'test', 'njhgfxxvcbnmbv', '2025-08-03 03:52:52'),
(11, 'r@gmail.com', 'projetc regasrds', 'jhgfd', '2025-08-05 17:08:03'),
(12, 'r@gmail.com', 'projetc regasrds', 'jhgfd', '2025-08-05 17:08:35'),
(13, 'r@gmail.com', 'projetc regasrds', 'jhgfd', '2025-08-05 17:28:18'),
(14, 'r@gmail.com', 'projetc regasrds', 'jhgfd', '2025-08-05 17:28:47'),
(15, 'r@gmail.com', 'projetc regasrds', 'jhgfd', '2025-08-05 17:29:20'),
(16, 'r@gmail.com', 'projetc regasrds', 'jhgfd', '2025-08-05 17:29:36'),
(17, 'r@gmail.com', 'projetc regasrds', 'jhgfd', '2025-08-05 17:31:02'),
(18, 'r@gmail.com', 'projetc regasrds', 'jhgfd', '2025-08-05 17:31:58'),
(19, 'r@gmail.com', 'projetc regasrds', 'jhgfd', '2025-08-05 17:33:01'),
(20, 'r@gmail.com', 'projetc regasrds', 'jhgfd', '2025-08-05 17:33:48'),
(21, 'r@gmail.com', 'projetc regasrds', 'jhgfd', '2025-08-05 17:39:07'),
(22, 'r@gmail.com', 'kjhgf', 'kjhgfds', '2025-08-05 18:49:19'),
(23, 'rt13115@gmail.com', 'sqfr', 'defrebvgfvreqwfeg vcd', '2025-08-05 19:16:55'),
(24, 'rt13115@gmail.com', 'Your website', 'This travel website made planning my trip incredibly easy and stress-free.\r\nThe packages are affordable, well-organized, and offer great value.\r\nCustomer support was responsive and guided me at every step.', '2025-08-06 04:14:29'),
(25, 'rt13115@gmail.com', 'travel', 'This travel website made planning my trip incredibly easy and stress-free.\r\nThe packages are affordable, well-organized, and offer great value.\r\nCustomer support was responsive and guided me at every step.', '2025-08-06 04:14:38'),
(26, 'rt13115@gmail.com', 'hgfds', 'njhvg', '2025-08-06 07:49:21'),
(27, 'rt13115@gmail.com', 'hgfds', 'njhvg', '2025-08-06 07:51:04'),
(28, 'rt13115@gmail.com', 'projetc regasrds', 'n', '2025-08-06 07:51:15');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_login`
--

CREATE TABLE `tbl_login` (
  `userid` varchar(100) NOT NULL,
  `pass` varchar(100) NOT NULL,
  `user_type` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_login`
--

INSERT INTO `tbl_login` (`userid`, `pass`, `user_type`) VALUES
('admin@gmail.com', '345', 'ADMIN'),
('r@gmail.com', 'bcd', 'USER'),
('rrr@gmail.com', '345', 'USER'),
('rt13115@gmail.com', '345', 'USER'),
('vishaliitm0@gmail.com', '345', 'USER');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_registration`
--

CREATE TABLE `tbl_registration` (
  `name` varchar(50) NOT NULL,
  `gender` varchar(20) NOT NULL,
  `email` varchar(80) NOT NULL,
  `mob_no` varchar(50) NOT NULL,
  `state` varchar(50) NOT NULL,
  `address` varchar(100) NOT NULL,
  `pincode` int(20) NOT NULL,
  `frequancy` varchar(50) NOT NULL,
  `f_location` varchar(50) NOT NULL,
  `pic_file_name` varchar(50) NOT NULL,
  `registration_dt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_registration`
--

INSERT INTO `tbl_registration` (`name`, `gender`, `email`, `mob_no`, `state`, `address`, `pincode`, `frequancy`, `f_location`, `pic_file_name`, `registration_dt`) VALUES
('Raj Tripathi', 'male', 'r@gmail.com', '6307207158', 'Uttar Pradesh', 'Khaga\r\nSarsai Buzurg', 212655, '2 to 4 tours', 'Historical Place', 'yg2bTV_R.M.jpg', '2025-08-02 11:48:19'),
('Raj Tripathi', 'male', 'rr@gmail.com', '6307207158', 'Uttar Pradesh', 'Khaga\r\nSarsai Buzurg', 212655, '5 to 8 tours', 'Cold Place', 'soW3t3_IMG20240723131754.jpg', '2025-08-01 19:17:20'),
('Raj Tripathi', 'male', 'rrr@gmail.com', '6307207158', 'Uttar Pradesh', 'Khaga\r\nSarsai Buzurg', 212655, '1 tour', 'Historical Place', 'BUQQ5Q_raj.jpg', '2025-08-01 19:23:41'),
('Raj kumar tripathi', 'male', 'rt13115@gmail.com', '8542093304', 'Uttar Pradesh', 'Khaga\r\nSarsai Buzurg', 212655, '2 to 4 tours', 'Historical Place', 'P62IZZ_rrr.jpg', '2025-08-05 19:06:57'),
('mlkjhgfd', 'male', 'vishaliitm0@gmail.com', '8542093305', 'Manipur', 'Khaga\r\nSarsai Buzurg', 212655, '2 to 4 tours', 'Holy Place', '7HFAuI_rr.jpg', '2025-08-05 19:30:53');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_userbooking`
--

CREATE TABLE `tbl_userbooking` (
  `userbookingid` int(11) NOT NULL,
  `pkg_id` varchar(100) NOT NULL,
  `userid` varchar(100) NOT NULL,
  `start_date` varchar(20) NOT NULL,
  `adults` int(100) NOT NULL,
  `remark` varchar(500) NOT NULL,
  `book_on` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_userbooking`
--

INSERT INTO `tbl_userbooking` (`userbookingid`, `pkg_id`, `userid`, `start_date`, `adults`, `remark`, `book_on`) VALUES
(1, 'PRAYAG001', 'rt13115@gmail.com', '2025-08-08', 45, 'gdsvsvsdcazdwQDAEWSDS', '2025-08-06 05:25:44'),
(2, 'PRAYAG001', 'rt13115@gmail.com', '2025-08-08', 45, 'gdsvsvsdcazdwQDAEWSDS', '2025-08-06 05:28:22'),
(3, 'PRAYAG001', 'rt13115@gmail.com', '2025-08-08', 45, 'gdsvsvsdcazdwQDAEWSDS', '2025-08-06 05:29:49'),
(4, 'PRAYAG001', 'rt13115@gmail.com', '2025-08-08', 45, 'Paisa kam wam karo website walo', '2025-08-06 05:30:20'),
(5, 'PRAYAG001', 'rt13115@gmail.com', '2025-08-08', 45, 'Paisa kam wam karo website walo', '2025-08-06 05:30:46'),
(6, 'PRAYAG001', 'rt13115@gmail.com', '2025-08-08', 45, 'Paisa kam wam karo website walo', '2025-08-06 05:30:46'),
(7, 'PRAYAG001', 'rt13115@gmail.com', '2025-08-08', 45, 'Paisa kam wam karo website walo', '2025-08-06 05:30:20'),
(8, 'PRAYAG001', 'rt13115@gmail.com', '2025-08-08', 45, 'gdsvsvsdcazdwQDAEWSDS', '2025-08-06 05:29:49'),
(9, 'PRAYAG001', 'rt13115@gmail.com', '2025-08-08', 45, 'Paisa kam wam karo website walo', '2025-08-06 05:30:46'),
(10, 'PRAYAG001', 'rt13115@gmail.com', '2025-08-06', 4, 'We need special rooms', '2025-08-06 06:07:48');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_addpkg`
--
ALTER TABLE `tbl_addpkg`
  ADD PRIMARY KEY (`Sno_`);

--
-- Indexes for table `tbl_blog`
--
ALTER TABLE `tbl_blog`
  ADD PRIMARY KEY (`blogid`);

--
-- Indexes for table `tbl_complain`
--
ALTER TABLE `tbl_complain`
  ADD PRIMARY KEY (`cid`);

--
-- Indexes for table `tbl_enquiry`
--
ALTER TABLE `tbl_enquiry`
  ADD PRIMARY KEY (`enquiry_id`);

--
-- Indexes for table `tbl_events`
--
ALTER TABLE `tbl_events`
  ADD PRIMARY KEY (`eventid`);

--
-- Indexes for table `tbl_feedback`
--
ALTER TABLE `tbl_feedback`
  ADD PRIMARY KEY (`fid`);

--
-- Indexes for table `tbl_login`
--
ALTER TABLE `tbl_login`
  ADD PRIMARY KEY (`userid`);

--
-- Indexes for table `tbl_registration`
--
ALTER TABLE `tbl_registration`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `tbl_userbooking`
--
ALTER TABLE `tbl_userbooking`
  ADD PRIMARY KEY (`userbookingid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbl_addpkg`
--
ALTER TABLE `tbl_addpkg`
  MODIFY `Sno_` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `tbl_blog`
--
ALTER TABLE `tbl_blog`
  MODIFY `blogid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tbl_complain`
--
ALTER TABLE `tbl_complain`
  MODIFY `cid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tbl_enquiry`
--
ALTER TABLE `tbl_enquiry`
  MODIFY `enquiry_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tbl_events`
--
ALTER TABLE `tbl_events`
  MODIFY `eventid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `tbl_feedback`
--
ALTER TABLE `tbl_feedback`
  MODIFY `fid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `tbl_userbooking`
--
ALTER TABLE `tbl_userbooking`
  MODIFY `userbookingid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

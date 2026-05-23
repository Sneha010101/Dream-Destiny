-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 09, 2025 at 08:59 PM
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
-- Database: `tms`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `UserName` varchar(100) DEFAULT NULL,
  `Name` varchar(250) DEFAULT NULL,
  `EmailId` varchar(250) DEFAULT NULL,
  `MobileNumber` bigint(10) DEFAULT NULL,
  `Password` varchar(100) DEFAULT NULL,
  `updationDate` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `UserName`, `Name`, `EmailId`, `MobileNumber`, `Password`, `updationDate`) VALUES
(1, 'admin', 'Administrator', 'test@gmail.com', 7894561239, 'bd7db7397f7d83052f829816ecc7f004', '2024-01-10 11:18:49');

-- --------------------------------------------------------

--
-- Table structure for table `tblbooking`
--

CREATE TABLE `tblbooking` (
  `BookingId` int(11) NOT NULL,
  `PackageId` int(11) DEFAULT NULL,
  `UserEmail` varchar(100) DEFAULT NULL,
  `FromDate` varchar(100) DEFAULT NULL,
  `ToDate` varchar(100) DEFAULT NULL,
  `Comment` mediumtext DEFAULT NULL,
  `RegDate` timestamp NULL DEFAULT current_timestamp(),
  `status` int(11) DEFAULT NULL,
  `CancelledBy` varchar(5) DEFAULT NULL,
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblbooking`
--

INSERT INTO `tblbooking` (`BookingId`, `PackageId`, `UserEmail`, `FromDate`, `ToDate`, `Comment`, `RegDate`, `status`, `CancelledBy`, `UpdationDate`) VALUES
(10, 4, 'Sneha247@gmail.com', '2025-04-01', '2025-04-30', 'We need a vegetarian meal option.', '2025-04-28 20:27:23', 1, NULL, '2025-05-07 09:13:17'),
(11, 1, 'Vibha106@gmail.com', '2025-04-02', '2025-04-29', 'Is airport pickup included?..', '2025-04-28 20:29:48', 1, NULL, '2025-05-07 09:21:10'),
(12, 2, 'Vighnesh247@gmail.com', '2025-04-03', '2025-04-28', 'This is our honeymoon trip!..', '2025-04-28 20:31:27', 1, NULL, '2025-05-07 09:21:17'),
(13, 3, 'Devarsh032@gmail.com', '2025-04-04', '2025-04-27', 'Can we add an extra city to the tour?..', '2025-04-28 20:33:39', 1, NULL, '2025-05-07 09:21:30'),
(14, 4, 'Suresh1010@gmail.com', '2025-04-05', '2025-04-27', 'Requesting a tour guid who speaks Hindi..', '2025-04-28 20:35:57', 0, NULL, NULL),
(15, 6, 'Hiral28@gmail.com', '2025-04-06', '2025-04-26', 'Can the tour be customized for senior citizens?...', '2025-04-28 20:39:04', 2, 'u', '2025-05-07 09:34:20'),
(16, 7, 'Karan157@gmail.com', '2025-04-07', '2025-04-25', 'Looking for a private dinner setup during our stay?....', '2025-04-28 20:41:34', 2, 'u', '2025-05-07 09:51:20'),
(17, 7, 'Heerpanchal15@gmail.com', '2025-04-07', '2025-04-25', 'Requesting a special romantic dinner?....', '2025-04-28 20:43:58', 0, NULL, NULL),
(18, 8, 'Rutvi123@gmail.com', '2025-04-08', '2025-04-24', 'Requesting triple sharing or quad rooms for friends...', '2025-04-28 20:46:09', 0, NULL, NULL),
(19, 9, 'Surekha101@gmail.com', '2025-04-08', '2025-04-23', 'Would like to join activities where I can meet other travelers..', '2025-04-28 20:52:23', 2, 'u', '2025-05-06 12:35:10'),
(20, 2, 'neetu223@gmail.com', '2025-05-08', '2025-05-20', '“We will arrive one day early—can you help with hotel booking?”', '2025-05-07 10:16:41', 0, NULL, NULL),
(21, 5, 'kd23@gmail.com', '2025-05-13', '2025-05-26', 'Requesting a tour guid who speaks Hindi..', '2025-05-08 20:13:41', 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblenquiry`
--

CREATE TABLE `tblenquiry` (
  `id` int(11) NOT NULL,
  `FullName` varchar(100) DEFAULT NULL,
  `EmailId` varchar(100) DEFAULT NULL,
  `MobileNumber` char(10) DEFAULT NULL,
  `Subject` varchar(100) DEFAULT NULL,
  `Description` mediumtext DEFAULT NULL,
  `PostingDate` timestamp NULL DEFAULT current_timestamp(),
  `Status` int(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblenquiry`
--

INSERT INTO `tblenquiry` (`id`, `FullName`, `EmailId`, `MobileNumber`, `Subject`, `Description`, `PostingDate`, `Status`) VALUES
(6, 'Shubh Patel', 'Subh1001@gmail.com', '1112223334', 'Enquiry About Services ', 'I would like to learn more about the travel and tourism services offered by Dream Destiny. Could you provide details about what destinations, packages, and features are available?\r\n\r\n', '2025-05-05 17:55:31', 1),
(7, 'Deep Soni', 'Deep345@gmail.com', '9988776655', 'Tour Booking Assistance Needed', 'I\'m trying to book a tour through your website but facing some difficulties. Could you please assist me with the booking process?', '2025-05-05 17:57:02', 1),
(8, 'Bhavesh Suthar', 'Bhavesh27@gmail.com', '8877665544', 'Partnership Opportunity with Dream Destiny', 'I represent a travel-related business and would like to explore potential collaboration or listing opportunities on the Dream Destiny platform. Please let me know the process and requirements.\r\n\r\n', '2025-05-05 17:58:23', NULL),
(9, 'Kritika Shindey', 'Kritika223@gmail.com', '7766554433', ' Issue with Booking Feature ', 'I encountered an error while using the booking section of the Dream Destiny website. Kindly look into the issue and advise on how to proceed.\r\n\r\n', '2025-05-05 18:00:10', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblissues`
--

CREATE TABLE `tblissues` (
  `id` int(11) NOT NULL,
  `UserEmail` varchar(100) DEFAULT NULL,
  `Issue` varchar(100) DEFAULT NULL,
  `Description` mediumtext DEFAULT NULL,
  `PostingDate` timestamp NULL DEFAULT current_timestamp(),
  `AdminRemark` mediumtext DEFAULT NULL,
  `AdminremarkDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblissues`
--

INSERT INTO `tblissues` (`id`, `UserEmail`, `Issue`, `Description`, `PostingDate`, `AdminRemark`, `AdminremarkDate`) VALUES
(38, 'Vighnesh247@gmail.com', 'Booking Issues', 'I didn\'t receive a confirmation email', '2025-04-29 07:49:55', NULL, NULL),
(39, 'Suresh1010@gmail.com', 'Booking Issues', 'Is it related to travel, hotels', '2025-04-29 07:56:14', NULL, NULL),
(40, 'Surekha101@gmail.com', 'Booking Issues', 'Having payment issues', '2025-04-29 08:00:20', 'Payment Failed but Amount Debited....', '2025-04-29 08:35:16'),
(41, 'Heerpanchal15@gmail.com', 'Cancellation', 'You\'re not sure if a refund is available', '2025-04-29 08:03:54', NULL, NULL),
(42, 'Rutvi123@gmail.com', 'Refund', 'What refund policy was stated at the time of booking', '2025-04-29 08:08:34', 'Your refund request is under review.We\'ll update you within 24 hours..', '2025-04-29 08:15:48'),
(44, 'Hiral28@gmail.com', 'Cancellation', 'Request to Cancel Tour Booking..', '2025-05-07 09:27:42', '\"Your tour booking has been canceled successfully; any applicable refund will be processed as per our cancellation policy.\"', '2025-05-07 09:32:51'),
(45, NULL, NULL, NULL, '2025-05-07 10:04:52', NULL, NULL),
(46, NULL, NULL, NULL, '2025-05-07 18:53:46', NULL, NULL),
(47, NULL, NULL, NULL, '2025-05-08 20:10:56', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblpages`
--

CREATE TABLE `tblpages` (
  `id` int(11) NOT NULL,
  `type` varchar(255) DEFAULT '',
  `detail` longtext DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblpages`
--

INSERT INTO `tblpages` (`id`, `type`, `detail`) VALUES
(1, 'terms', '																														<p align=\"justify\"><span style=\"color: rgb(0, 0, 0); text-align: start;\">We are Travel and holidays organizers only. We neither control nor operate any airline, nor do we own or control any shipping agency, coach or coach agency, hotel, transport or any other facility or service mentioned in this brochure. We take care in selecting all the ingredients in your holidays; but because we only select and inspect them and have no control in running of them, we cannot be responsible for mechanical fault or an injury, death, loss, or damage, which is caused by the act and fault of management or employees of any hotelier, airline, shipping company, coach owner/transport operator who are they agency’s independent contractors arising outside our normal selection or inspection process.</span></p>\r\n										\r\n										\r\n										'),
(2, 'privacy', 'At Dream Destiny, we value your privacy and are committed to protecting your personal information. This Privacy Policy outlines how we collect, use, and safeguard your data when you use our services. We collect information such as your name, contact details, and booking preferences to provide a personalized and seamless travel experience. We respect your privacy and will not share your personal data with third parties without your consent, except when required by law or for operational purposes like processing payments or coordinating travel services. For any questions about our data practices or to exercise your privacy rights, please feel free to contact us.'),
(3, 'aboutus', '																														<div style=\"text-align: justify;\"><span style=\"color: rgb(0, 0, 0); font-family: Georgia; font-size: 15px; font-weight: 700;\">Since our inception, the dedicated and friendly team at Dream Destiny has consistently worked to create memorable and seamless travel experiences for our clients. This unwavering commitment has established Dream Destiny as a trusted provider of exceptional travel solutions, with three offices in Mumbai. We offer a wide range of packages tailored to suit every traveler’s preferences and budget. Book your dream getaway online, and with the support of our expert travel consultants, you can choose from a variety of holiday packages or customize them to perfectly match your plans.</span></div>'),
(11, 'contact', '																				<p data-start=\"211\" data-end=\"225\" class=\"\">Contact Us:</p><p data-start=\"211\" data-end=\"225\" class=\"\">Thank you for visiting Dream Destiny, your gateway to unforgettable travel experiences! We\'re here to assist you in planning the perfect journey, answering any questions, or providing support for all your travel needs. Whether you\'re seeking help with bookings, destinations, or other inquiries, our team is always happy to help.</p>\r\n<p data-start=\"558\" data-end=\"571\" class=\"\"><strong data-start=\"558\" data-end=\"571\">Reach Us:</strong></p>\r\n<ul data-start=\"573\" data-end=\"699\">\r\n<li data-start=\"573\" data-end=\"610\" class=\"\">\r\n<p data-start=\"575\" data-end=\"610\" class=\"\"><strong data-start=\"575\" data-end=\"585\">Email:</strong> <a data-start=\"586\" data-end=\"610\" class=\"\" rel=\"noopener\">support@dreamdestiny.com</a></p>\r\n</li>\r\n<li data-start=\"611\" data-end=\"638\" class=\"\">\r\n<p data-start=\"613\" data-end=\"638\" class=\"\"><strong data-start=\"613\" data-end=\"623\">Phone:</strong> +1 234-567-890</p>\r\n</li>\r\n<li data-start=\"639\" data-end=\"699\" class=\"\">\r\n<p data-start=\"641\" data-end=\"699\" class=\"\"><strong data-start=\"641\" data-end=\"653\">Address:</strong> 123 Dream Street, Travel City, Mumbai,400001</p>\r\n</li>\r\n</ul>\r\n<p data-start=\"701\" data-end=\"720\" class=\"\"><strong data-start=\"701\" data-end=\"720\">Business Hours:</strong></p>\r\n<ul data-start=\"721\" data-end=\"806\">\r\n<li data-start=\"721\" data-end=\"758\" class=\"\">\r\n<p data-start=\"723\" data-end=\"758\" class=\"\">Monday to Friday: 9:00 AM - 6:00 PM</p>\r\n</li>\r\n<li data-start=\"759\" data-end=\"789\" class=\"\">\r\n<p data-start=\"761\" data-end=\"789\" class=\"\">Saturday: 10:00 AM - 4:00 PM</p>\r\n</li>\r\n<li data-start=\"790\" data-end=\"806\" class=\"\">\r\n<p data-start=\"792\" data-end=\"806\" class=\"\">Sunday: Closed</p></li></ul>\r\n										\r\n										');

-- --------------------------------------------------------

--
-- Table structure for table `tbltourpackages`
--

CREATE TABLE `tbltourpackages` (
  `PackageId` int(11) NOT NULL,
  `PackageName` varchar(200) DEFAULT NULL,
  `PackageType` varchar(150) DEFAULT NULL,
  `PackageLocation` varchar(100) DEFAULT NULL,
  `PackagePrice` int(11) DEFAULT NULL,
  `PackageFetures` varchar(255) DEFAULT NULL,
  `PackageDetails` mediumtext DEFAULT NULL,
  `PackageImage` varchar(100) DEFAULT NULL,
  `Creationdate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tbltourpackages`
--

INSERT INTO `tbltourpackages` (`PackageId`, `PackageName`, `PackageType`, `PackageLocation`, `PackagePrice`, `PackageFetures`, `PackageDetails`, `PackageImage`, `Creationdate`, `UpdationDate`) VALUES
(1, 'Paris', 'Group Package, Couple Package', 'Paris ', 75000, ' Round trip Economy class airfare valid for the duration of the holiday - Airport taxes - Accommodation for 3 nights in Paris and 3 nights in scenic Switzerland - Enjoy continental breakfasts every morning - Enjoy 5 Indian dinners in Mainland Europe - Exp', ' Eiffel Tower, Louvre Museum, Montmartre', 'PARISS.jpg', '2024-07-15 05:21:58', '2025-05-09 13:54:56'),
(2, 'Rome , Italy ', 'Family Package , Group Package', ' Italy ', 40000, 'Free Wi-fi, Free Breakfast, Free Pickup and drop facility ', 'Colosseum, Vatican City, Trevi Fountain', 'ROMEE.jpg', '2024-07-15 05:21:58', '2025-05-05 18:11:51'),
(3, 'London, UK', 'Couple Package , Group Package', 'London', 70000, 'Free Pickup and drop facility, Free Wi-fi , Free professional guide', 'Buckingham Palace, British Museum, Big Ben', 'uk.webp', '2024-07-15 05:21:58', '2025-04-09 19:34:02'),
(4, 'Dubai tour', 'Couple Package , Family Package', 'Dubai', 99000, 'Free Wi-fi, Free pick up and drop facility,', '\"Burj Khalifa, Dubai Mall, Palm Jumeirah, Dubai Marina, Desert Safari, Burj Al Arab, Jumeirah Beach, Dubai Frame, Global Village, and Miracle Garden.\"', 'dubai.webp', '2024-07-15 05:21:58', '2025-05-07 10:54:24'),
(5, ' New York City, USA', 'Couple Package , Group Package', ' New York City', 65000, 'Free pick up and drop facility, Free Wi-fi, Free breakfast', ' Statue of Liberty, Central Park, Times Square\r\n', 'usa.jpeg', '2024-07-15 05:21:58', '2025-04-09 19:36:42'),
(6, 'Sydney, Australia', 'Family Package , Group Package', 'Australia', 99000, 'Free Breakfast, Free Pick up drop facility', ' Opera House, Harbour Bridge, Bondi Beach', 'australia.jpg', '2024-07-15 05:21:58', '2025-04-09 19:36:55'),
(7, 'Goa,India', 'Couple Package , Group Package', 'India', 20000, 'Breakfast,  Accommodation » Pick-up » Drop » Sightseeing', ' Baga Beach, Basilica of Bom Jesus, Anjuna Beach', 'goa.avif', '2024-07-15 05:21:58', '2025-04-09 19:37:30'),
(8, 'Sikkim, India', 'Nature and Adventure Enthusiasts', 'Sikkim', 30000, 'Free Breakfast, Free Wi-fi', ' Tsomgo Lake, Nathula Pass, Rumtek Monastery', 'SIKIMM.jpg', '2024-07-15 05:21:58', '2025-05-05 18:07:41'),
(9, 'Gangtok & Darjeeling (Without Flights)', 'Nature and Scenic Beauty Lovers', 'West Bengal', 35000, 'Free Wi-fi, Free pickup and drop facility', ' Tiger Hill, Batasia Loop, Darjeeling Himalayan Railway\r\n\r\n', 'Darjeeling-West-Bengal.jpg', '2024-07-15 05:21:58', '2025-04-09 19:39:12'),
(11, 'Barcelona, Spain', 'Family Package, Group Package', 'Spain', 60000, 'Airport Transfers Included', 'City of Arts and Sciences, La Concha Beach, Guggenheim Museum, Toledo Cathedral, Ibiza Old Town, Palma Cathedral, Cap de Formentor.', 'spain.webp', '2025-05-09 13:52:44', NULL),
(12, ' Christ the Redeemer – Rio de Janeiro, Brazil', 'Family Package,  Cultural Tour', 'Rio de Janeiro, Brazil (South America)', 99000, 'Free Wi-Fi, Daily Breakfast, Airport Pickup and Drop-off, Guided City Tour, Entry to Christ the Redeemer, Sugarloaf Mountain Cable Car, Beach Visit (Copacabana or Ipanema), Local Transportation, 3–4 Star Hotel Accommodation, English-Speaking Tour Guide', 'Christ the Redeemer, Sugarloaf Mountain, Copacabana Beach, Ipanema Beach, Maracanã Stadium, Selarón Steps, Tijuca National Park, Lapa Arches, Botanical Garden, Santa Teresa Neighborhood.', 'brazil.jpg', '2025-05-09 14:03:16', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tblusers`
--

CREATE TABLE `tblusers` (
  `id` int(11) NOT NULL,
  `FullName` varchar(100) DEFAULT NULL,
  `MobileNumber` char(10) DEFAULT NULL,
  `EmailId` varchar(70) DEFAULT NULL,
  `Password` varchar(100) DEFAULT NULL,
  `RegDate` timestamp NULL DEFAULT current_timestamp(),
  `UpdationDate` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tblusers`
--

INSERT INTO `tblusers` (`id`, `FullName`, `MobileNumber`, `EmailId`, `Password`, `RegDate`, `UpdationDate`) VALUES
(26, 'Sneha Panchal', '1010101010', 'Sneha247@gmail.com', '6c2c45f2f61a03d88d383024a06eaab6', '2025-04-28 20:17:15', NULL),
(27, 'Vibha Rathod', '2020202020', 'Vibha106@gmail.com', 'a736a92388bf5daa8c38eb308345d2dc', '2025-04-28 20:18:21', NULL),
(28, 'Vighnesh Pawar', '3030303030', 'Vighnesh247@gmail.com', '47f9c816a47300da73e44fee4fa11d61', '2025-04-28 20:19:19', NULL),
(29, 'Devarsh Darji', '4040404040', 'Devarsh032@gmail.com', '97054765b212e331208822c5ef43c99a', '2025-04-28 20:19:54', NULL),
(30, 'Suresh Suthar', '5050505050', 'Suresh1010@gmail.com', '6bb090b03af0fff08b29cf56c29c9125', '2025-04-28 20:20:31', NULL),
(31, 'Hiral dave', '6060606060', 'Hiral28@gmail.com', 'f95d82d5ddfb17c6465e5aa02ce09945', '2025-04-28 20:21:43', NULL),
(32, 'Karan Panchal', '7070707070', 'Karan157@gmail.com', '2663fc4a7cc555267c7cc592666bb239', '2025-04-28 20:22:42', NULL),
(33, 'Heer Panchal', '8080808080', 'Heerpanchal15@gmail.com', 'fc14db6cf358f16c080efddf07952c5a', '2025-04-28 20:23:26', NULL),
(34, 'Rutvi Dave', '9090909090', 'Rutvi123@gmail.com', '25f9e794323b453885f5181f1b624d0b', '2025-04-28 20:24:15', NULL),
(35, 'Surekha Kadge', '9090909090', 'Surekha101@gmail.com', 'a4cf2634f56650e4ed32255e1d3dc079', '2025-04-28 20:25:30', NULL),
(41, 'Vedant Rawal', '0707070070', 'Vedant31@gmail.com', '6fb42da0e32e07b61c9f0251fe627a9c', '2025-04-29 08:42:45', NULL),
(43, 'Neetu Rawal', '6655443322', 'neetu223@gmail.com', '591b39a9c1f05b4e0338485b1b57318d', '2025-05-07 10:04:52', NULL),
(44, 'Purva Dave', '0909090909', 'Purva29@gmail.com', '0d57dca2d8e0e017e963be8d42022ab3', '2025-05-07 18:53:46', NULL),
(45, 'Kuldeep Rathod', '5544332211', 'kd23@gmail.com', 'd0970714757783e6cf17b26fb8e2298f', '2025-05-08 20:10:56', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblbooking`
--
ALTER TABLE `tblbooking`
  ADD PRIMARY KEY (`BookingId`);

--
-- Indexes for table `tblenquiry`
--
ALTER TABLE `tblenquiry`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblissues`
--
ALTER TABLE `tblissues`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tblpages`
--
ALTER TABLE `tblpages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbltourpackages`
--
ALTER TABLE `tbltourpackages`
  ADD PRIMARY KEY (`PackageId`);

--
-- Indexes for table `tblusers`
--
ALTER TABLE `tblusers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `EmailId` (`EmailId`),
  ADD KEY `EmailId_2` (`EmailId`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tblbooking`
--
ALTER TABLE `tblbooking`
  MODIFY `BookingId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `tblenquiry`
--
ALTER TABLE `tblenquiry`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `tblissues`
--
ALTER TABLE `tblissues`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `tblpages`
--
ALTER TABLE `tblpages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `tbltourpackages`
--
ALTER TABLE `tbltourpackages`
  MODIFY `PackageId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `tblusers`
--
ALTER TABLE `tblusers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

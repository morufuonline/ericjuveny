-- phpMyAdmin SQL Dump
-- version 4.5.1
-- http://www.phpmyadmin.net
--
-- Host: 127.0.0.1
-- Generation Time: Jan 12, 2018 at 12:35 PM
-- Server version: 10.1.13-MariaDB
-- PHP Version: 5.6.23

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `reliancemarket`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_data`
--

CREATE TABLE `admin_data` (
  `id` int(11) UNSIGNED NOT NULL,
  `name` varchar(50) NOT NULL DEFAULT '',
  `email` varchar(50) NOT NULL DEFAULT '',
  `password` varchar(200) NOT NULL DEFAULT '',
  `blocked` tinyint(1) NOT NULL DEFAULT '0',
  `date_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admin_data`
--

INSERT INTO `admin_data` (`id`, `name`, `email`, `password`, `blocked`, `date_time`) VALUES
(1, 'Administrator', 'admin@reliancemarket.com', 'd033e22ae348aeb5660fc2140aec35850c4da997', 0, '2017-09-24 01:57:59');

-- --------------------------------------------------------

--
-- Table structure for table `admin_log`
--

CREATE TABLE `admin_log` (
  `id` int(100) NOT NULL,
  `user_id` varchar(100) NOT NULL DEFAULT '',
  `name` varchar(100) NOT NULL DEFAULT '',
  `email` varchar(100) NOT NULL DEFAULT '',
  `activity` longtext NOT NULL,
  `date_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admin_log`
--

INSERT INTO `admin_log` (`id`, `user_id`, `name`, `email`, `activity`, `date_time`) VALUES
(1, '1', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Logged in to own account.', '2017-10-09 17:00:54'),
(2, '1', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Logged in to own account.', '2017-10-09 22:28:20'),
(3, '1', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Logged in to own account.', '2017-10-11 13:23:16'),
(4, '1', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Logged in to own account.', '2017-10-11 13:28:59'),
(5, '1', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Made an order with invoice no. INV1', '2017-10-12 06:25:25'),
(6, '1', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Made an order with invoice no. INV1', '2017-10-12 06:37:00'),
(7, '1', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Logged in to own account.', '2017-10-12 21:50:46'),
(8, '1', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Made an order with invoice no. INV2', '2017-10-12 21:51:33'),
(9, '1', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Made an order with invoice no. INV1', '2017-10-12 23:45:44'),
(10, '1', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Made an order with invoice no. INV1', '2017-10-13 04:06:25'),
(11, '1', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Logged in to own account.', '2017-10-13 05:43:42'),
(12, '1', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Logged in to own account.', '2017-10-20 22:45:51'),
(13, '1', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Logged in to own account.', '2017-10-26 10:00:38'),
(14, '1', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Logged in to own account.', '2017-10-28 19:34:12'),
(15, '1', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Logged in to own account.', '2017-12-05 16:05:24'),
(16, '1', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Logged in to own account.', '2017-12-05 16:18:34'),
(17, '1', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Made an order with invoice no. INV2', '2017-12-05 16:49:22'),
(18, '1', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Made an order with invoice no. INV3', '2017-12-05 16:51:25'),
(19, '1', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Made an order with invoice no. INV4', '2017-12-05 16:57:16'),
(20, '1', 'Ishola Wasiu Ayobami', 'wasiuonline@gmail.com', 'Made an order with invoice no. INV5', '2017-12-09 23:11:20'),
(21, '1', 'Ishola Wasiu Ayobami', 'wasiuonline@gmail.com', 'Made an order with invoice no. INV6', '2017-12-10 05:11:40'),
(22, '1', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Logged in to own account.', '2017-12-12 08:32:17'),
(23, '1', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Made an order with invoice no. INV7', '2017-12-12 08:32:46'),
(24, '1', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Made an order with invoice no. INV8', '2017-12-12 09:18:05'),
(25, '1', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Made an order with invoice no. INV9', '2017-12-12 09:23:32');

-- --------------------------------------------------------

--
-- Table structure for table `admin_messages`
--

CREATE TABLE `admin_messages` (
  `id` int(100) NOT NULL,
  `ticket_id` varchar(20) NOT NULL DEFAULT '',
  `sender_name` varchar(50) NOT NULL DEFAULT '',
  `sender_email` varchar(50) NOT NULL DEFAULT '',
  `sender_phone` varchar(50) NOT NULL DEFAULT '',
  `recipient_name` varchar(50) NOT NULL DEFAULT '',
  `recipient_email` varchar(50) NOT NULL DEFAULT '',
  `subject` varchar(200) NOT NULL DEFAULT '',
  `message` longtext NOT NULL,
  `viewed` tinyint(1) NOT NULL DEFAULT '0',
  `inbox` tinyint(1) UNSIGNED NOT NULL DEFAULT '0',
  `sent` tinyint(1) UNSIGNED NOT NULL DEFAULT '0',
  `date_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `admin_messages`
--

INSERT INTO `admin_messages` (`id`, `ticket_id`, `sender_name`, `sender_email`, `sender_phone`, `recipient_name`, `recipient_email`, `subject`, `message`, `viewed`, `inbox`, `sent`, `date_time`) VALUES
(4, '201708230633104', 'fyjfuj', '45e4tyueyut@er.gfh', '78646766', 'Al-Afrikiy Islamic Television', 'info@al-afrikiy.com', 'mnghkjfmjhmfm n f', 'fhf fgf gfhm fhhmf', 1, 1, 0, '2017-08-23 06:33:10'),
(5, '201708230633255', 'fyjfuj', '45e4tyueyut@er.gfh', '78646766', 'Al-Afrikiy Islamic Television', 'info@al-afrikiy.com', 'mnghkjfmjhmfm n f', 'fhf fgf gfhm fhhmf', 1, 1, 0, '2017-08-23 06:33:25'),
(6, '20171012062525', 'Reliance Market', 'info@reliancemarket.com', '', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'New Order [#INV1]', '&lt;p&gt;Dear Ishola Wasiu,&lt;p&gt; &lt;p&gt;Thank you for making an order. Your order is under review and we will get back to you soon.&lt;/p&gt; &lt;p&gt;Your order has a total amount of &amp;#8358;1,991,500.00 with invoice no. #INV1&lt;/p&gt; &lt;p&gt;You can login to your profile to view the order details &lt;a href=&#039;http://localhost/reliancemarket/privates/login/&#039;&gt;HERE&lt;/a&gt;&lt;/p&gt;', 0, 0, 1, '2017-10-12 06:25:25'),
(7, '20171012063700', 'Reliance Market', 'info@reliancemarket.com', '', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'New Order [#INV1]', '&lt;p&gt;Dear Ishola Wasiu,&lt;p&gt; &lt;p&gt;Thank you for making an order. Your order is under review and we will get back to you soon.&lt;/p&gt; &lt;p&gt;Your order has a total amount of &amp;#8358;851,500.00 with invoice no. #INV1&lt;/p&gt; &lt;p&gt;You can login to your profile to view the order details &lt;a href=&#039;http://localhost/reliancemarket/privates/login/&#039;&gt;HERE&lt;/a&gt;&lt;/p&gt;', 0, 0, 1, '2017-10-12 06:37:00'),
(8, '20171012215133', 'Reliance Market', 'info@reliancemarket.com', '', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'New Order [#INV2]', '&lt;p&gt;Dear Ishola Wasiu,&lt;p&gt; &lt;p&gt;Thank you for making an order. Your order is under review and we will get back to you soon.&lt;/p&gt; &lt;p&gt;Your order has a total amount of &amp;#8358;642,500.00 with invoice no. #INV2&lt;/p&gt; &lt;p&gt;You can login to your profile to view the order details &lt;a href=&#039;http://localhost/reliancemarket/privates/login/&#039;&gt;HERE&lt;/a&gt;&lt;/p&gt;', 0, 0, 1, '2017-10-12 21:51:33'),
(9, '20171012234544', 'Reliance Market', 'info@reliancemarket.com', '', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'New Order [#INV1]', '&lt;p&gt;Dear Ishola Wasiu,&lt;p&gt; &lt;p&gt;Thank you for making an order. Your order is under review and we will get back to you soon.&lt;/p&gt; &lt;p&gt;Your order has a total amount of &amp;#8358;1,175,500.00 with invoice no. #INV1&lt;/p&gt; &lt;p&gt;You can login to your profile to view the order details &lt;a href=&#039;http://localhost/reliancemarket/privates/login/&#039;&gt;HERE&lt;/a&gt;&lt;/p&gt;', 0, 0, 1, '2017-10-12 23:45:44'),
(10, '20171013040625', 'Reliance Market', 'info@reliancemarket.com', '', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'New Order [#INV1]', '&lt;p&gt;Dear Ishola Wasiu,&lt;p&gt; &lt;p&gt;Thank you for making an order. Your order is under review and we will get back to you soon.&lt;/p&gt; &lt;p&gt;Your order has a total amount of &amp;#8358;733,500.00 with invoice no. #INV1&lt;/p&gt; &lt;p&gt;You can login to your profile to view the order details &lt;a href=&#039;http://localhost/reliancemarket/privates/login/&#039;&gt;HERE&lt;/a&gt;&lt;/p&gt;', 0, 0, 1, '2017-10-13 04:06:25'),
(11, '20171205164922', 'Reliance Market', 'contact@reliancewisdom.com', '', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'New Order [#INV2]', '&lt;p&gt;Dear Ishola Wasiu,&lt;p&gt; &lt;p&gt;Thank you for making an order. Your order is under review and we will get back to you soon.&lt;/p&gt; &lt;p&gt;Your order has a total amount of &amp;#8358;56,500.00 with invoice no. #INV2&lt;/p&gt; &lt;p&gt;You can login to your profile to view the order details &lt;a href=&#039;http://localhost/reliancemarket/privates/login/&#039;&gt;HERE&lt;/a&gt;&lt;/p&gt;', 0, 0, 1, '2017-12-05 16:49:22'),
(12, '20171205165125', 'Reliance Market', 'contact@reliancewisdom.com', '', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'New Order [#INV3]', '&lt;p&gt;Dear Ishola Wasiu,&lt;p&gt; &lt;p&gt;Thank you for making an order. Your order is under review and we will get back to you soon.&lt;/p&gt; &lt;p&gt;Your order has a total amount of &amp;#8358;20,500.00 with invoice no. #INV3&lt;/p&gt; &lt;p&gt;You can login to your profile to view the order details &lt;a href=&#039;http://localhost/reliancemarket/privates/login/&#039;&gt;HERE&lt;/a&gt;&lt;/p&gt;', 0, 0, 1, '2017-12-05 16:51:25'),
(13, '20171205165225', 'Reliance Market', 'contact@reliancewisdom.com', '', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Successful Payment - Interwsitch [#R151248908720786M]', '<p>Dear Ishola Wasiu, this is to inform you that your payment of &#8358;20,500.00 for items order with transaction reference no. #R151248908720786M was successful and your order with invoice no. #INV3 has been confirmed.</p>\r\n<p>Kindly login to your profile on reliancewisdom.com.</p>', 0, 0, 0, '2017-12-05 16:52:25'),
(14, '20171205165716', 'Reliance Market', 'contact@reliancewisdom.com', '', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'New Order [#INV4]', '&lt;p&gt;Dear Ishola Wasiu,&lt;p&gt; &lt;p&gt;Thank you for making an order. Your order is under review and we will get back to you soon.&lt;/p&gt; &lt;p&gt;Your order has a total amount of &amp;#8358;18,000.00 with invoice no. #INV4&lt;/p&gt; &lt;p&gt;You can login to your profile to view the order details &lt;a href=&#039;http://localhost/reliancemarket/privates/login/&#039;&gt;HERE&lt;/a&gt;&lt;/p&gt;', 0, 0, 1, '2017-12-05 16:57:16'),
(15, '20171209231120', 'Reliance Market', 'contact@reliancewisdom.com', '', 'Ishola Wasiu Ayobami', 'wasiuonline@gmail.com', 'New Order [#INV5]', '&lt;p&gt;Dear Ishola Wasiu Ayobami,&lt;p&gt; &lt;p&gt;Thank you for making an order. Your order is under review and we will get back to you soon.&lt;/p&gt; &lt;p&gt;Your order has a total amount of &amp;#8358;31,500.00 with invoice no. #INV5&lt;/p&gt; &lt;p&gt;You can login to your profile to view the order details &lt;a href=&#039;http://localhost/reliancemarket/privates/login/&#039;&gt;HERE&lt;/a&gt;&lt;/p&gt;', 0, 0, 1, '2017-12-09 23:11:20'),
(16, '20171210051140', 'Reliance Market', 'contact@reliancewisdom.com', '', 'Ishola Wasiu Ayobami', 'wasiuonline@gmail.com', 'New Order [#INV6]', '&lt;p&gt;Dear Ishola Wasiu Ayobami,&lt;p&gt; &lt;p&gt;Thank you for making an order. Your order is under review and we will get back to you soon.&lt;/p&gt; &lt;p&gt;Your order has a total amount of &amp;#8358;29,000.00 with invoice no. #INV6&lt;/p&gt; &lt;p&gt;You can login to your profile to view the order details &lt;a href=&#039;http://localhost/reliancemarket/privates/login/&#039;&gt;HERE&lt;/a&gt;&lt;/p&gt;', 0, 0, 1, '2017-12-10 05:11:40'),
(17, '20171210051248', 'Reliance Market', 'contact@reliancewisdom.com', '', 'Ishola Wasiu Ayobami', 'wasiuonline@gmail.com', 'Successful Payment - Interwsitch [#R15128791058656M]', '<p>Dear Ishola Wasiu Ayobami, this is to inform you that your payment of &#8358;29,000.00 for items order with transaction reference no. #R15128791058656M was successful and your order with invoice no. #INV6 has been confirmed.</p>\r\n<p>Kindly login to your profile on reliancewisdom.com.</p>', 0, 0, 0, '2017-12-10 05:12:48'),
(18, '20171212083246', 'Reliance Market', 'contact@reliancewisdom.com', '', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'New Order [#INV7]', '&lt;p&gt;Dear Ishola Wasiu,&lt;p&gt; &lt;p&gt;Thank you for making an order. Your order is under review and we will get back to you soon.&lt;/p&gt; &lt;p&gt;Your order has a total amount of &amp;#8358;31,500.00 with invoice no. #INV7&lt;/p&gt; &lt;p&gt;You can login to your profile to view the order details &lt;a href=&#039;http://localhost/reliancemarket/privates/login/&#039;&gt;HERE&lt;/a&gt;&lt;/p&gt;', 0, 0, 1, '2017-12-12 08:32:46'),
(19, '20171212091805', 'Reliance Market', 'contact@reliancewisdom.com', '', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'New Order [#INV8]', '&lt;p&gt;Dear Ishola Wasiu,&lt;p&gt; &lt;p&gt;Thank you for making an order. Your order is under review and we will get back to you soon.&lt;/p&gt; &lt;p&gt;Your order has a total amount of &amp;#8358;40,000.00 with invoice no. #INV8&lt;/p&gt; &lt;p&gt;You can login to your profile to view the order details &lt;a href=&#039;http://localhost/reliancemarket/privates/login/&#039;&gt;HERE&lt;/a&gt;&lt;/p&gt;', 0, 0, 1, '2017-12-12 09:18:05'),
(20, '20171212092332', 'Reliance Market', 'contact@reliancewisdom.com', '', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'New Order [#INV9]', '&lt;p&gt;Dear Ishola Wasiu,&lt;p&gt; &lt;p&gt;Thank you for making an order. Your order is under review and we will get back to you soon.&lt;/p&gt; &lt;p&gt;Your order has a total amount of &amp;#8358;31,000.00 with invoice no. #INV9&lt;/p&gt; &lt;p&gt;You can login to your profile to view the order details &lt;a href=&#039;http://localhost/reliancemarket/privates/login/&#039;&gt;HERE&lt;/a&gt;&lt;/p&gt;', 0, 0, 1, '2017-12-12 09:23:32'),
(21, '20171212092404', 'Reliance Market', 'contact@reliancewisdom.com', '', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Successful Payment - Interwsitch [#R151306701324273M]', '<p>Dear Ishola Wasiu, this is to inform you that your payment of &#8358;31,000.00 for items order with transaction reference no. #R151306701324273M was successful and your order with invoice no. #INV9 has been confirmed.</p>\r\n<p>Kindly login to your profile on reliancewisdom.com.</p>', 0, 0, 0, '2017-12-12 09:24:04');

-- --------------------------------------------------------

--
-- Table structure for table `audit_log`
--

CREATE TABLE `audit_log` (
  `id` int(100) NOT NULL,
  `user_id` varchar(100) NOT NULL DEFAULT '',
  `name` varchar(100) NOT NULL DEFAULT '',
  `email` varchar(100) NOT NULL DEFAULT '',
  `activity` longtext NOT NULL,
  `date_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `cart_orders`
--

CREATE TABLE `cart_orders` (
  `id` int(20) UNSIGNED NOT NULL,
  `user_id` int(20) UNSIGNED NOT NULL DEFAULT '0',
  `invoice_no` varchar(50) NOT NULL DEFAULT '',
  `selected_items` varchar(500) NOT NULL DEFAULT '',
  `sub_total` varchar(20) NOT NULL DEFAULT '0',
  `delivery_expenses` varchar(20) NOT NULL DEFAULT '0',
  `name` varchar(50) NOT NULL DEFAULT '',
  `email` varchar(50) NOT NULL DEFAULT '',
  `country` varchar(50) NOT NULL DEFAULT '',
  `state` varchar(50) NOT NULL DEFAULT '',
  `local_government` varchar(50) NOT NULL DEFAULT '',
  `address` varchar(250) NOT NULL DEFAULT '',
  `phone` varchar(50) NOT NULL DEFAULT '',
  `delivery_option` int(5) NOT NULL DEFAULT '0',
  `payment_option` int(5) NOT NULL DEFAULT '0',
  `status` tinyint(1) NOT NULL DEFAULT '0',
  `date_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `cart_orders`
--

INSERT INTO `cart_orders` (`id`, `user_id`, `invoice_no`, `selected_items`, `sub_total`, `delivery_expenses`, `name`, `email`, `country`, `state`, `local_government`, `address`, `phone`, `delivery_option`, `payment_option`, `status`, `date_time`) VALUES
(1, 1, 'INV1', '33#1,45#1,1#3,24#4', '731000', '2500', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Nigeria', 'Lagos', 'Surulere', '7, Wosilat Aina Street, Orile Iganmu', '08088811560', 1, 1, 0, '2017-10-13 04:06:25'),
(2, 1, 'INV2', '69#1', '54000', '2500', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Nigeria', 'Lagos', 'Surulere', '7, Wosilat Aina Street, Orile Iganmu', '08088811560', 1, 1, 0, '2017-12-05 16:49:22'),
(3, 1, 'INV3', '70#1', '18000', '2500', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Nigeria', 'Lagos', 'Agege', '7, Oluwasola Street, Orile Agege', '08088811560', 1, 2, 1, '2017-12-05 16:51:25'),
(4, 1, 'INV4', '70#1', '18000', '0', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Nigeria', 'Akwa Ibom', 'Esit Eket', 'Sample address', '1516133233', 2, 3, 0, '2017-12-05 16:57:16'),
(5, 1, 'INV5', '9#1', '29000', '2500', 'Ishola Wasiu Ayobami', 'wasiuonline@gmail.com', 'Nigeria', 'Adamawa', 'Fufure', 'Sample address', '08088811560', 1, 2, 0, '2017-12-09 23:11:20'),
(6, 1, 'INV6', '9#1', '29000', '0', 'Ishola Wasiu Ayobami', 'wasiuonline@gmail.com', 'Nigeria', 'Lagos', 'Surulere', '7, Wosilat Aina Street, orile Iganmu', '08088811560', 2, 2, 1, '2017-12-10 05:11:40'),
(7, 1, 'INV7', '9#1', '29000', '2500', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Nigeria', 'Adamawa', 'Ganye', 'Sample', '054512330303', 1, 2, 0, '2017-12-12 08:32:46'),
(8, 1, 'INV8', '26#1', '40000', '0', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Nigeria', 'Akwa Ibom', 'Eket', 'Sample Address', '44552415251', 2, 2, 0, '2017-12-12 09:18:05'),
(9, 1, 'INV9', '68#1', '31000', '0', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Nigeria', 'Adamawa', 'Ganye', 'sample', '15165151151651516', 2, 2, 1, '2017-12-12 09:23:32');

-- --------------------------------------------------------

--
-- Table structure for table `category_types`
--

CREATE TABLE `category_types` (
  `id` int(10) NOT NULL,
  `type` varchar(100) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `category_types`
--

INSERT INTO `category_types` (`id`, `type`) VALUES
(1, 'Product'),
(2, 'Service');

-- --------------------------------------------------------

--
-- Table structure for table `delivery_options`
--

CREATE TABLE `delivery_options` (
  `id` int(10) NOT NULL,
  `delivery_option` varchar(100) NOT NULL DEFAULT '',
  `price` varchar(100) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `delivery_options`
--

INSERT INTO `delivery_options` (`id`, `delivery_option`, `price`) VALUES
(1, 'Merchant Delivery', '2500'),
(2, 'Customer Pickup', '0');

-- --------------------------------------------------------

--
-- Table structure for table `items`
--

CREATE TABLE `items` (
  `id` int(10) UNSIGNED NOT NULL,
  `cat_id` int(11) UNSIGNED NOT NULL DEFAULT '0',
  `item_condition` int(10) NOT NULL DEFAULT '0',
  `item_name` varchar(200) NOT NULL DEFAULT '',
  `item_slug` varchar(200) NOT NULL DEFAULT '',
  `item_price` int(11) UNSIGNED NOT NULL DEFAULT '0',
  `item_qty` int(11) UNSIGNED NOT NULL DEFAULT '0',
  `item_details` varchar(2000) NOT NULL DEFAULT '',
  `added_by` int(11) UNSIGNED NOT NULL DEFAULT '0',
  `date_added` datetime NOT NULL DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `items`
--

INSERT INTO `items` (`id`, `cat_id`, `item_condition`, `item_name`, `item_slug`, `item_price`, `item_qty`, `item_details`, `added_by`, `date_added`) VALUES
(1, 1, 1, 'BlackBerry Q10 Black', 'blackberry-q10-black', 45000, 20, '&lt;ul&gt; &lt;li&gt;Good condition&lt;/li&gt; &lt;li&gt;Affordable price&lt;/li&gt; &lt;li&gt;One(1) year guaranty&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-26 04:39:52'),
(2, 6, 1, 'Macbook Pro 15.4&rdquo;', 'macbook-pro-15-4', 430000, 20, '&lt;ul&gt; &lt;li&gt;4th Generation Intel&amp;reg; Quad Core&amp;trade; i7 2.2GHz(turbo boost to 3.4GHz) Processor;&lt;/li&gt; &lt;li&gt;15.4&amp;#39;&amp;#39; Widescreen Retina LED-backlit with IPS technology;&lt;/li&gt; &lt;li&gt;512GB SSD;&lt;/li&gt; &lt;li&gt;16GB DDR3 RAM&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-26 05:24:36'),
(3, 6, 1, 'Macbook Pro 15.4&rdquo;', 'macbook-pro-15-4-2', 330000, 20, '&lt;ul&gt; &lt;li&gt;4th Generation Intel&amp;reg; Quad Core&amp;trade; i7 &amp;nbsp;2.2GHz(turbo boost to 3.4GHz) Processor&lt;/li&gt; &lt;li&gt;15.4&amp;#39;&amp;#39; Widescreen Retina LED-backlit with IPS technology&lt;/li&gt; &lt;li&gt;256GB SSD&lt;/li&gt; &lt;li&gt;16GB DDR3 RAM&lt;/li&gt; &lt;li&gt;&amp;nbsp;Intel Pro Graphics Iris&lt;/li&gt; &lt;li&gt;WiFi&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-26 05:28:13'),
(4, 2, 2, 'Samsung Galaxy Grand', 'samsung-galaxy-grand', 26000, 10, '&lt;p&gt;&lt;strong&gt;Features&lt;/strong&gt;&lt;/p&gt; &lt;ul&gt; &lt;li&gt;2G Network: GSM 850 / 900 / 1800 / 1900&lt;/li&gt; &lt;li&gt;3G Network: HSDPA 850 / 900 / 1900 / 2100&lt;/li&gt; &lt;li&gt;4G Network:&lt;/li&gt; &lt;/ul&gt; &lt;p&gt;&lt;strong&gt;Display &amp;amp; Camera&lt;/strong&gt;&lt;/p&gt; &lt;ul&gt; &lt;li&gt;Primary&lt;/li&gt; &lt;li&gt;Secondary&lt;/li&gt; &lt;li&gt;Screen Type&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-26 05:37:57'),
(5, 2, 2, 'Samsung Galaxy Grand 2', 'samsung-galaxy-grand-2', 35000, 10, '&lt;p&gt;&lt;strong&gt;Features&lt;/strong&gt;&lt;/p&gt; &lt;ul&gt; &lt;li&gt;2G Network: GSM 850 / 900 / 1800 / 1900&lt;/li&gt; &lt;li&gt;3G Network: HSDPA 850 / 900 / 1900 / 2100&lt;/li&gt; &lt;li&gt;4G Network:&lt;/li&gt; &lt;/ul&gt; &lt;p&gt;&lt;strong&gt;Display &amp;amp; Camera&lt;/strong&gt;&lt;/p&gt; &lt;ul&gt; &lt;li&gt;Primary&lt;/li&gt; &lt;li&gt;Secondary&lt;/li&gt; &lt;li&gt;Screen Type&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-26 05:47:00'),
(6, 2, 2, 'Samsung Galaxy Note 2 N7100', 'samsung-galaxy-note-2-n7100', 45000, 50, '&lt;p&gt;&lt;strong&gt;Features&lt;/strong&gt;&lt;/p&gt; &lt;ul&gt; &lt;li&gt;2G Network: GSM 850 / 900 / 1800 / 1900&lt;/li&gt; &lt;li&gt;3G Network: HSDPA 850 / 900 / 1900 / 2100&lt;/li&gt; &lt;li&gt;4G Network:&lt;/li&gt; &lt;/ul&gt; &lt;p&gt;&lt;strong&gt;Display &amp;amp; Camera&lt;/strong&gt;&lt;/p&gt; &lt;ul&gt; &lt;li&gt;Primary&lt;/li&gt; &lt;li&gt;Secondary&lt;/li&gt; &lt;li&gt;Screen Type&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-26 19:14:47'),
(7, 2, 2, 'Samsung Galaxy Note 3', 'samsung-galaxy-note-3', 64000, 45, '&lt;p&gt;&lt;strong&gt;Features&lt;/strong&gt;&lt;/p&gt; &lt;ul&gt; &lt;li&gt;2G Network: GSM 850 / 900 / 1800 / 1900&lt;/li&gt; &lt;li&gt;3G Network: HSDPA 850 / 900 / 1900 / 2100&lt;/li&gt; &lt;li&gt;4G Network:&lt;/li&gt; &lt;/ul&gt; &lt;p&gt;&lt;strong&gt;Display &amp;amp; Camera&lt;/strong&gt;&lt;/p&gt; &lt;ul&gt; &lt;li&gt;Primary&lt;/li&gt; &lt;li&gt;Secondary&lt;/li&gt; &lt;li&gt;Screen Type&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-26 19:18:16'),
(8, 2, 2, 'Samsung Galaxy S Duos 2', 'samsung-galaxy-s-duos-2', 20000, 47, '&lt;p&gt;&lt;strong&gt;Features&lt;/strong&gt;&lt;/p&gt; &lt;ul&gt; &lt;li&gt;2G Network: GSM 850 / 900 / 1800 / 1900&lt;/li&gt; &lt;li&gt;3G Network: HSDPA 850 / 900 / 1900 / 2100&lt;/li&gt; &lt;li&gt;4G Network:&lt;/li&gt; &lt;/ul&gt; &lt;p&gt;&lt;strong&gt;Display &amp;amp; Camera&lt;/strong&gt;&lt;/p&gt; &lt;ul&gt; &lt;li&gt;Primary&lt;/li&gt; &lt;li&gt;Secondary&lt;/li&gt; &lt;li&gt;Screen Type&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-26 19:21:55'),
(9, 2, 2, 'Samsung Galaxy S3', 'samsung-salaxy-s3', 29000, 30, '&lt;p&gt;&lt;strong&gt;Features&lt;/strong&gt;&lt;/p&gt; &lt;ul&gt; &lt;li&gt;2G Network: GSM 850 / 900 / 1800 / 1900&lt;/li&gt; &lt;li&gt;3G Network: HSDPA 850 / 900 / 1900 / 2100&lt;/li&gt; &lt;li&gt;4G Network:&lt;/li&gt; &lt;/ul&gt; &lt;p&gt;&lt;strong&gt;Display &amp;amp; Camera&lt;/strong&gt;&lt;/p&gt; &lt;ul&gt; &lt;li&gt;Primary:&lt;/li&gt; &lt;li&gt;Secondary:&lt;/li&gt; &lt;li&gt;Screen Type:&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-26 19:24:29'),
(10, 2, 2, 'Samsung Galaxy S4', 'samsung-galaxy-s4', 43000, 45, '&lt;p&gt;&lt;strong&gt;Features&lt;/strong&gt;&lt;/p&gt; &lt;ul&gt; &lt;li&gt;2G Network: GSM 850 / 900 / 1800 / 1900&lt;/li&gt; &lt;li&gt;3G Network: HSDPA 850 / 900 / 1900 / 2100&lt;/li&gt; &lt;li&gt;4G Network:&lt;/li&gt; &lt;/ul&gt; &lt;p&gt;&lt;strong&gt;Display &amp;amp; Camera&lt;/strong&gt;&lt;/p&gt; &lt;ul&gt; &lt;li&gt;Primary:&lt;/li&gt; &lt;li&gt;Secondary:&lt;/li&gt; &lt;li&gt;Screen Type:&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-26 19:26:32'),
(11, 2, 2, 'Samsung Galaxy S4 Zoom', 'samsung-galaxy-s4-zoom', 42000, 46, '&lt;p&gt;&lt;strong&gt;Features&lt;/strong&gt;&lt;/p&gt; &lt;ul&gt; &lt;li&gt;2G Network: GSM 850 / 900 / 1800 / 1900&lt;/li&gt; &lt;li&gt;3G Network: HSDPA 850 / 900 / 1900 / 2100&lt;/li&gt; &lt;li&gt;4G Network:&lt;/li&gt; &lt;/ul&gt; &lt;p&gt;&lt;strong&gt;Display &amp;amp; Camera&lt;/strong&gt;&lt;/p&gt; &lt;ul&gt; &lt;li&gt;Primary:&lt;/li&gt; &lt;li&gt;Secondary:&lt;/li&gt; &lt;li&gt;Screen Type:&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-26 19:30:14'),
(12, 2, 2, 'Samsung Galaxy S5', 'samsung-galaxy-s5', 68000, 28, '&lt;p&gt;&lt;strong&gt;Features&lt;/strong&gt;&lt;/p&gt; &lt;ul&gt; &lt;li&gt;2G Network: GSM 850 / 900 / 1800 / 1900&lt;/li&gt; &lt;li&gt;3G Network: HSDPA 850 / 900 / 1900 / 2100&lt;/li&gt; &lt;li&gt;4G Network:&lt;/li&gt; &lt;/ul&gt; &lt;p&gt;&lt;strong&gt;Display &amp;amp; Camera&lt;/strong&gt;&lt;/p&gt; &lt;ul&gt; &lt;li&gt;Primary:&lt;/li&gt; &lt;li&gt;Secondary:&lt;/li&gt; &lt;li&gt;Screen Type:&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-26 19:35:02'),
(13, 3, 2, 'HTC One M7', 'htc-one-m7', 47000, 30, '&lt;p&gt;&lt;strong&gt;Features&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;2G Network: GSM 850 / 900 / 1800 / 1900&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;3G Network: HSDPA 850 / 900 / 1900 / 2100&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;4G Network:&amp;nbsp;&lt;br /&gt; &lt;strong&gt;Display &amp;amp; Camera&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Primary:&amp;nbsp;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Secondary:&amp;nbsp;&lt;/p&gt;', 1, '2017-09-26 19:37:48'),
(14, 3, 2, 'HTC One M8 Gold', 'htc-one-m8-gold', 75000, 30, '&lt;p&gt;&lt;strong&gt;Features&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;2G Network: GSM 850 / 900 / 1800 / 1900&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;3G Network: HSDPA 850 / 900 / 1900 / 2100&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;4G Network:&amp;nbsp;&lt;br /&gt; &lt;strong&gt;Display &amp;amp; Camera&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Primary:&amp;nbsp;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Secondary:&amp;nbsp;&lt;/p&gt;', 1, '2017-09-26 19:40:20'),
(15, 3, 2, 'HTC One M8 Grey / Silver', 'htc-one-m8-grey-silver', 73000, 27, '&lt;p&gt;&lt;strong&gt;Features&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;2G Network: GSM 850 / 900 / 1800 / 1900&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;3G Network: HSDPA 850 / 900 / 1900 / 2100&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;4G Network:&amp;nbsp;&lt;br /&gt; &lt;strong&gt;Display &amp;amp; Camera&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Primary:&amp;nbsp;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Secondary:&amp;nbsp;&lt;/p&gt;', 1, '2017-09-26 19:43:17'),
(16, 3, 2, 'HTC One Mini', 'htc-one-mini', 42000, 35, '&lt;p&gt;&lt;strong&gt;Features&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;2G Network: GSM 850 / 900 / 1800 / 1900&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;3G Network: HSDPA 850 / 900 / 1900 / 2100&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;4G Network:&amp;nbsp;&lt;br /&gt; &lt;strong&gt;Display &amp;amp; Camera&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Primary:&amp;nbsp;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Secondary:&amp;nbsp;&lt;/p&gt;', 1, '2017-09-26 19:45:37'),
(17, 3, 2, 'HTC One Mini 2', 'htc-one-mini-2', 45000, 32, '&lt;p&gt;&lt;strong&gt;Features&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;2G Network: GSM 850 / 900 / 1800 / 1900&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;3G Network: HSDPA 850 / 900 / 1900 / 2100&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;4G Network:&amp;nbsp;&lt;br /&gt; &lt;strong&gt;Display &amp;amp; Camera&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Primary:&amp;nbsp;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Secondary:&amp;nbsp;&lt;/p&gt;', 1, '2017-09-26 19:47:34'),
(18, 3, 2, 'HTC One Mini 2 Gold', 'htc-one-mini-2-gold', 46000, 35, '&lt;p&gt;&lt;strong&gt;Features&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;2G Network: GSM 850 / 900 / 1800 / 1900&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;3G Network: HSDPA 850 / 900 / 1900 / 2100&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;4G Network:&amp;nbsp;&lt;br /&gt; &lt;strong&gt;Display &amp;amp; Camera&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Primary:&amp;nbsp;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Secondary:&amp;nbsp;&lt;/p&gt;', 1, '2017-09-26 22:30:44'),
(19, 3, 2, 'HTC One S', 'htc-one-s', 24000, 40, '&lt;p&gt;&lt;strong&gt;Features&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;2G Network: GSM 850 / 900 / 1800 / 1900&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;3G Network: HSDPA 850 / 900 / 1900 / 2100&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;4G Network:&amp;nbsp;&lt;br /&gt; &lt;strong&gt;Display &amp;amp; Camera&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Primary:&amp;nbsp;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Secondary:&amp;nbsp;&lt;/p&gt;', 1, '2017-09-26 22:34:01'),
(20, 3, 2, 'HTC One XL', 'htc-one-xl', 36000, 25, '&lt;p&gt;&lt;strong&gt;Features&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;2G Network: GSM 850 / 900 / 1800 / 1900&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;3G Network: HSDPA 850 / 900 / 1900 / 2100&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;4G Network:&amp;nbsp;&lt;br /&gt; &lt;strong&gt;Display &amp;amp; Camera&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Primary:&amp;nbsp;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Secondary:&amp;nbsp;&lt;/p&gt;', 1, '2017-09-26 22:35:44'),
(21, 4, 2, 'Sony Vaio S12C7E/B', 'sony-vaio-s12c7e-b', 250000, 40, '&lt;ul&gt; &lt;li&gt;Sony Vaio S12C7E/B- Intel&amp;reg; CoreTM i3-350M 2.4GHz Processor&lt;/li&gt; &lt;li&gt;13.3&amp;quot; HD LED BV Screen&lt;/li&gt; &lt;li&gt;NVIDIA&amp;reg; GeForce&amp;reg; 310M GPU(512MB dedicated)&lt;/li&gt; &lt;li&gt;6GB DDR3 RAM&lt;/li&gt; &lt;li&gt;500GB HDD&lt;/li&gt; &lt;li&gt;DVD RW&lt;/li&gt; &lt;li&gt;6C Battery&lt;/li&gt; &lt;li&gt;WiFi 802.11bgn&lt;/li&gt; &lt;li&gt;Blue Tooth&lt;/li&gt; &lt;li&gt;Webcam with Integrated Microphone&lt;/li&gt; &lt;li&gt;Win7 Pro&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-26 22:39:46'),
(22, 4, 2, 'Sony Xperia Z1 Compact', 'sony-xperia-z1-compact', 46000, 28, '&lt;p&gt;&lt;strong&gt;Features&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;2G Network: GSM 850 / 900 / 1800 / 1900&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;3G Network: HSDPA 850 / 900 / 1900 / 2100&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;4G Network:&amp;nbsp;&lt;br /&gt; &lt;strong&gt;Display &amp;amp; Camera&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Primary:&amp;nbsp;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Secondary:&amp;nbsp;&lt;/p&gt;', 1, '2017-09-26 22:42:50'),
(23, 4, 2, 'Sony Xperia Z2', 'sony-xperia-z2', 58000, 30, '&lt;p&gt;&lt;strong&gt;Features&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;2G Network: GSM 850 / 900 / 1800 / 1900&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;3G Network: HSDPA 850 / 900 / 1900 / 2100&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;4G Network:&amp;nbsp;&lt;br /&gt; &lt;strong&gt;Display &amp;amp; Camera&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Primary:&amp;nbsp;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Secondary:&amp;nbsp;&lt;/p&gt;', 1, '2017-09-26 22:45:09'),
(24, 5, 2, 'Nokia Lumia 930', 'nokia-lumia-930', 59000, 35, '&lt;p&gt;&lt;strong&gt;Features&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;2G Network: GSM 850 / 900 / 1800 / 1900&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;3G Network: HSDPA 850 / 900 / 1900 / 2100&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;4G Network:&amp;nbsp;&lt;br /&gt; &lt;strong&gt;Display &amp;amp; Camera&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Primary:&amp;nbsp;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Secondary:&amp;nbsp;&lt;/p&gt;', 1, '2017-09-26 22:47:39'),
(25, 6, 2, 'Apple IPhone 4 16GB', 'apple-iphone-4-16gb', 34000, 20, '&lt;p&gt;&lt;strong&gt;Features&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;2G Network: GSM 850 / 900 / 1800 / 1900&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;3G Network: HSDPA 850 / 900 / 1900 / 2100&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;4G Network:&amp;nbsp;&lt;br /&gt; &lt;strong&gt;Display &amp;amp; Camera&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Primary:&amp;nbsp;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Secondary:&amp;nbsp;&lt;/p&gt;', 1, '2017-09-26 22:52:54'),
(26, 6, 2, 'Apple IPhone 4S 32GB', 'apple-iphone-4s-32gb', 40000, 28, '&lt;p&gt;&lt;strong&gt;Features&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;2G Network: GSM 850 / 900 / 1800 / 1900&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;3G Network: HSDPA 850 / 900 / 1900 / 2100&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;4G Network:&amp;nbsp;&lt;br /&gt; &lt;strong&gt;Display &amp;amp; Camera&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Primary:&amp;nbsp;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Secondary:&amp;nbsp;&lt;/p&gt;', 1, '2017-09-27 00:20:11'),
(27, 6, 2, 'Apple IPhone 5 16GB', 'apple-iphone-5-16gb', 57000, 40, '&lt;p&gt;&lt;strong&gt;Features&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;2G Network: GSM 850 / 900 / 1800 / 1900&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;3G Network: HSDPA 850 / 900 / 1900 / 2100&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;4G Network:&amp;nbsp;&lt;br /&gt; &lt;strong&gt;Display &amp;amp; Camera&lt;/strong&gt;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Primary:&amp;nbsp;&lt;br /&gt; &amp;bull;&amp;nbsp; &amp;nbsp;Secondary:&amp;nbsp;&lt;/p&gt;', 1, '2017-09-27 00:26:16'),
(28, 6, 1, 'Macbook Pro 13.3&rdquo;', 'macbook-pro-13-3', 290000, 24, '&lt;ul&gt; &lt;li&gt;4th Generation Intel&amp;reg; Quad Core&amp;trade; i5&lt;/li&gt; &lt;li&gt;13.3&amp;#39;&amp;#39; Widescreen Retina LED-backlit with IPS technology&lt;/li&gt; &lt;li&gt;256GB SSD&lt;/li&gt; &lt;li&gt;8GB DDR3 RAM&lt;/li&gt; &lt;li&gt;&amp;nbsp;Intel Pro Graphics Iris&lt;/li&gt; &lt;li&gt;WiFi 802.11bgn&lt;/li&gt; &lt;li&gt;Backlit keyboard&lt;/li&gt; &lt;li&gt;Built in F&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 04:55:43'),
(29, 6, 1, 'Macbook Pro 13.3&rdquo;', 'macbook-pro-13-3-2', 220000, 25, '&lt;ul&gt; &lt;li&gt;4th Generation Intel&amp;reg; Quad Core&amp;trade; i5&lt;/li&gt; &lt;li&gt;15.4&amp;#39;&amp;#39; Widescreen Retina LED-backlit with IPS technology&lt;/li&gt; &lt;li&gt;128GB SSD&lt;/li&gt; &lt;li&gt;4GB DDR3 RAM&lt;/li&gt; &lt;li&gt;&amp;nbsp;Intel Pro Graphics Iris&lt;/li&gt; &lt;li&gt;WiFi 802.11bgn&lt;/li&gt; &lt;li&gt;Backlit keyboard&lt;/li&gt; &lt;li&gt;Built in F&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 04:57:34'),
(30, 6, 1, 'Macbook Pro 13.3&rdquo;', 'macbook-pro-13-3-3', 245000, 25, '&lt;ul&gt; &lt;li&gt;4th Generation Intel&amp;reg; Quad Core&amp;trade; i5&lt;/li&gt; &lt;li&gt;13,3&amp;#39;&amp;#39; Widescreen Retina LED-backlit with IPS technology&lt;/li&gt; &lt;li&gt;128GB SSD&lt;/li&gt; &lt;li&gt;8GB DDR3 RAM&lt;/li&gt; &lt;li&gt;WiFi 802.11bgn&lt;/li&gt; &lt;li&gt;Backlit keyboard&lt;/li&gt; &lt;li&gt;Built in FaceTime HD Camera&lt;/li&gt; &lt;li&gt;Mac OS&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 04:59:16'),
(31, 6, 1, 'Macbook Air 11&rdquo;', 'macbook-air-11', 200000, 26, '&lt;ul&gt; &lt;li&gt;4th Generation Intel&amp;reg; Quad Core&amp;trade; i5&lt;/li&gt; &lt;li&gt;11&amp;#39;&amp;#39; &amp;nbsp;LED-backlit with IPS technology&lt;/li&gt; &lt;li&gt;128GB SSD&lt;/li&gt; &lt;li&gt;4GB DDR3 RAM&lt;/li&gt; &lt;li&gt;WiFi 802.11bgn&lt;/li&gt; &lt;li&gt;Backlit keyboard&lt;/li&gt; &lt;li&gt;Built in FaceTime HD Camera&lt;/li&gt; &lt;li&gt;Mac OS&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 05:01:30'),
(32, 6, 1, 'Macbook Air 13.3&rdquo;', 'macbook-air-13-3', 215000, 32, '&lt;ul&gt; &lt;li&gt;4th Generation Intel&amp;reg; Quad Core&amp;trade; i5&lt;/li&gt; &lt;li&gt;13.3&amp;#39;&amp;#39; &amp;nbsp;LED-backlit with IPS technology&lt;/li&gt; &lt;li&gt;128GB SSD&lt;/li&gt; &lt;li&gt;4GB DDR3 RAM&lt;/li&gt; &lt;li&gt;WiFi 802.11bgn&lt;/li&gt; &lt;li&gt;Backlit keyboard&lt;/li&gt; &lt;li&gt;Built in FaceTime HD Camera&lt;/li&gt; &lt;li&gt;Mac OS&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 05:03:21'),
(33, 6, 1, 'Macbook Air 13.3&rdquo;', 'macbook-air-13-3', 240000, 26, '&lt;ul&gt; &lt;li&gt;4th Generation Intel&amp;reg; Quad Core&amp;trade; i5&lt;/li&gt; &lt;li&gt;11&amp;#39;&amp;#39; &amp;amp;nbsp;LED-backlit with IPS technology&lt;/li&gt; &lt;li&gt;256GB SSD&lt;/li&gt; &lt;li&gt;4GB DDR3 RAM&lt;/li&gt; &lt;li&gt;WiFi 802.11bgn&lt;/li&gt; &lt;li&gt;Backlit keyboard&lt;/li&gt; &lt;li&gt;Built in FaceTime HD Camera&lt;/li&gt; &lt;li&gt;Mac OS&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 05:10:24'),
(34, 7, 1, 'Hp 15-R105NIA/HP 15-R111NIA', 'hp-15-r105nia-hp-15-r111nia', 73000, 27, '&lt;ul&gt; &lt;li&gt;Hp 15-R105NIA/HP 15-R111NIA -Intel&amp;reg; Pentium&amp;reg; N3540 with Intel HD Graphics (2.16GHz, 2 MB cache, 4 cores)&lt;/li&gt; &lt;li&gt;15.6 HD BV LED-backlit Display&lt;/li&gt; &lt;li&gt;Intel HD Graphics (up to 1.65 GB)&lt;/li&gt; &lt;li&gt;4 GB DDR3 RAM&lt;/li&gt; &lt;li&gt;500 GB 5400 rpm HDD&lt;/li&gt; &lt;li&gt;SuperMulti 8X DVD&amp;plusmn;RW&lt;/li&gt; &lt;li&gt;4 Cell Battery&lt;/li&gt; &lt;li&gt;Wifi&lt;/li&gt; &lt;li&gt;Web Cam&lt;/li&gt; &lt;li&gt;Win 8&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 05:15:32'),
(35, 7, 1, 'Hp 15-R011DX', 'hp-15-r011dx', 72000, 23, '&lt;ul&gt; &lt;li&gt;Hp 15-R011DX -Intel Pentium N3520 with Intel HD Graphics (2.17GHz, 2 MB cache, 4 cores)&lt;/li&gt; &lt;li&gt;15.6 HD BV LED- backlit Display&lt;/li&gt; &lt;li&gt;Intel HD Graphics (up to 1.65 GB)&lt;/li&gt; &lt;li&gt;4 GB DDR3 RAM&lt;/li&gt; &lt;li&gt;750 GB 5400 rpm HDD&lt;/li&gt; &lt;li&gt;SuperMulti 8X DVD&amp;plusmn;RW&lt;/li&gt; &lt;li&gt;3 Cell Battery&lt;/li&gt; &lt;li&gt;WiFi 802.11 bgn&lt;/li&gt; &lt;li&gt;DVD burner&lt;/li&gt; &lt;li&gt;Web Cam&lt;/li&gt; &lt;li&gt;Bluetooth&lt;/li&gt; &lt;li&gt;Win 8.1 64&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 05:18:54'),
(36, 7, 1, 'HP Pavilion 15-N217nr', 'hp-pavilion-15-n217nr', 90000, 25, '&lt;ul&gt; &lt;li&gt;HP Pavilion 15-N217nr - 2.1 GHz AMD Quad-Core&amp;nbsp; &amp;nbsp;A6- 5200M Accelerated Processor&lt;/li&gt; &lt;li&gt;15.6 HD BV LED-backlit touch screen Display&lt;/li&gt; &lt;li&gt;AMD Radeon HD 8400 graphics&lt;/li&gt; &lt;li&gt;4GB DDR-3 RAM&lt;/li&gt; &lt;li&gt;750GB HDD&lt;/li&gt; &lt;li&gt;DVD RW&lt;/li&gt; &lt;li&gt;4Cell Battery&lt;/li&gt; &lt;li&gt;WiFi 802.11 bgn&lt;/li&gt; &lt;li&gt;Web Cam + Mic&lt;/li&gt; &lt;li&gt;blutooth&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 05:22:21'),
(37, 7, 1, 'Hp 255 G2', 'hp-255-g2', 62000, 30, '&lt;ul&gt; &lt;li&gt;Hp 255 G2 -AMD A4-5000 Quad core Accelerated Processor 1.5GHz 2MB (L2 Cache)&lt;/li&gt; &lt;li&gt;15.6 HD BV LED- backlit Display&lt;/li&gt; &lt;li&gt;AMD Radeon Graphics&lt;/li&gt; &lt;li&gt;2 GB DDR3 RAM&lt;/li&gt; &lt;li&gt;500 GB 5400 rpm HDD&lt;/li&gt; &lt;li&gt;SuperMulti 8X DVD&amp;plusmn;RW&lt;/li&gt; &lt;li&gt;4 Cell Battery&lt;/li&gt; &lt;li&gt;WiFi 802.11 bgn&lt;/li&gt; &lt;li&gt;Bluetooth&lt;/li&gt; &lt;li&gt;Web Cam + Mic&lt;/li&gt; &lt;li&gt;Win8.1 64&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 05:25:19'),
(38, 7, 1, 'Hp 250 G3', 'hp-250-g3', 76000, 24, '&lt;ul&gt; &lt;li&gt;Hp 250 G3 -Intel&amp;reg; Pentium&amp;reg;N3510 Quad Core with Intel HD Graphics (2 GHz, 2 MB cache, 4 cores)&lt;/li&gt; &lt;li&gt;15.6 HD BV LED-backlit Display&lt;/li&gt; &lt;li&gt;Intel HD Graphics (up to 1.65 GB)&lt;/li&gt; &lt;li&gt;4 GB DDR3 RAM&lt;/li&gt; &lt;li&gt;500 GB 5400 rpm HDD&lt;/li&gt; &lt;li&gt;SuperMulti 8X DVD&amp;plusmn;RW&lt;/li&gt; &lt;li&gt;4 Cell Battery&lt;/li&gt; &lt;li&gt;WiFi 802.11&lt;/li&gt; &lt;li&gt;Webcam&lt;/li&gt; &lt;li&gt;Bluetooth&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 05:27:59'),
(39, 7, 1, 'Hp 250 G3', 'hp-250-g3-2', 87000, 27, '&lt;ul&gt; &lt;li&gt;Hp 250 G3 -Intel CoreTM i3-4005U with Intel HD Graphics 4400 (1.7 GHz, 3 MB cache, 2 cores)&lt;/li&gt; &lt;li&gt;15.6 HD BV LED-backlit Display&lt;/li&gt; &lt;li&gt;Intel HD Graphics&lt;/li&gt; &lt;li&gt;4 GB DDR3 RAM&lt;/li&gt; &lt;li&gt;500 GB 5400 rpm HDD&lt;/li&gt; &lt;li&gt;SuperMulti 8X DVD&amp;plusmn;RW&lt;/li&gt; &lt;li&gt;3 Cell Battery&lt;/li&gt; &lt;li&gt;WiFi 802.11 bgn&lt;/li&gt; &lt;li&gt;Web Cam + Mic&lt;/li&gt; &lt;li&gt;BLUETOOTH&lt;/li&gt; &lt;li&gt;Windows 8.1&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 05:30:38'),
(40, 7, 1, 'HP ElitePad 900 G1 Tablet', 'hp-elitepad-900-g1-tablet', 108000, 24, '&lt;ul&gt; &lt;li&gt;HP ElitePad 900 G1 Tablet-Intel&amp;reg; Atom&amp;reg; Z2760 (1.5 GHz, up to 1.8 GHz using Intel Burst Technology and Intel Hyper-Threading Technology)&lt;/li&gt; &lt;li&gt;10.1&amp;quot; diagonal WXGA wide- viewing angle Multi-touch Display&lt;/li&gt; &lt;li&gt;Intel HD Graphics&lt;/li&gt; &lt;li&gt;2GB DDR-3 RAM&lt;/li&gt; &lt;li&gt;64GB SSD&lt;/li&gt; &lt;li&gt;2Cell Battery&lt;/li&gt; &lt;li&gt;HP hs3120 HSPA+ Mobile Broadband&lt;/li&gt; &lt;li&gt;Web Cam&lt;/li&gt; &lt;li&gt;bluetooth 4.0&lt;/li&gt; &lt;li&gt;Wind 8 Pro 32&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 05:41:38'),
(41, 7, 1, 'HP ENVY touchsmart 15-K167cl', 'hp-envy-touchsmart-15-k167cl', 155000, 23, '&lt;ul&gt; &lt;li&gt;HP ENVY touchsmart 15-K167cl -2.5 GHz 4th generation Intel Core i7-4710HQ Processor with Turbo Boost up to 3.5GHz&lt;/li&gt; &lt;li&gt;15.6-inch diagonal HD BrightView LED-backlit touchscreen display&lt;/li&gt; &lt;li&gt;Intel HD graphics 4600 with up to 1792MB total graphics memory&lt;/li&gt; &lt;li&gt;8GB&amp;nbsp;RAM&lt;/li&gt; &lt;li&gt;1TB HDD&lt;/li&gt; &lt;li&gt;Webcam&lt;/li&gt; &lt;li&gt;Bluetooth&lt;/li&gt; &lt;li&gt;Fingerprint&lt;/li&gt; &lt;li&gt;Beats Audio&lt;/li&gt; &lt;li&gt;Win 8.1 64 bits&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 05:45:07'),
(42, 7, 1, 'HP ENVY touchsmart 15-K163cl', 'ht-envy-touchsmart-15-k163cl', 165000, 21, '&lt;ul&gt; &lt;li&gt;HP ENVY touchsmart 15-K163cl -2.5 GHz 4th generation Intel Core i7-4710HQ Processor with Turbo Boost up to 3.5GHz&lt;/li&gt; &lt;li&gt;15.6-inch diagonal HD BrightView LED-backlit touchscreen display&lt;/li&gt; &lt;li&gt;Intel HD graphics 4600 with up to 1792MB total graphics memory&lt;/li&gt; &lt;li&gt;12GB&amp;nbsp;RAM&lt;/li&gt; &lt;li&gt;1TB HDD&lt;/li&gt; &lt;li&gt;Webcam+Mic&lt;/li&gt; &lt;li&gt;Finger print&lt;/li&gt; &lt;li&gt;Beats Audio&lt;/li&gt; &lt;li&gt;Bluetooth&lt;/li&gt; &lt;li&gt;Windows 8.1 64&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 05:48:13'),
(43, 7, 1, 'HP Pavilion 15-P100DX', 'hp-pavilion-15-p100dx', 140000, 26, '&lt;ul&gt; &lt;li&gt;HP Pavilion 15-P100DX - 2.0GHz 4th generation Intel&amp;reg; CoreTM i7-4510U processor (with SC Turbo Boost up to 3.1GHz)&lt;/li&gt; &lt;li&gt;15.6-inch diagonal HD BrightView LED-backlit display&lt;/li&gt; &lt;li&gt;Intel HD graphics 4400 with upto 1792MB total grahics memory&lt;/li&gt; &lt;li&gt;6GB DDR3 RAM&lt;/li&gt; &lt;li&gt;750GB HDD&lt;/li&gt; &lt;li&gt;Webcam&lt;/li&gt; &lt;li&gt;Bluetooth&lt;/li&gt; &lt;li&gt;Beats Audio&lt;/li&gt; &lt;li&gt;Win 8 64bits&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 05:55:05'),
(44, 7, 1, 'HP Pavilion TouchSmart 11-e101sa', 'hp-pavilion-touchsmart-11-e101sa', 78000, 35, '&lt;ul&gt; &lt;li&gt;HP Pavilion TouchSmart 11-e101sa - AMD A4-1250 Dual Core (1GHz, 1MB Cache)&lt;/li&gt; &lt;li&gt;11.6inch diagonal HD LED- backlit touchscreen display&lt;/li&gt; &lt;li&gt;AMD Radeon HD 8210 Graphics&lt;/li&gt; &lt;li&gt;8GB DDR3 RAM&lt;/li&gt; &lt;li&gt;500GB HDD&lt;/li&gt; &lt;li&gt;3C BATTERY&lt;/li&gt; &lt;li&gt;WiFi 802.11bgn&lt;/li&gt; &lt;li&gt;Webcam + Mic&lt;/li&gt; &lt;li&gt;Bluetooth&lt;/li&gt; &lt;li&gt;Windows 8.1&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 05:59:47'),
(45, 7, 1, 'Hp Probook 450 G2', 'hp-probook-450-g2', 120000, 28, '&lt;ul&gt; &lt;li&gt;HP ProBook 450 G2 -Intel&amp;reg; CoreTM i3-4030U with Intel HD Graphics 4400 (1.9 GHz, 3 MB cache, 2 cores)&lt;/li&gt; &lt;li&gt;15.6 HD LED AG Display&lt;/li&gt; &lt;li&gt;Intel HD Graphics 4000&lt;/li&gt; &lt;li&gt;4GB DDR-3 RAM&lt;/li&gt; &lt;li&gt;500GB HDD&lt;/li&gt; &lt;li&gt;DVD+/-RW SuperMulti DL&lt;/li&gt; &lt;li&gt;Wifi 802.11b/g/n&lt;/li&gt; &lt;li&gt;Webcam + Mic&lt;/li&gt; &lt;li&gt;Bluetooth&lt;/li&gt; &lt;li&gt;Win 7 Pro 64 with Win 8 Pro License&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 06:05:10'),
(46, 7, 1, 'HP ProBook 430 G1', 'hp-probook-430-g1', 105000, 30, '&lt;ul&gt; &lt;li&gt;HP ProBook 430 G1 - Intel Core i3 4005U - 1.7 GHz, and Intel HD Graphics 4400&lt;/li&gt; &lt;li&gt;13.3 HD LED AG Display&lt;/li&gt; &lt;li&gt;Intel HD Graphics 4000&lt;/li&gt; &lt;li&gt;4GB DDR-3 RAM&lt;/li&gt; &lt;li&gt;500GB HDD&lt;/li&gt; &lt;li&gt;Wifi 802.11b/g/n&lt;/li&gt; &lt;li&gt;Webcam + Mic&lt;/li&gt; &lt;li&gt;Bluetooth&lt;/li&gt; &lt;li&gt;4C Battery&lt;/li&gt; &lt;li&gt;Windows 8.1&lt;/li&gt; &lt;li&gt;1 Year Warranty&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 06:09:09'),
(47, 7, 1, 'Hp Split 13 - f010dxx2 PC', 'hp-split-13-f010dxx2-pc', 65000, 26, '&lt;ul&gt; &lt;li&gt;Hp Split 13 - f010dxx2 PC - 4th Generation Intel core i5- 4202Y Processor (1.6GHz upto 2.0GHz)&lt;/li&gt; &lt;li&gt;13.3 HD BV LED- backlit Display&lt;/li&gt; &lt;li&gt;Intel HD Graphics 4000&lt;/li&gt; &lt;li&gt;4 GB DDR3 RAM&lt;/li&gt; &lt;li&gt;128 SSD m SATA&lt;/li&gt; &lt;li&gt;3 Cell Battery&lt;/li&gt; &lt;li&gt;WiFi 802.11 bgn&lt;/li&gt; &lt;li&gt;Web Cam + Mic&lt;/li&gt; &lt;li&gt;Bluetooth&lt;/li&gt; &lt;li&gt;Win 8 64&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 06:14:14'),
(48, 8, 1, 'Dell Inspiron 15 - 3541', 'dell-inspiron-15-3541', 59000, 27, '&lt;ul&gt; &lt;li&gt;Dell Inspiron 15-3541-AMD E1-6010 APU WITH RADEON R2 GRAPHICS&lt;/li&gt; &lt;li&gt;15.6&amp;#39;&amp;#39; HD WLED Display&lt;/li&gt; &lt;li&gt;Intel&amp;reg; HD Graphics&lt;/li&gt; &lt;li&gt;2GB DDR-3 RAM&lt;/li&gt; &lt;li&gt;500GB HD&lt;/li&gt; &lt;li&gt;DVD RW&lt;/li&gt; &lt;li&gt;4 Cell Battery&lt;/li&gt; &lt;li&gt;WiFi 802.11 bgn&lt;/li&gt; &lt;li&gt;Web Cam + Mic&lt;/li&gt; &lt;li&gt;Bluetooth 4.0&lt;/li&gt; &lt;li&gt;Windows 8.1&lt;/li&gt; &lt;li&gt;1 year warranty&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 06:18:33'),
(49, 8, 1, 'Dell Inspiron 3442', 'dell-inspiron-3442', 75000, 26, '&lt;ul&gt; &lt;li&gt;DellInspiron3442-IntelPentium2127U Processor 1.86GHz&lt;/li&gt; &lt;li&gt;14.0&amp;#39;&amp;#39; HD WLED Display&lt;/li&gt; &lt;li&gt;Intel&amp;reg; HD Graphics&lt;/li&gt; &lt;li&gt;4GB DDR-3 RAM&lt;/li&gt; &lt;li&gt;500GB HD&lt;/li&gt; &lt;li&gt;DVD RW&lt;/li&gt; &lt;li&gt;4 Cell Battery&lt;/li&gt; &lt;li&gt;WiFi 802.11 bgn&lt;/li&gt; &lt;li&gt;Web Cam + Mic&lt;/li&gt; &lt;li&gt;Bluetooth&lt;/li&gt; &lt;li&gt;Windows 8&lt;/li&gt; &lt;li&gt;1 year warranty&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 06:22:48'),
(50, 8, 1, 'Dell Lattitude 3540', 'dell-lattitude-3540', 153000, 25, '&lt;ul&gt; &lt;li&gt;Dell Lattitude 3540 - Intel Core I5-4200U(turbo boost to 2.6GHz) Processor&lt;/li&gt; &lt;li&gt;15.6&amp;#39;&amp;#39; HD WLED Display&lt;/li&gt; &lt;li&gt;AMD Radeon HD 8730M (2GB dedicated) Graphics&lt;/li&gt; &lt;li&gt;4GB DDR- 3 RAM&lt;/li&gt; &lt;li&gt;500GB HDD&lt;/li&gt; &lt;li&gt;DVD RW&lt;/li&gt; &lt;li&gt;6 Cell Battery&lt;/li&gt; &lt;li&gt;WiFi 802.11 bgn&lt;/li&gt; &lt;li&gt;Web Cam + Mic&lt;/li&gt; &lt;li&gt;bluetooth&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 06:27:58'),
(51, 8, 1, 'Dell Inspiron 15R', 'dell-inspiron-15r', 165000, 30, '&lt;ul&gt; &lt;li&gt;Dell Inspiron 15R- Intel Core I7-3537U 2.0GHz (turbo boost to 3.1GHz)Processor&lt;/li&gt; &lt;li&gt;15.6&amp;#39;&amp;#39; HD WLED Touch Screen Display&lt;/li&gt; &lt;li&gt;NVIDIA GeForce GT 820M (2 GB DDR3 dedicated)&lt;/li&gt; &lt;li&gt;16GB DDR-3 RAM&lt;/li&gt; &lt;li&gt;1TB HDD&lt;/li&gt; &lt;li&gt;DVD+/-RW Drive&lt;/li&gt; &lt;li&gt;6 Cell Battery&lt;/li&gt; &lt;li&gt;WiFi 802.11 bgn&lt;/li&gt; &lt;li&gt;Web Cam + Mic&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 06:32:04'),
(52, 9, 1, 'Asus X200MA Netbook', 'asus-x200ma-netbook', 56000, 25, '&lt;ul&gt; &lt;li&gt;Asus X200MA-Intel Celeron 1007U 1.3Ghz Processor&lt;/li&gt; &lt;li&gt;11.6inch diagonal HD LED-backlit display&lt;/li&gt; &lt;li&gt;Integrated Intel&amp;reg; HD Graphics&lt;/li&gt; &lt;li&gt;2GB DDR3 RAM&lt;/li&gt; &lt;li&gt;500GB HDD&lt;/li&gt; &lt;li&gt;3C BATTERY&lt;/li&gt; &lt;li&gt;WiFi 802.11bgn&lt;/li&gt; &lt;li&gt;Webcam + Mic&lt;/li&gt; &lt;li&gt;Bluetooth&lt;/li&gt; &lt;li&gt;Windows 8.1&lt;/li&gt; &lt;li&gt;2 years warranty&lt;/li&gt; &lt;li&gt;Colors: red, blue&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 06:38:57'),
(53, 10, 1, 'Lenovo G50-70', 'lenovo-g50-70', 54000, 24, '&lt;ul&gt; &lt;li&gt;Lenovo G50-70 -Intel&amp;reg; Celeron&amp;reg;2957U with Intel HD Graphics (1.4 GHz, 1 MB cache, 2 cores)&lt;/li&gt; &lt;li&gt;15.6 HD BV LED- backlit Display&lt;/li&gt; &lt;li&gt;2 GB DDR3 RAM&lt;/li&gt; &lt;li&gt;500 GB 5400 rpm HDD&lt;/li&gt; &lt;li&gt;SuperMulti 8X DVD&amp;plusmn;RW&lt;/li&gt; &lt;li&gt;3 Cell Battery&lt;/li&gt; &lt;li&gt;WiFi 802.11 bgn&lt;/li&gt; &lt;li&gt;Bluetooth&lt;/li&gt; &lt;li&gt;Web Cam + Mic&lt;/li&gt; &lt;li&gt;FreeDOS&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 07:43:25'),
(54, 10, 1, 'Lenovo G40-30', 'lenovo-g40-30', 54000, 26, '&lt;ul&gt; &lt;li&gt;Lenovo G40-30 -Intel&amp;reg; Celeron&amp;reg; Processor N2840 (1M Cache, 2.16GHz up to 2.58 GHz)&lt;/li&gt; &lt;li&gt;14.0 HD BV LED-backlit Display&lt;/li&gt; &lt;li&gt;4 GB DDR3 RAM&lt;/li&gt; &lt;li&gt;500 GB 5400 rpm HDD&lt;/li&gt; &lt;li&gt;SuperMulti 8X DVD&amp;plusmn;RW&lt;/li&gt; &lt;li&gt;4 Cell Battery&lt;/li&gt; &lt;li&gt;WiFi 802.11 bgn&lt;/li&gt; &lt;li&gt;Web Cam + Mic&lt;/li&gt; &lt;li&gt;Bluetooth&lt;/li&gt; &lt;li&gt;Freedos&lt;/li&gt; &lt;li&gt;1 Year Guaranty&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 07:48:28'),
(55, 11, 1, 'Toshiba Satellite C50-B892', 'toshiba-satellite-c50-b892', 59000, 24, '&lt;ul&gt; &lt;li&gt;Toshiba C50 --Intel&amp;reg; Celeron&amp;reg; N2830 with Intel HD Graphics (2.16 GHz, 1 MB cache, 2 cores)&lt;/li&gt; &lt;li&gt;15.6&amp;#39;&amp;#39; HD TruBrite&amp;reg; LED Backlit display&lt;/li&gt; &lt;li&gt;Intel&amp;reg; HD Graphics&lt;/li&gt; &lt;li&gt;2GB DDR-3 RAM&lt;/li&gt; &lt;li&gt;500GB HDD&lt;/li&gt; &lt;li&gt;DVD RW&lt;/li&gt; &lt;li&gt;4 Cell Battery&lt;/li&gt; &lt;li&gt;WiFi 802.11 bgn&lt;/li&gt; &lt;li&gt;Web Cam + Mic&lt;/li&gt; &lt;li&gt;Bluetooth&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 07:53:27'),
(56, 11, 1, 'Toshiba Satellite Pro R50-B-12V', 'toshiba-satellite-pro-r50-b-12v', 110000, 30, '&lt;ul&gt; &lt;li&gt;Toshiba Satellite Pro R50-B-12V- Intel Core i5 (4th Gen) 4210U / 1.7 GHz ( 2.7 GHz ) / 3 MB Cache&lt;/li&gt; &lt;li&gt;4 GB DDR3L&lt;/li&gt; &lt;li&gt;500 GB HDD / 5400 rpm&lt;/li&gt; &lt;li&gt;15.6&amp;quot; LED backlight 1366 x 768 / HD&lt;/li&gt; &lt;li&gt;Intel HD Graphics 4400&lt;/li&gt; &lt;li&gt;Bluetooth 4.0 LE&lt;/li&gt; &lt;li&gt;802.11ac&lt;/li&gt; &lt;li&gt;Gigabit Ethernet&lt;/li&gt; &lt;li&gt;DVD Sup&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 07:55:42'),
(57, 12, 1, 'HP ElitePad 900 G1 Tablet', 'hp-elitepad-900-g1-tablet', 82000, 25, '&lt;ul&gt; &lt;li&gt;HP ElitePad 900 G1 Tablet-Intel&amp;reg; Atom&amp;reg; Z2760 (1.5 GHz, up to 1.8 GHz using Intel Burst Technology and Intel Hyper-Threading Technology)&lt;/li&gt; &lt;li&gt;10.1&amp;quot; diagonal WXGA wide- viewing angle Multi-touch Display&lt;/li&gt; &lt;li&gt;Intel HD Graphics&lt;/li&gt; &lt;li&gt;2GB DDR-3 RAM&lt;/li&gt; &lt;li&gt;64GB SSD&lt;/li&gt; &lt;li&gt;2Cell Battery&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 08:04:41'),
(58, 12, 1, 'HP Pavilion 15-p143cl TouchSmart', 'hp-pavilion-15-p143cl-touchsmart', 125000, 30, '&lt;ul&gt; &lt;li&gt;HP Pavilion 15-p143cl TouchSmart -1.7GHz 4th generation Intel Core i5-4210U Processor with Turbo Boost up to 2.6GHz&lt;/li&gt; &lt;li&gt;15.6-inch diagonal HD BrightView LED-backlit touchscreen display&lt;/li&gt; &lt;li&gt;Intel HD graphics 4000&lt;/li&gt; &lt;li&gt;12GB DDR3 RAM&lt;/li&gt; &lt;li&gt;1TB HDD&lt;/li&gt; &lt;li&gt;4C Battery&lt;/li&gt; &lt;li&gt;WiFi&lt;/li&gt; &lt;li&gt;Web Cam + Mic&lt;/li&gt; &lt;li&gt;Win8 64&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 08:08:20'),
(59, 12, 1, 'HP Pavilion 17-F114DX', 'hp-pavilion-17-f114dx', 140000, 26, '&lt;ul&gt; &lt;li&gt;HP Pavilion 17-F114DX - 2.0GHz 4th generation Intel&amp;reg; CoreTM i7-4510U processor (with SC Turbo Boost up to 3.1GHz)&lt;/li&gt; &lt;li&gt;17.3-inch diagonal HD BrightView LED-backlit display&lt;/li&gt; &lt;li&gt;Intel HD graphics 4400 with upto 1792MB total grahics memory&lt;/li&gt; &lt;li&gt;6GB DDR3 RAM&lt;/li&gt; &lt;li&gt;750GB HDD&lt;/li&gt; &lt;li&gt;4C Battery&lt;/li&gt; &lt;li&gt;Webcam + Mic&lt;/li&gt; &lt;li&gt;Windows 8&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 08:11:59'),
(60, 12, 1, 'HP Pavilion TouchSmart 11-e030', 'hp-pavilion-touchSmart-11-e030', 60000, 27, '&lt;ul&gt; &lt;li&gt;HP Pavilion TouchSmart 11-e030 -AMD Elite Mobility A4- 1250 Accelerated Processor (1 GHz) with AMD Radeon HD 8210 Graphics&lt;/li&gt; &lt;li&gt;11.6inch diagonal HD LED-backlit touchscreen display&lt;/li&gt; &lt;li&gt;4GB DDR3 RAM&lt;/li&gt; &lt;li&gt;500GB HDD&lt;/li&gt; &lt;li&gt;3C BATTERY&lt;/li&gt; &lt;li&gt;WiFi 802.11bgn&lt;/li&gt; &lt;li&gt;Webcam + Mic&lt;/li&gt; &lt;li&gt;Windows 8.1&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 08:17:40'),
(61, 12, 1, 'Hp Split 13 - m010dxx2', 'hp-split-13-m010dxx2', 97000, 24, '&lt;ul&gt; &lt;li&gt;Hp Split13-m010dxx2 PC-3rd Generation Intel core i3- 3229Y Processor (1.4GHz )&lt;/li&gt; &lt;li&gt;13.3 HD BV LED-backlit Display&lt;/li&gt; &lt;li&gt;Intel HD Graphics 4000&lt;/li&gt; &lt;li&gt;4 GB DDR3 RAM&lt;/li&gt; &lt;li&gt;128 SSD m SATA&lt;/li&gt; &lt;li&gt;3 Cell Battery&lt;/li&gt; &lt;li&gt;WiFi 802.11 bgn&lt;/li&gt; &lt;li&gt;Web Cam + Mic&lt;/li&gt; &lt;li&gt;Bluetooth&lt;/li&gt; &lt;li&gt;Win8 64&lt;/li&gt; &lt;li&gt;6 months warranty&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 08:23:59'),
(62, 13, 1, 'Beats By Dr. Dre Studio Wireless Over-Ear Headphone', 'beats-by-dr-dre-studio-wireless-over-ear-headphone', 69000, 30, '&lt;ul&gt; &lt;li&gt;Available in: Blue / Matte Black / Titanium&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 08:32:14'),
(63, 13, 1, 'Beats Executive Over Ear Headphone', 'beats-executive-over-ear-headphone', 54000, 31, '&lt;ul&gt; &lt;li&gt;Available in: Black / Silver&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 08:34:37'),
(64, 13, 1, 'Beats Mixr High-Performance Headphones', 'beats-mixr-high-performance-headphones', 45000, 25, '&lt;ul&gt; &lt;li&gt;Delivers professional-level, club-calibre sound&lt;/li&gt; &lt;li&gt;Earcups rotate for comfortable off-ear profile&lt;/li&gt; &lt;li&gt;Sturdy, lightweight, durable and comfortable&lt;/li&gt; &lt;li&gt;Dual inputs so you can plug in on either side&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 08:38:54'),
(65, 13, 1, 'Beats Pill 2.0 Speaker', 'beats-pill-2-0-speaker', 35000, 20, '&lt;ul&gt; &lt;li&gt;Available in: Black / White / Red&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 08:43:19'),
(66, 13, 1, 'Beats Powerbeats In-Ear Headphones', 'beats-powerbeats-in-ear-headphones', 27000, 30, '&lt;ul&gt; &lt;li&gt;Listen to music or take calls on your smartphone or media player without stopping your workout.&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 08:47:31'),
(67, 13, 1, 'Beats Pro Over-Ear Headphones', 'beats-pro-over-ear-headphones', 72000, 25, '&lt;ul&gt; &lt;li&gt;Available in: Black / White / Blackout&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 08:49:50'),
(68, 13, 1, 'Beats Solo HD On Ear Headphone', 'beats-solo-hd-on-ear-headphone', 31000, 26, '&lt;ul&gt; &lt;li&gt;Availabe in: Black / White / Red / Blue / Mint / Magenta&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 08:52:16'),
(69, 13, 1, 'Beats Studio Over-Ear Headphones', 'beats-studio-over-ear-headphones', 54000, 30, '&lt;ul&gt; &lt;li&gt;Available in: Black / White / Red / Blue / Titanium / Matte Black / Pink&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 08:55:18'),
(70, 13, 1, 'Beats UrBeats In-Ear Headphones', 'beats-urbeats-in-ear-headphones', 18000, 27, '&lt;ul&gt; &lt;li&gt;Available in: Matte Black / Gloss White / Nicki &amp;ndash; Pink / Red / Blue / Purple / Pink&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 08:58:19'),
(71, 13, 1, 'Beats Wireless On-Ear Headphone', 'beats-wireless-on-ear-headphone', 51000, 24, '&lt;ul&gt; &lt;li&gt;Available in: Black / White&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 09:01:27'),
(72, 14, 1, 'Acer Aspire ES 11 Intel Celeron Quad Core (2GB,500GB HDD) 11.6-Inch Wins 10 Laptop - Black', 'acer-aspire-es-11-intel-celeron-quad-core-2gb-500gb-Hdd-11-6-inch-wins-10-laptop-black', 88500, 20, '&lt;ul&gt; &lt;li&gt;Operating System: Windows 10&lt;/li&gt; &lt;li&gt;Processor: Intel Celeron Quad Core N3150, 1.6GHz up to 2.08 GHz&lt;/li&gt; &lt;li&gt;Memory: 2GB DDR3, 500GB HDD&lt;/li&gt; &lt;li&gt;Display: 11.6-Inch HD Acer ComfyView LCD&lt;/li&gt; &lt;li&gt;High Definition Webcam&lt;/li&gt; &lt;li&gt;Wireless LAN - Acer Nplify 802.11b/g/n&lt;/li&gt; &lt;/ul&gt;', 1, '2017-09-27 09:14:09');

-- --------------------------------------------------------

--
-- Table structure for table `items_categories`
--

CREATE TABLE `items_categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `cat_type` int(11) NOT NULL DEFAULT '0',
  `cat_name` varchar(50) NOT NULL DEFAULT '',
  `cat_slug` varchar(50) NOT NULL DEFAULT '',
  `cat_order` int(10) UNSIGNED NOT NULL DEFAULT '0',
  `home_display` tinyint(1) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `items_categories`
--

INSERT INTO `items_categories` (`id`, `cat_type`, `cat_name`, `cat_slug`, `cat_order`, `home_display`) VALUES
(1, 1, 'Blackberry', 'blackberry', 0, 0),
(2, 1, 'Samsung', 'samsung', 3, 1),
(3, 1, 'HTC', 'htc', 0, 0),
(4, 1, 'SONY', 'sony', 0, 0),
(5, 1, 'Nokia', 'nokia', 0, 0),
(6, 1, 'Apple', 'apple', 1, 1),
(7, 1, 'HP', 'hp', 2, 1),
(8, 1, 'Dell', 'dell', 0, 0),
(9, 1, 'Asus', 'asus', 0, 0),
(10, 1, 'Lenovo', 'lenovo', 0, 0),
(11, 1, 'Toshiba', 'toshiba', 0, 0),
(12, 1, 'HP Re-certified', 'hp-re-certified', 0, 0),
(13, 1, 'Beats', 'beats', 4, 1),
(14, 1, 'Acer', 'acer', 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `items_conditions`
--

CREATE TABLE `items_conditions` (
  `id` int(10) NOT NULL,
  `type` varchar(100) NOT NULL DEFAULT '',
  `indicator` varchar(50) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `items_conditions`
--

INSERT INTO `items_conditions` (`id`, `type`, `indicator`) VALUES
(1, 'New', 'success'),
(2, 'Fairly Used', 'danger');

-- --------------------------------------------------------

--
-- Table structure for table `location`
--

CREATE TABLE `location` (
  `id` int(20) NOT NULL,
  `state` varchar(200) NOT NULL,
  `local_government` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `location`
--

INSERT INTO `location` (`id`, `state`, `local_government`) VALUES
(1, 'Borno', 'Abadam'),
(2, 'Abuja', 'Abaji'),
(3, 'Akwa Ibom', 'Abak'),
(4, 'Ebonyi', 'Abakaliki'),
(5, 'Abia', 'Aba North'),
(6, 'Abia', 'Aba South'),
(7, 'Ogun', 'Abeokuta North'),
(8, 'Ogun', 'Abeokuta South'),
(9, 'Cross River', 'Abi'),
(10, 'Imo', 'Aboh Mbaise'),
(11, 'Rivers', 'Abua/Odual'),
(12, 'Kogi', 'Adavi'),
(13, 'Ekiti', 'Ado Ekiti'),
(14, 'Ogun', 'Ado-Odo/Ota'),
(15, 'Oyo', 'Afijio'),
(16, 'Ebonyi', 'Afikpo North'),
(17, 'Ebonyi', 'Afikpo South'),
(18, 'Niger', 'Agaie'),
(19, 'Benue', 'Agatu'),
(20, 'Niger', 'Agwara'),
(21, 'Lagos', 'Agege'),
(22, 'Anambra', 'Aguata'),
(23, 'Imo', 'Ahiazu Mbaise'),
(24, 'Rivers', 'Ahoada East'),
(25, 'Rivers', 'Ahoada West'),
(26, 'Kogi', 'Ajaokuta'),
(27, 'Lagos', 'Ajeromi-Ifelodun'),
(28, 'Kano', 'Ajingi'),
(29, 'Cross River', 'Akamkpa'),
(30, 'Oyo', 'Akinyele'),
(31, 'Gombe', 'Akko'),
(32, 'Edo', 'Akoko-Edo'),
(33, 'Ondo', 'Akoko North-East'),
(34, 'Ondo', 'Akoko North-West'),
(35, 'Ondo', 'Akoko South-West'),
(36, 'Ondo', 'Akoko South-East'),
(37, 'Cross River', 'Akpabuyo'),
(38, 'Rivers', 'Akuku-Toru'),
(39, 'Ondo', 'Akure North'),
(40, 'Ondo', 'Akure South'),
(41, 'Nasarawa', 'Akwanga'),
(42, 'Kano', 'Albasu'),
(43, 'Kebbi', 'Aleiro'),
(44, 'Lagos', 'Alimosho'),
(45, 'Bauchi', 'Alkaleri'),
(46, 'Lagos', 'Amuwo-Odofin'),
(47, 'Anambra', 'Anambra East'),
(48, 'Anambra', 'Anambra West'),
(49, 'Anambra', 'Anaocha'),
(50, 'Rivers', 'Andoni'),
(51, 'Enugu', 'Aninri'),
(52, 'Delta', 'Aniocha North'),
(53, 'Delta', 'Aniocha South'),
(54, 'Zamfara', 'Anka'),
(55, 'Kogi', 'Ankpa'),
(56, 'Benue', 'Apa'),
(57, 'Lagos', 'Apapa'),
(58, 'Benue', 'Ado'),
(59, 'Taraba', 'Ardo Kola'),
(60, 'Kebbi', 'Arewa Dandi'),
(61, 'Kebbi', 'Argungu'),
(62, 'Abia', 'Arochukwu'),
(63, 'Kwara', 'Asa'),
(64, 'Rivers', 'Asari-Toru'),
(65, 'Borno', 'Askira/Uba'),
(66, 'Osun', 'Atakunmosa East'),
(67, 'Osun', 'Atakunmosa West'),
(68, 'Oyo', 'Atiba'),
(69, 'Oyo', 'Atisbo'),
(70, 'Kebbi', 'Augie'),
(71, 'Jigawa', 'Auyo'),
(72, 'Nasarawa', 'Awe'),
(73, 'Enugu', 'Awgu'),
(74, 'Anambra', 'Awka North'),
(75, 'Anambra', 'Awka South'),
(76, 'Anambra', 'Ayamelum'),
(77, 'Osun', 'Aiyedaade'),
(78, 'Osun', 'Aiyedire'),
(79, 'Jigawa', 'Babura'),
(80, 'Lagos', 'Badagry'),
(81, 'Kebbi', 'Bagudo'),
(82, 'Kano', 'Bagwai'),
(83, 'Cross River', 'Bakassi'),
(84, 'Plateau', 'Bokkos'),
(85, 'Katsina', 'Bakori'),
(86, 'Zamfara', 'Bakura'),
(87, 'Gombe', 'Balanga'),
(88, 'Taraba', 'Bali'),
(89, 'Borno', 'Bama'),
(90, 'Yobe', 'Bade'),
(91, 'Plateau', 'Barkin Ladi'),
(92, 'Kwara', 'Baruten'),
(93, 'Kogi', 'Bassa'),
(94, 'Plateau', 'Bassa'),
(95, 'Katsina', 'Batagarawa'),
(96, 'Katsina', 'Batsari'),
(97, 'Bauchi', 'Bauchi'),
(98, 'Katsina', 'Baure'),
(99, 'Borno', 'Bayo'),
(100, 'Kano', 'Bebeji'),
(101, 'Cross River', 'Bekwarra'),
(102, 'Abia', 'Bende'),
(103, 'Cross River', 'Biase'),
(104, 'Kano', 'Bichi'),
(105, 'Niger', 'Bida'),
(106, 'Gombe', 'Billiri'),
(107, 'Katsina', 'Bindawa'),
(108, 'Sokoto', 'Binji'),
(109, 'Jigawa', 'Biriniwa'),
(110, 'Kaduna', 'Birnin Gwari'),
(111, 'Kebbi', 'Birnin Kebbi'),
(112, 'Jigawa', 'Birnin Kudu'),
(113, 'Zamfara', 'Birnin Magaji/Kiyaw'),
(114, 'Borno', 'Biu'),
(115, 'Sokoto', 'Bodinga'),
(116, 'Bauchi', 'Bogoro'),
(117, 'Cross River', 'Boki'),
(118, 'Osun', 'Boluwaduro'),
(119, 'Delta', 'Bomadi'),
(120, 'Rivers', 'Bonny'),
(121, 'Niger', 'Borgu'),
(122, 'Osun', 'Boripe'),
(123, 'Yobe', 'Bursari'),
(124, 'Niger', 'Bosso'),
(125, 'Bayelsa', 'Brass'),
(126, 'Jigawa', 'Buji'),
(127, 'Zamfara', 'Bukkuyum'),
(128, 'Benue', 'Buruku'),
(129, 'Zamfara', 'Bungudu'),
(130, 'Kano', 'Bunkure'),
(131, 'Kebbi', 'Bunza'),
(132, 'Delta', 'Burutu'),
(133, 'Abuja', 'Bwari'),
(134, 'Cross River', 'Calabar Municipal'),
(135, 'Cross River', 'Calabar South'),
(136, 'Niger', 'Chanchaga'),
(137, 'Katsina', 'Charanchi'),
(138, 'Borno', 'Chibok'),
(139, 'Kaduna', 'Chikun'),
(140, 'Kano', 'Dala'),
(141, 'Yobe', 'Damaturu'),
(142, 'Bauchi', 'Damban'),
(143, 'Kano', 'Dambatta'),
(144, 'Borno', 'Damboa'),
(145, 'Kebbi', 'Dandi'),
(146, 'Katsina', 'Dandume'),
(147, 'Sokoto', 'Dange Shuni'),
(148, 'Katsina', 'Danja'),
(149, 'Katsina', 'Dan Musa'),
(150, 'Bauchi', 'Darazo'),
(151, 'Bauchi', 'Dass'),
(152, 'Katsina', 'Daura'),
(153, 'Kano', 'Dawakin Kudu'),
(154, 'Kano', 'Dawakin Tofa'),
(155, 'Rivers', 'Degema'),
(156, 'Kogi', 'Dekina'),
(157, 'Adamawa', 'Demsa'),
(158, 'Borno', 'Dikwa'),
(159, 'Kano', 'Doguwa'),
(160, 'Nasarawa', 'Doma'),
(161, 'Taraba', 'Donga'),
(162, 'Gombe', 'Dukku'),
(163, 'Anambra', 'Dunukofia'),
(164, 'Jigawa', 'Dutse'),
(165, 'Katsina', 'Dutsi'),
(166, 'Katsina', 'Dutsin Ma'),
(167, 'Akwa Ibom', 'Eastern Obolo'),
(168, 'Ebonyi', 'Ebonyi'),
(169, 'Niger', 'Edati'),
(170, 'Osun', 'Ede North'),
(171, 'Osun', 'Ede South'),
(172, 'Kwara', 'Edu'),
(173, 'Osun', 'Ife Central'),
(174, 'Osun', 'Ife East'),
(175, 'Osun', 'Ife North'),
(176, 'Osun', 'Ife South'),
(177, 'Ekiti', 'Efon'),
(178, 'Ogun', 'Egbado North'),
(179, 'Ogun', 'Egbado South'),
(180, 'Oyo', 'Egbeda'),
(181, 'Osun', 'Egbedore'),
(182, 'Edo', 'Egor'),
(183, 'Imo', 'Ehime Mbano'),
(184, 'Osun', 'Ejigbo'),
(185, 'Bayelsa', 'Ekeremor'),
(186, 'Akwa Ibom', 'Eket'),
(187, 'Kwara', 'Ekiti'),
(188, 'Ekiti', 'Ekiti East'),
(189, 'Ekiti', 'Ekiti South-West'),
(190, 'Ekiti', 'Ekiti West'),
(191, 'Anambra', 'Ekwusigo'),
(192, 'Rivers', 'Eleme'),
(193, 'Rivers', 'Emuoha'),
(194, 'Ekiti', 'Emure'),
(195, 'Enugu', 'Enugu East'),
(196, 'Enugu', 'Enugu North'),
(197, 'Enugu', 'Enugu South'),
(198, 'Lagos', 'Epe'),
(199, 'Edo', 'Esan Central'),
(200, 'Edo', 'Esan North-East'),
(201, 'Edo', 'Esan South-East'),
(202, 'Edo', 'Esan West'),
(203, 'Ondo', 'Ese Odo'),
(204, 'Akwa Ibom', 'Esit Eket'),
(205, 'Akwa Ibom', 'Essien Udim'),
(206, 'Rivers', 'Etche'),
(207, 'Delta', 'Ethiope East'),
(208, 'Delta', 'Ethiope West'),
(209, 'Akwa Ibom', 'Etim Ekpo'),
(210, 'Akwa Ibom', 'Etinan'),
(211, 'Lagos', 'Eti Osa'),
(212, 'Edo', 'Etsako Central'),
(213, 'Edo', 'Etsako East'),
(214, 'Edo', 'Etsako West'),
(215, 'Cross River', 'Etung'),
(216, 'Ogun', 'Ewekoro'),
(217, 'Enugu', 'Ezeagu'),
(218, 'Imo', 'Ezinihitte'),
(219, 'Ebonyi', 'Ezza North'),
(220, 'Ebonyi', 'Ezza South'),
(221, 'Kano', 'Fagge'),
(222, 'Kebbi', 'Fakai'),
(223, 'Katsina', 'Faskari'),
(224, 'Yobe', 'Fika'),
(225, 'Adamawa', 'Fufure'),
(226, 'Gombe', 'Funakaye'),
(227, 'Yobe', 'Fune'),
(228, 'Katsina', 'Funtua'),
(229, 'Kano', 'Gabasawa'),
(230, 'Sokoto', 'Gada'),
(231, 'Jigawa', 'Gagarawa'),
(232, 'Bauchi', 'Gamawa'),
(233, 'Bauchi', 'Ganjuwa'),
(234, 'Adamawa', 'Ganye'),
(235, 'Jigawa', 'Garki'),
(236, 'Kano', 'Garko'),
(237, 'Kano', 'Garun Mallam'),
(238, 'Taraba', 'Gashaka'),
(239, 'Taraba', 'Gassol'),
(240, 'Kano', 'Gaya'),
(241, 'Adamawa', 'Gayuk'),
(242, 'Kano', 'Gezawa'),
(243, 'Niger', 'Gbako'),
(244, 'Benue', 'Gboko'),
(245, 'Ekiti', 'Gbonyin'),
(246, 'Yobe', 'Geidam'),
(247, 'Bauchi', 'Giade'),
(248, 'Kaduna', 'Giwa'),
(249, 'Rivers', 'Gokana'),
(250, 'Gombe', 'Gombe'),
(251, 'Adamawa', 'Gombi'),
(252, 'Sokoto', 'Goronyo'),
(253, 'Adamawa', 'Grie'),
(254, 'Borno', 'Gubio'),
(255, 'Sokoto', 'Gudu'),
(256, 'Yobe', 'Gujba'),
(257, 'Yobe', 'Gulani'),
(258, 'Benue', 'Guma'),
(259, 'Jigawa', 'Gumel'),
(260, 'Zamfara', 'Gummi'),
(261, 'Niger', 'Gurara'),
(262, 'Jigawa', 'Guri'),
(263, 'Zamfara', 'Gusau'),
(264, 'Borno', 'Guzamala'),
(265, 'Sokoto', 'Gwadabawa'),
(266, 'Abuja', 'Gwagwalada'),
(267, 'Kano', 'Gwale'),
(268, 'Kebbi', 'Gwandu'),
(269, 'Jigawa', 'Gwaram'),
(270, 'Kano', 'Gwarzo'),
(271, 'Benue', 'Gwer East'),
(272, 'Benue', 'Gwer West'),
(273, 'Jigawa', 'Gwiwa'),
(274, 'Borno', 'Gwoza'),
(275, 'Jigawa', 'Hadejia'),
(276, 'Borno', 'Hawul'),
(277, 'Adamawa', 'Hong'),
(278, 'Oyo', 'Ibadan North'),
(279, 'Oyo', 'Ibadan North-East'),
(280, 'Oyo', 'Ibadan North-West'),
(281, 'Oyo', 'Ibadan South-East'),
(282, 'Oyo', 'Ibadan South-West'),
(283, 'Kogi', 'Ibaji'),
(284, 'Oyo', 'Ibarapa Central'),
(285, 'Oyo', 'Ibarapa East'),
(286, 'Oyo', 'Ibarapa North'),
(287, 'Lagos', 'Ibeju-Lekki'),
(288, 'Akwa Ibom', 'Ibeno'),
(289, 'Akwa Ibom', 'Ibesikpo Asutan'),
(290, 'Taraba', 'Ibi'),
(291, 'Akwa Ibom', 'Ibiono-Ibom'),
(292, 'Kogi', 'Idah'),
(293, 'Ondo', 'Idanre'),
(294, 'Imo', 'Ideato North'),
(295, 'Imo', 'Ideato South'),
(296, 'Anambra', 'Idemili North'),
(297, 'Anambra', 'Idemili South'),
(298, 'Oyo', 'Ido'),
(299, 'Ekiti', 'Ido Osi'),
(300, 'Lagos', 'Ifako-Ijaiye'),
(301, 'Osun', 'Ifedayo'),
(302, 'Ondo', 'Ifedore'),
(303, 'Kwara', 'Ifelodun'),
(304, 'Osun', 'Ifelodun'),
(305, 'Ogun', 'Ifo'),
(306, 'Kaduna', 'Igabi'),
(307, 'Kogi', 'Igalamela Odolu'),
(308, 'Enugu', 'Igbo Etiti'),
(309, 'Enugu', 'Igbo Eze North'),
(310, 'Enugu', 'Igbo Eze South'),
(311, 'Edo', 'Igueben'),
(312, 'Anambra', 'Ihiala'),
(313, 'Imo', 'Ihitte/Uboma'),
(314, 'Ondo', 'Ilaje'),
(315, 'Ogun', 'Ijebu East'),
(316, 'Ogun', 'Ijebu North'),
(317, 'Ogun', 'Ijebu North East'),
(318, 'Ogun', 'Ijebu Ode'),
(319, 'Ekiti', 'Ijero'),
(320, 'Kogi', 'Ijumu'),
(321, 'Akwa Ibom', 'Ika'),
(322, 'Delta', 'Ika North East'),
(323, 'Kaduna', 'Ikara'),
(324, 'Delta', 'Ika South'),
(325, 'Imo', 'Ikeduru'),
(326, 'Lagos', 'Ikeja'),
(327, 'Ogun', 'Ikenne'),
(328, 'Ekiti', 'Ikere'),
(329, 'Ekiti', 'Ikole'),
(330, 'Cross River', 'Ikom'),
(331, 'Akwa Ibom', 'Ikono'),
(332, 'Lagos', 'Ikorodu'),
(333, 'Akwa Ibom', 'Ikot Abasi'),
(334, 'Akwa Ibom', 'Ikot Ekpene'),
(335, 'Edo', 'Ikpoba Okha'),
(336, 'Rivers', 'Ikwerre'),
(337, 'Ebonyi', 'Ikwo'),
(338, 'Abia', 'Ikwuano'),
(339, 'Osun', 'Ila'),
(340, 'Ekiti', 'Ilejemeje'),
(341, 'Ondo', 'Ile Oluji/Okeigbo'),
(342, 'Osun', 'Ilesa East'),
(343, 'Osun', 'Ilesa West'),
(344, 'Sokoto', 'Illela'),
(345, 'Kwara', 'Ilorin East'),
(346, 'Kwara', 'Ilorin South'),
(347, 'Kwara', 'Ilorin West'),
(348, 'Ogun', 'Imeko Afon'),
(349, 'Katsina', 'Ingawa'),
(350, 'Akwa Ibom', 'Ini'),
(351, 'Ogun', 'Ipokia'),
(352, 'Ondo', 'Irele'),
(353, 'Oyo', 'Irepo'),
(354, 'Kwara', 'Irepodun'),
(355, 'Osun', 'Irepodun'),
(356, 'Ekiti', 'Irepodun/Ifelodun'),
(357, 'Osun', 'Irewole'),
(358, 'Sokoto', 'Isa'),
(359, 'Ekiti', 'Ise/Orun'),
(360, 'Oyo', 'Iseyin'),
(361, 'Ebonyi', 'Ishielu'),
(362, 'Imo', 'Isiala Mbano'),
(363, 'Abia', 'Isiala Ngwa North'),
(364, 'Abia', 'Isiala Ngwa South'),
(365, 'Kwara', 'Isin'),
(366, 'Enugu', 'Isi Uzo'),
(367, 'Osun', 'Isokan'),
(368, 'Delta', 'Isoko North'),
(369, 'Delta', 'Isoko South'),
(370, 'Imo', 'Isu'),
(371, 'Abia', 'Isuikwuato'),
(372, 'Bauchi', 'Itas/Gadau'),
(373, 'Oyo', 'Itesiwaju'),
(374, 'Akwa Ibom', 'Itu'),
(375, 'Ebonyi', 'Ivo'),
(376, 'Oyo', 'Iwajowa'),
(377, 'Osun', 'Iwo'),
(378, 'Ebonyi', 'Izzi'),
(379, 'Kaduna', 'Jaba'),
(380, 'Adamawa', 'Jada'),
(381, 'Jigawa', 'Jahun'),
(382, 'Yobe', 'Jakusko'),
(383, 'Taraba', 'Jalingo'),
(384, 'Bauchi', 'Jama&#039;are'),
(385, 'Kebbi', 'Jega'),
(386, 'Kaduna', 'Jema&#039;a'),
(387, 'Borno', 'Jere'),
(388, 'Katsina', 'Jibia'),
(389, 'Plateau', 'Jos East'),
(390, 'Plateau', 'Jos North'),
(391, 'Plateau', 'Jos South'),
(392, 'Kogi', 'Kabba/Bunu'),
(393, 'Kano', 'Kabo'),
(394, 'Kaduna', 'Kachia'),
(395, 'Kaduna', 'Kaduna North'),
(396, 'Kaduna', 'Kaduna South'),
(397, 'Jigawa', 'Kafin Hausa'),
(398, 'Katsina', 'Kafur'),
(399, 'Borno', 'Kaga'),
(400, 'Kaduna', 'Kagarko'),
(401, 'Kwara', 'Kaiama'),
(402, 'Katsina', 'Kaita'),
(403, 'Oyo', 'Kajola'),
(404, 'Kaduna', 'Kajuru'),
(405, 'Borno', 'Kala/Balge'),
(406, 'Kebbi', 'Kalgo'),
(407, 'Gombe', 'Kaltungo'),
(408, 'Plateau', 'Kanam'),
(409, 'Katsina', 'Kankara'),
(410, 'Plateau', 'Kanke'),
(411, 'Katsina', 'Kankia'),
(412, 'Kano', 'Kano Municipal'),
(413, 'Yobe', 'Karasuwa'),
(414, 'Kano', 'Karaye'),
(415, 'Taraba', 'Karim Lamido'),
(416, 'Nasarawa', 'Karu'),
(417, 'Bauchi', 'Katagum'),
(418, 'Niger', 'Katcha'),
(419, 'Katsina', 'Katsina'),
(420, 'Benue', 'Katsina-Ala'),
(421, 'Kaduna', 'Kaura'),
(422, 'Zamfara', 'Kaura Namoda'),
(423, 'Kaduna', 'Kauru'),
(424, 'Jigawa', 'Kazaure'),
(425, 'Nasarawa', 'Keana'),
(426, 'Sokoto', 'Kebbe'),
(427, 'Nasarawa', 'Keffi'),
(428, 'Rivers', 'Khana'),
(429, 'Kano', 'Kibiya'),
(430, 'Bauchi', 'Kirfi'),
(431, 'Jigawa', 'Kiri Kasama'),
(432, 'Kano', 'Kiru'),
(433, 'Jigawa', 'Kiyawa'),
(434, 'Kogi', 'Kogi'),
(435, 'Kebbi', 'Koko/Besse'),
(436, 'Nasarawa', 'Kokona'),
(437, 'Bayelsa', 'Kolokuma/Opokuma'),
(438, 'Borno', 'Konduga'),
(439, 'Benue', 'Konshisha'),
(440, 'Niger', 'Kontagora'),
(441, 'Lagos', 'Kosofe'),
(442, 'Jigawa', 'Kaugama'),
(443, 'Kaduna', 'Kubau'),
(444, 'Kaduna', 'Kudan'),
(445, 'Abuja', 'Kuje'),
(446, 'Borno', 'Kukawa'),
(447, 'Kano', 'Kumbotso'),
(448, 'Taraba', 'Kumi'),
(449, 'Kano', 'Kunchi'),
(450, 'Kano', 'Kura'),
(451, 'Katsina', 'Kurfi'),
(452, 'Katsina', 'Kusada'),
(453, 'Abuja', 'Kwali'),
(454, 'Benue', 'Kwande'),
(455, 'Gombe', 'Kwami'),
(456, 'Sokoto', 'Kware'),
(457, 'Borno', 'Kwaya Kusar'),
(458, 'Nasarawa', 'Lafia'),
(459, 'Oyo', 'Lagelu'),
(460, 'Lagos', 'Lagos Island'),
(461, 'Lagos', 'Lagos Mainland'),
(462, 'Plateau', 'Langtang South'),
(463, 'Plateau', 'Langtang North'),
(464, 'Niger', 'Lapai'),
(465, 'Adamawa', 'Lamurde'),
(466, 'Taraba', 'Lau'),
(467, 'Niger', 'Lavun'),
(468, 'Kaduna', 'Lere'),
(469, 'Benue', 'Logo'),
(470, 'Kogi', 'Lokoja'),
(471, 'Yobe', 'Machina'),
(472, 'Adamawa', 'Madagali'),
(473, 'Kano', 'Madobi'),
(474, 'Borno', 'Mafa'),
(475, 'Niger', 'Magama'),
(476, 'Borno', 'Magumeri'),
(477, 'Katsina', 'Mai&#039;Adua'),
(478, 'Borno', 'Maiduguri'),
(479, 'Jigawa', 'Maigatari'),
(480, 'Adamawa', 'Maiha'),
(481, 'Kebbi', 'Maiyama'),
(482, 'Kaduna', 'Makarfi'),
(483, 'Kano', 'Makoda'),
(484, 'Jigawa', 'Malam Madori'),
(485, 'Katsina', 'Malumfashi'),
(486, 'Plateau', 'Mangu'),
(487, 'Katsina', 'Mani'),
(488, 'Zamfara', 'Maradun'),
(489, 'Niger', 'Mariga'),
(490, 'Benue', 'Makurdi'),
(491, 'Borno', 'Marte'),
(492, 'Zamfara', 'Maru'),
(493, 'Niger', 'Mashegu'),
(494, 'Katsina', 'Mashi'),
(495, 'Katsina', 'Matazu'),
(496, 'Adamawa', 'Mayo Belwa'),
(497, 'Imo', 'Mbaitoli'),
(498, 'Akwa Ibom', 'Mbo'),
(499, 'Adamawa', 'Michika'),
(500, 'Jigawa', 'Miga'),
(501, 'Plateau', 'Mikang'),
(502, 'Kano', 'Minjibir'),
(503, 'Bauchi', 'Misau'),
(504, 'Ekiti', 'Moba'),
(505, 'Borno', 'Mobbar'),
(506, 'Adamawa', 'Mubi North'),
(507, 'Adamawa', 'Mubi South'),
(508, 'Niger', 'Mokwa'),
(509, 'Borno', 'Monguno'),
(510, 'Kogi', 'Mopa Muro'),
(511, 'Kwara', 'Moro'),
(512, 'Niger', 'Moya'),
(513, 'Akwa Ibom', 'Mkpat-Enin'),
(514, 'Abuja', 'Municipal Area Council'),
(515, 'Katsina', 'Musawa'),
(516, 'Lagos', 'Mushin'),
(517, 'Gombe', 'Nafada'),
(518, 'Yobe', 'Nangere'),
(519, 'Kano', 'Nasarawa'),
(520, 'Nasarawa', 'Nasarawa'),
(521, 'Nasarawa', 'Nasarawa Egon'),
(522, 'Delta', 'Ndokwa East'),
(523, 'Delta', 'Ndokwa West'),
(524, 'Bayelsa', 'Nembe'),
(525, 'Borno', 'Ngala'),
(526, 'Borno', 'Nganzai'),
(527, 'Kebbi', 'Ngaski'),
(528, 'Imo', 'Ngor Okpala'),
(529, 'Yobe', 'Nguru'),
(530, 'Bauchi', 'Ningi'),
(531, 'Imo', 'Njaba'),
(532, 'Anambra', 'Njikoka'),
(533, 'Enugu', 'Nkanu East'),
(534, 'Enugu', 'Nkanu West'),
(535, 'Imo', 'Nkwerre'),
(536, 'Anambra', 'Nnewi North'),
(537, 'Anambra', 'Nnewi South'),
(538, 'Akwa Ibom', 'Nsit-Atai'),
(539, 'Akwa Ibom', 'Nsit-Ibom'),
(540, 'Akwa Ibom', 'Nsit-Ubium'),
(541, 'Enugu', 'Nsukka'),
(542, 'Adamawa', 'Numan'),
(543, 'Imo', 'Nwangele'),
(544, 'Ogun', 'Obafemi Owode'),
(545, 'Cross River', 'Obanliku'),
(546, 'Benue', 'Obi'),
(547, 'Nasarawa', 'Obi'),
(548, 'Abia', 'Obi Ngwa'),
(549, 'Rivers', 'Obio/Akpor'),
(550, 'Osun', 'Obokun'),
(551, 'Akwa Ibom', 'Obot Akara'),
(552, 'Imo', 'Obowo'),
(553, 'Cross River', 'Obubra'),
(554, 'Cross River', 'Obudu'),
(555, 'Ogun', 'Odeda'),
(556, 'Ondo', 'Odigbo'),
(557, 'Ogun', 'Odogbolu'),
(558, 'Osun', 'Odo Otin'),
(559, 'Cross River', 'Odukpani'),
(560, 'Kwara', 'Offa'),
(561, 'Kogi', 'Ofu'),
(562, 'Rivers', 'Ogba/Egbema/Ndoni'),
(563, 'Benue', 'Ogbadibo'),
(564, 'Anambra', 'Ogbaru'),
(565, 'Bayelsa', 'Ogbia'),
(566, 'Oyo', 'Ogbomosho North'),
(567, 'Oyo', 'Ogbomosho South'),
(568, 'Rivers', 'Ogu/Bolo'),
(569, 'Cross River', 'Ogoja'),
(570, 'Oyo', 'Ogo Oluwa'),
(571, 'Kogi', 'Ogori/Magongo'),
(572, 'Ogun', 'Ogun Waterside'),
(573, 'Imo', 'Oguta'),
(574, 'Abia', 'Ohafia'),
(575, 'Imo', 'Ohaji/Egbema'),
(576, 'Ebonyi', 'Ohaozara'),
(577, 'Ebonyi', 'Ohaukwu'),
(578, 'Benue', 'Ohimini'),
(579, 'Edo', 'Orhionmwon'),
(580, 'Enugu', 'Oji River'),
(581, 'Lagos', 'Ojo'),
(582, 'Benue', 'Oju'),
(583, 'Kogi', 'Okehi'),
(584, 'Kogi', 'Okene'),
(585, 'Kwara', 'Oke Ero'),
(586, 'Imo', 'Okigwe'),
(587, 'Ondo', 'Okitipupa'),
(588, 'Akwa Ibom', 'Okobo'),
(589, 'Delta', 'Okpe'),
(590, 'Rivers', 'Okrika'),
(591, 'Kogi', 'Olamaboro'),
(592, 'Osun', 'Ola Oluwa'),
(593, 'Osun', 'Olorunda'),
(594, 'Oyo', 'Olorunsogo'),
(595, 'Oyo', 'Oluyole'),
(596, 'Kogi', 'Omala'),
(597, 'Rivers', 'Omuma'),
(598, 'Oyo', 'Ona Ara'),
(599, 'Ondo', 'Ondo East'),
(600, 'Ondo', 'Ondo West'),
(601, 'Ebonyi', 'Onicha'),
(602, 'Anambra', 'Onitsha North'),
(603, 'Anambra', 'Onitsha South'),
(604, 'Akwa Ibom', 'Onna'),
(605, 'Benue', 'Okpokwu'),
(606, 'Rivers', 'Opobo/Nkoro'),
(607, 'Edo', 'Oredo'),
(608, 'Oyo', 'Orelope'),
(609, 'Osun', 'Oriade'),
(610, 'Oyo', 'Ori Ire'),
(611, 'Imo', 'Orlu'),
(612, 'Osun', 'Orolu'),
(613, 'Akwa Ibom', 'Oron'),
(614, 'Imo', 'Orsu'),
(615, 'Imo', 'Oru East'),
(616, 'Akwa Ibom', 'Oruk Anam'),
(617, 'Anambra', 'Orumba North'),
(618, 'Anambra', 'Orumba South'),
(619, 'Imo', 'Oru West'),
(620, 'Ondo', 'Ose'),
(621, 'Delta', 'Oshimili North'),
(622, 'Delta', 'Oshimili South'),
(623, 'Lagos', 'Oshodi-Isolo'),
(624, 'Abia', 'Osisioma'),
(625, 'Osun', 'Osogbo'),
(626, 'Benue', 'Oturkpo'),
(627, 'Edo', 'Ovia North-East'),
(628, 'Edo', 'Ovia South-West'),
(629, 'Edo', 'Owan East'),
(630, 'Edo', 'Owan West'),
(631, 'Imo', 'Owerri Municipal'),
(632, 'Imo', 'Owerri North'),
(633, 'Imo', 'Owerri West'),
(634, 'Ondo', 'Owo'),
(635, 'Ekiti', 'Oye'),
(636, 'Anambra', 'Oyi'),
(637, 'Rivers', 'Oyigbo'),
(638, 'Oyo', 'Oyo'),
(639, 'Oyo', 'Oyo East'),
(640, 'Kwara', 'Oyun'),
(641, 'Niger', 'Paikoro'),
(642, 'Plateau', 'Pankshin'),
(643, 'Delta', 'Patani'),
(644, 'Kwara', 'Pategi'),
(645, 'Rivers', 'Port Harcourt'),
(646, 'Yobe', 'Potiskum'),
(647, 'Plateau', 'Qua&#039;an Pan'),
(648, 'Sokoto', 'Rabah'),
(649, 'Niger', 'Rafi'),
(650, 'Kano', 'Rano'),
(651, 'Ogun', 'Remo North'),
(652, 'Niger', 'Rijau'),
(653, 'Katsina', 'Rimi'),
(654, 'Kano', 'Rimin Gado'),
(655, 'Jigawa', 'Ringim'),
(656, 'Plateau', 'Riyom'),
(657, 'Kano', 'Rogo'),
(658, 'Jigawa', 'Roni'),
(659, 'Sokoto', 'Sabon Birni'),
(660, 'Kaduna', 'Sabon Gari'),
(661, 'Katsina', 'Sabuwa'),
(662, 'Katsina', 'Safana'),
(663, 'Bayelsa', 'Sagbama'),
(664, 'Kebbi', 'Sakaba'),
(665, 'Oyo', 'Saki East'),
(666, 'Oyo', 'Saki West'),
(667, 'Katsina', 'Sandamu'),
(668, 'Kaduna', 'Sanga'),
(669, 'Delta', 'Sapele'),
(670, 'Taraba', 'Sardauna'),
(671, 'Ogun', 'Shagamu'),
(672, 'Sokoto', 'Shagari'),
(673, 'Kebbi', 'Shanga'),
(674, 'Borno', 'Shani'),
(675, 'Kano', 'Shanono'),
(676, 'Adamawa', 'Shelleng'),
(677, 'Plateau', 'Shendam'),
(678, 'Zamfara', 'Shinkafi'),
(679, 'Bauchi', 'Shira'),
(680, 'Niger', 'Shiroro'),
(681, 'Gombe', 'Shongom'),
(682, 'Lagos', 'Shomolu'),
(683, 'Sokoto', 'Silame'),
(684, 'Kaduna', 'Soba'),
(685, 'Sokoto', 'Sokoto North'),
(686, 'Sokoto', 'Sokoto South'),
(687, 'Adamawa', 'Song'),
(688, 'Bayelsa', 'Southern Ijaw'),
(689, 'Niger', 'Suleja'),
(690, 'Jigawa', 'Sule Tankarkar'),
(691, 'Kano', 'Sumaila'),
(692, 'Kebbi', 'Suru'),
(693, 'Oyo', 'Surulere'),
(694, 'Lagos', 'Surulere'),
(695, 'Niger', 'Tafa'),
(696, 'Bauchi', 'Tafawa Balewa'),
(697, 'Rivers', 'Tai'),
(698, 'Kano', 'Takai'),
(699, 'Taraba', 'Takum'),
(700, 'Zamfara', 'Talata Mafara'),
(701, 'Sokoto', 'Tambuwal'),
(702, 'Sokoto', 'Tangaza'),
(703, 'Kano', 'Tarauni'),
(704, 'Benue', 'Tarka'),
(705, 'Yobe', 'Tarmuwa'),
(706, 'Jigawa', 'Taura'),
(707, 'Adamawa', 'Toungo'),
(708, 'Kano', 'Tofa'),
(709, 'Bauchi', 'Toro'),
(710, 'Nasarawa', 'Toto'),
(711, 'Zamfara', 'Chafe'),
(712, 'Kano', 'Tsanyawa'),
(713, 'Kano', 'Tudun Wada'),
(714, 'Sokoto', 'Tureta'),
(715, 'Enugu', 'Udenu'),
(716, 'Enugu', 'Udi'),
(717, 'Delta', 'Udu'),
(718, 'Akwa Ibom', 'Udung-Uko'),
(719, 'Delta', 'Ughelli North'),
(720, 'Delta', 'Ughelli South'),
(721, 'Abia', 'Ugwunagbo'),
(722, 'Edo', 'Uhunmwonde'),
(723, 'Akwa Ibom', 'Ukanafun'),
(724, 'Benue', 'Ukum'),
(725, 'Abia', 'Ukwa East'),
(726, 'Abia', 'Ukwa West'),
(727, 'Delta', 'Ukwuani'),
(728, 'Abia', 'Umuahia North'),
(729, 'Abia', 'Umuahia South'),
(730, 'Abia', 'Umu Nneochi'),
(731, 'Kano', 'Ungogo'),
(732, 'Imo', 'Unuimo'),
(733, 'Akwa Ibom', 'Uruan'),
(734, 'Akwa Ibom', 'Urue-Offong/Oruko'),
(735, 'Benue', 'Ushongo'),
(736, 'Taraba', 'Ussa'),
(737, 'Delta', 'Uvwie'),
(738, 'Akwa Ibom', 'Uyo'),
(739, 'Enugu', 'Uzo Uwani'),
(740, 'Benue', 'Vandeikya'),
(741, 'Sokoto', 'Wamako'),
(742, 'Nasarawa', 'Wamba'),
(743, 'Kano', 'Warawa'),
(744, 'Bauchi', 'Warji'),
(745, 'Delta', 'Warri North'),
(746, 'Delta', 'Warri South'),
(747, 'Delta', 'Warri South West'),
(748, 'Kebbi', 'Wasagu/Danko'),
(749, 'Plateau', 'Wase'),
(750, 'Kano', 'Wudil'),
(751, 'Taraba', 'Wukari'),
(752, 'Sokoto', 'Wurno'),
(753, 'Niger', 'Wushishi'),
(754, 'Sokoto', 'Yabo'),
(755, 'Kogi', 'Yagba East'),
(756, 'Kogi', 'Yagba West'),
(757, 'Cross River', 'Yakuur'),
(758, 'Cross River', 'Yala'),
(759, 'Gombe', 'Yamaltu/Deba'),
(760, 'Jigawa', 'Yankwashi'),
(761, 'Kebbi', 'Yauri'),
(762, 'Bayelsa', 'Yenagoa'),
(763, 'Adamawa', 'Yola North'),
(764, 'Adamawa', 'Yola South'),
(765, 'Taraba', 'Yorro'),
(766, 'Yobe', 'Yunusari'),
(767, 'Yobe', 'Yusufari'),
(768, 'Bauchi', 'Zaki'),
(769, 'Katsina', 'Zango'),
(770, 'Kaduna', 'Zangon Kataf'),
(771, 'Kaduna', 'Zaria'),
(772, 'Taraba', 'Zing'),
(773, 'Zamfara', 'Zurmi'),
(774, 'Kebbi', 'Zuru');

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` int(10) UNSIGNED NOT NULL,
  `subject` varchar(300) NOT NULL DEFAULT '',
  `message` longtext NOT NULL,
  `date_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `newsletter`
--

CREATE TABLE `newsletter` (
  `id` int(11) UNSIGNED NOT NULL,
  `name` varchar(50) NOT NULL DEFAULT '',
  `email` varchar(50) NOT NULL DEFAULT '',
  `date_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `newsletter`
--

INSERT INTO `newsletter` (`id`, `name`, `email`, `date_time`) VALUES
(1, 'Ishola wasiu', 'wasiuonline@gamil.com', '2017-08-15 18:04:46'),
(2, 'Ishola wasiu', 'wasionline@yahoo.com', '2017-08-15 18:05:29'),
(3, 'Ishola wasiu', 'wasiuonline@gmail.com', '2017-08-15 18:05:46');

-- --------------------------------------------------------

--
-- Table structure for table `payment_options`
--

CREATE TABLE `payment_options` (
  `id` int(10) NOT NULL,
  `payment_option` varchar(100) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `payment_options`
--

INSERT INTO `payment_options` (`id`, `payment_option`) VALUES
(1, 'Payment on Delivery'),
(2, 'Interswitch'),
(3, 'Bank Transfer/Deposit');

-- --------------------------------------------------------

--
-- Table structure for table `reg_users`
--

CREATE TABLE `reg_users` (
  `id` int(20) NOT NULL,
  `name` varchar(50) NOT NULL DEFAULT '',
  `password` varchar(250) NOT NULL DEFAULT '',
  `email` varchar(50) NOT NULL DEFAULT '',
  `date_registered` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `registered_by` int(11) UNSIGNED NOT NULL DEFAULT '0',
  `logged_in` tinyint(1) NOT NULL DEFAULT '0',
  `active` tinyint(1) NOT NULL DEFAULT '0',
  `blocked` tinyint(1) NOT NULL DEFAULT '0',
  `date_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `last_login` datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  `last_update` datetime NOT NULL DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `reg_users`
--

INSERT INTO `reg_users` (`id`, `name`, `password`, `email`, `date_registered`, `registered_by`, `logged_in`, `active`, `blocked`, `date_time`, `last_login`, `last_update`) VALUES
(1, 'Ishola Wasiu', '6e92d1437f787142118598e62c0a1c5e420fc7bc', 'wasiuonline@gmail.com', '2017-10-09 17:00:54', 0, 1, 0, 0, '2017-12-12 08:32:17', '2017-12-05 17:04:10', '0000-00-00 00:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `saved_items`
--

CREATE TABLE `saved_items` (
  `id` int(20) UNSIGNED NOT NULL,
  `user_id` int(11) UNSIGNED NOT NULL DEFAULT '0',
  `item_id` int(11) UNSIGNED NOT NULL DEFAULT '0',
  `date_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `saved_items`
--

INSERT INTO `saved_items` (`id`, `user_id`, `item_id`, `date_time`) VALUES
(4, 1, 33, '2017-10-09 22:28:54'),
(7, 1, 10, '2017-10-09 22:32:15'),
(8, 1, 1, '2017-10-09 22:33:08'),
(9, 1, 70, '2017-10-28 19:34:55');

-- --------------------------------------------------------

--
-- Table structure for table `transaction_log`
--

CREATE TABLE `transaction_log` (
  `id` int(20) UNSIGNED NOT NULL,
  `order_id` int(20) UNSIGNED NOT NULL DEFAULT '0',
  `user_id` int(20) UNSIGNED NOT NULL DEFAULT '0',
  `txnref` varchar(50) NOT NULL DEFAULT '',
  `amount` varchar(20) NOT NULL DEFAULT '0',
  `resp` varchar(50) NOT NULL DEFAULT '',
  `description` varchar(200) NOT NULL DEFAULT '',
  `payRef` varchar(200) NOT NULL DEFAULT '',
  `retRef` varchar(200) NOT NULL DEFAULT '',
  `cardNum` varchar(200) NOT NULL DEFAULT '',
  `apprAmt` varchar(200) NOT NULL DEFAULT '',
  `mac` varchar(200) NOT NULL DEFAULT '',
  `confirmed` tinyint(1) NOT NULL DEFAULT '0',
  `date_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `transaction_log`
--

INSERT INTO `transaction_log` (`id`, `order_id`, `user_id`, `txnref`, `amount`, `resp`, `description`, `payRef`, `retRef`, `cardNum`, `apprAmt`, `mac`, `confirmed`, `date_time`) VALUES
(1, 3, 1, 'R151248908720786M', '20500', '00', 'Approved Successful', 'FBN|WEB|WDM|5-12-2017|329035', '000580842101', '0095', '', '', 1, '2017-12-05 16:51:25'),
(2, 5, 1, 'R15128574837749M', '31500', '', '', '', '', '', '', '', 0, '2017-12-09 23:11:20'),
(3, 6, 1, 'R15128791058656M', '29000', '00', 'Approved Successful', 'FBN|WEB|WDM|9-12-2017|329335', '000581734108', '0095', '', '', 1, '2017-12-10 05:11:40'),
(4, 7, 1, 'R151306396811952M', '31500', 'Z1', 'System Malfunction', '', '', '', '', '', 1, '2017-12-12 08:32:46'),
(5, 8, 1, 'R151306668713977M', '40000', 'Z1', 'Transaction error', '', '', '', '', '', 1, '2017-12-12 09:18:05'),
(6, 9, 1, 'R151306701324273M', '31000', '00', 'Approved Successful', 'FBN|WEB|WDM|12-12-2017|329438', '000582431244', '0095', '', '', 1, '2017-12-12 09:23:32');

-- --------------------------------------------------------

--
-- Table structure for table `users_messages`
--

CREATE TABLE `users_messages` (
  `id` int(100) NOT NULL,
  `ticket_id` varchar(20) NOT NULL DEFAULT '',
  `sender_name` varchar(50) NOT NULL DEFAULT '',
  `sender_email` varchar(50) NOT NULL DEFAULT '',
  `sender_phone` varchar(50) NOT NULL DEFAULT '',
  `recipient_name` varchar(50) NOT NULL DEFAULT '',
  `recipient_email` varchar(50) NOT NULL DEFAULT '',
  `subject` varchar(200) NOT NULL DEFAULT '',
  `message` longtext NOT NULL,
  `viewed` tinyint(1) NOT NULL DEFAULT '0',
  `inbox` tinyint(1) UNSIGNED NOT NULL DEFAULT '0',
  `sent` tinyint(1) UNSIGNED NOT NULL DEFAULT '0',
  `date_time` datetime NOT NULL DEFAULT '0000-00-00 00:00:00'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `users_messages`
--

INSERT INTO `users_messages` (`id`, `ticket_id`, `sender_name`, `sender_email`, `sender_phone`, `recipient_name`, `recipient_email`, `subject`, `message`, `viewed`, `inbox`, `sent`, `date_time`) VALUES
(1, '20171012062525', 'Reliance Market', 'info@reliancemarket.com', '', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'New Order [#INV1]', '&lt;p&gt;Dear Ishola Wasiu,&lt;p&gt; &lt;p&gt;Thank you for making an order. Your order is under review and we will get back to you soon.&lt;/p&gt; &lt;p&gt;Your order has a total amount of &amp;#8358;1,991,500.00 with invoice no. #INV1&lt;/p&gt; &lt;p&gt;You can login to your profile to view the order details &lt;a href=&#039;http://localhost/reliancemarket/privates/login/&#039;&gt;HERE&lt;/a&gt;&lt;/p&gt;', 0, 1, 0, '2017-10-12 06:25:25'),
(2, '20171012063700', 'Reliance Market', 'info@reliancemarket.com', '', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'New Order [#INV1]', '&lt;p&gt;Dear Ishola Wasiu,&lt;p&gt; &lt;p&gt;Thank you for making an order. Your order is under review and we will get back to you soon.&lt;/p&gt; &lt;p&gt;Your order has a total amount of &amp;#8358;851,500.00 with invoice no. #INV1&lt;/p&gt; &lt;p&gt;You can login to your profile to view the order details &lt;a href=&#039;http://localhost/reliancemarket/privates/login/&#039;&gt;HERE&lt;/a&gt;&lt;/p&gt;', 0, 1, 0, '2017-10-12 06:37:00'),
(3, '20171012215133', 'Reliance Market', 'info@reliancemarket.com', '', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'New Order [#INV2]', '&lt;p&gt;Dear Ishola Wasiu,&lt;p&gt; &lt;p&gt;Thank you for making an order. Your order is under review and we will get back to you soon.&lt;/p&gt; &lt;p&gt;Your order has a total amount of &amp;#8358;642,500.00 with invoice no. #INV2&lt;/p&gt; &lt;p&gt;You can login to your profile to view the order details &lt;a href=&#039;http://localhost/reliancemarket/privates/login/&#039;&gt;HERE&lt;/a&gt;&lt;/p&gt;', 0, 1, 0, '2017-10-12 21:51:33'),
(4, '20171012234544', 'Reliance Market', 'info@reliancemarket.com', '', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'New Order [#INV1]', '&lt;p&gt;Dear Ishola Wasiu,&lt;p&gt; &lt;p&gt;Thank you for making an order. Your order is under review and we will get back to you soon.&lt;/p&gt; &lt;p&gt;Your order has a total amount of &amp;#8358;1,175,500.00 with invoice no. #INV1&lt;/p&gt; &lt;p&gt;You can login to your profile to view the order details &lt;a href=&#039;http://localhost/reliancemarket/privates/login/&#039;&gt;HERE&lt;/a&gt;&lt;/p&gt;', 0, 1, 0, '2017-10-12 23:45:44'),
(5, '20171013040625', 'Reliance Market', 'info@reliancemarket.com', '', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'New Order [#INV1]', '&lt;p&gt;Dear Ishola Wasiu,&lt;p&gt; &lt;p&gt;Thank you for making an order. Your order is under review and we will get back to you soon.&lt;/p&gt; &lt;p&gt;Your order has a total amount of &amp;#8358;733,500.00 with invoice no. #INV1&lt;/p&gt; &lt;p&gt;You can login to your profile to view the order details &lt;a href=&#039;http://localhost/reliancemarket/privates/login/&#039;&gt;HERE&lt;/a&gt;&lt;/p&gt;', 0, 1, 0, '2017-10-13 04:06:25'),
(6, '20171205164922', 'Reliance Market', 'contact@reliancewisdom.com', '', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'New Order [#INV2]', '&lt;p&gt;Dear Ishola Wasiu,&lt;p&gt; &lt;p&gt;Thank you for making an order. Your order is under review and we will get back to you soon.&lt;/p&gt; &lt;p&gt;Your order has a total amount of &amp;#8358;56,500.00 with invoice no. #INV2&lt;/p&gt; &lt;p&gt;You can login to your profile to view the order details &lt;a href=&#039;http://localhost/reliancemarket/privates/login/&#039;&gt;HERE&lt;/a&gt;&lt;/p&gt;', 0, 1, 0, '2017-12-05 16:49:22'),
(7, '20171205165125', 'Reliance Market', 'contact@reliancewisdom.com', '', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'New Order [#INV3]', '&lt;p&gt;Dear Ishola Wasiu,&lt;p&gt; &lt;p&gt;Thank you for making an order. Your order is under review and we will get back to you soon.&lt;/p&gt; &lt;p&gt;Your order has a total amount of &amp;#8358;20,500.00 with invoice no. #INV3&lt;/p&gt; &lt;p&gt;You can login to your profile to view the order details &lt;a href=&#039;http://localhost/reliancemarket/privates/login/&#039;&gt;HERE&lt;/a&gt;&lt;/p&gt;', 0, 1, 0, '2017-12-05 16:51:25'),
(8, '20171205165225', 'Reliance Market', 'contact@reliancewisdom.com', '', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Successful Payment - Interwsitch [#R151248908720786M]', '<p>Dear Ishola Wasiu, this is to inform you that your payment of &#8358;20,500.00 for items order with transaction reference no. #R151248908720786M was successful and your order with invoice no. #INV3 has been confirmed.</p>\r\n<p>Kindly login to your profile on reliancewisdom.com.</p>', 0, 0, 0, '2017-12-05 16:52:25'),
(9, '20171205165716', 'Reliance Market', 'contact@reliancewisdom.com', '', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'New Order [#INV4]', '&lt;p&gt;Dear Ishola Wasiu,&lt;p&gt; &lt;p&gt;Thank you for making an order. Your order is under review and we will get back to you soon.&lt;/p&gt; &lt;p&gt;Your order has a total amount of &amp;#8358;18,000.00 with invoice no. #INV4&lt;/p&gt; &lt;p&gt;You can login to your profile to view the order details &lt;a href=&#039;http://localhost/reliancemarket/privates/login/&#039;&gt;HERE&lt;/a&gt;&lt;/p&gt;', 0, 1, 0, '2017-12-05 16:57:16'),
(10, '20171209231120', 'Reliance Market', 'contact@reliancewisdom.com', '', 'Ishola Wasiu Ayobami', 'wasiuonline@gmail.com', 'New Order [#INV5]', '&lt;p&gt;Dear Ishola Wasiu Ayobami,&lt;p&gt; &lt;p&gt;Thank you for making an order. Your order is under review and we will get back to you soon.&lt;/p&gt; &lt;p&gt;Your order has a total amount of &amp;#8358;31,500.00 with invoice no. #INV5&lt;/p&gt; &lt;p&gt;You can login to your profile to view the order details &lt;a href=&#039;http://localhost/reliancemarket/privates/login/&#039;&gt;HERE&lt;/a&gt;&lt;/p&gt;', 0, 1, 0, '2017-12-09 23:11:20'),
(11, '20171210051140', 'Reliance Market', 'contact@reliancewisdom.com', '', 'Ishola Wasiu Ayobami', 'wasiuonline@gmail.com', 'New Order [#INV6]', '&lt;p&gt;Dear Ishola Wasiu Ayobami,&lt;p&gt; &lt;p&gt;Thank you for making an order. Your order is under review and we will get back to you soon.&lt;/p&gt; &lt;p&gt;Your order has a total amount of &amp;#8358;29,000.00 with invoice no. #INV6&lt;/p&gt; &lt;p&gt;You can login to your profile to view the order details &lt;a href=&#039;http://localhost/reliancemarket/privates/login/&#039;&gt;HERE&lt;/a&gt;&lt;/p&gt;', 0, 1, 0, '2017-12-10 05:11:40'),
(12, '20171210051248', 'Reliance Market', 'contact@reliancewisdom.com', '', 'Ishola Wasiu Ayobami', 'wasiuonline@gmail.com', 'Successful Payment - Interwsitch [#R15128791058656M]', '<p>Dear Ishola Wasiu Ayobami, this is to inform you that your payment of &#8358;29,000.00 for items order with transaction reference no. #R15128791058656M was successful and your order with invoice no. #INV6 has been confirmed.</p>\r\n<p>Kindly login to your profile on reliancewisdom.com.</p>', 0, 0, 0, '2017-12-10 05:12:48'),
(13, '20171212083246', 'Reliance Market', 'contact@reliancewisdom.com', '', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'New Order [#INV7]', '&lt;p&gt;Dear Ishola Wasiu,&lt;p&gt; &lt;p&gt;Thank you for making an order. Your order is under review and we will get back to you soon.&lt;/p&gt; &lt;p&gt;Your order has a total amount of &amp;#8358;31,500.00 with invoice no. #INV7&lt;/p&gt; &lt;p&gt;You can login to your profile to view the order details &lt;a href=&#039;http://localhost/reliancemarket/privates/login/&#039;&gt;HERE&lt;/a&gt;&lt;/p&gt;', 0, 1, 0, '2017-12-12 08:32:46'),
(14, '20171212091805', 'Reliance Market', 'contact@reliancewisdom.com', '', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'New Order [#INV8]', '&lt;p&gt;Dear Ishola Wasiu,&lt;p&gt; &lt;p&gt;Thank you for making an order. Your order is under review and we will get back to you soon.&lt;/p&gt; &lt;p&gt;Your order has a total amount of &amp;#8358;40,000.00 with invoice no. #INV8&lt;/p&gt; &lt;p&gt;You can login to your profile to view the order details &lt;a href=&#039;http://localhost/reliancemarket/privates/login/&#039;&gt;HERE&lt;/a&gt;&lt;/p&gt;', 0, 1, 0, '2017-12-12 09:18:05'),
(15, '20171212092332', 'Reliance Market', 'contact@reliancewisdom.com', '', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'New Order [#INV9]', '&lt;p&gt;Dear Ishola Wasiu,&lt;p&gt; &lt;p&gt;Thank you for making an order. Your order is under review and we will get back to you soon.&lt;/p&gt; &lt;p&gt;Your order has a total amount of &amp;#8358;31,000.00 with invoice no. #INV9&lt;/p&gt; &lt;p&gt;You can login to your profile to view the order details &lt;a href=&#039;http://localhost/reliancemarket/privates/login/&#039;&gt;HERE&lt;/a&gt;&lt;/p&gt;', 0, 1, 0, '2017-12-12 09:23:32'),
(16, '20171212092404', 'Reliance Market', 'contact@reliancewisdom.com', '', 'Ishola Wasiu', 'wasiuonline@gmail.com', 'Successful Payment - Interwsitch [#R151306701324273M]', '<p>Dear Ishola Wasiu, this is to inform you that your payment of &#8358;31,000.00 for items order with transaction reference no. #R151306701324273M was successful and your order with invoice no. #INV9 has been confirmed.</p>\r\n<p>Kindly login to your profile on reliancewisdom.com.</p>', 0, 0, 0, '2017-12-12 09:24:04');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_data`
--
ALTER TABLE `admin_data`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admin_log`
--
ALTER TABLE `admin_log`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `admin_messages`
--
ALTER TABLE `admin_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `audit_log`
--
ALTER TABLE `audit_log`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `cart_orders`
--
ALTER TABLE `cart_orders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `category_types`
--
ALTER TABLE `category_types`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `delivery_options`
--
ALTER TABLE `delivery_options`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `items`
--
ALTER TABLE `items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `items_categories`
--
ALTER TABLE `items_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `items_conditions`
--
ALTER TABLE `items_conditions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `location`
--
ALTER TABLE `location`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `newsletter`
--
ALTER TABLE `newsletter`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payment_options`
--
ALTER TABLE `payment_options`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `reg_users`
--
ALTER TABLE `reg_users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `saved_items`
--
ALTER TABLE `saved_items`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transaction_log`
--
ALTER TABLE `transaction_log`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users_messages`
--
ALTER TABLE `users_messages`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_data`
--
ALTER TABLE `admin_data`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
--
-- AUTO_INCREMENT for table `admin_log`
--
ALTER TABLE `admin_log`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;
--
-- AUTO_INCREMENT for table `admin_messages`
--
ALTER TABLE `admin_messages`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;
--
-- AUTO_INCREMENT for table `audit_log`
--
ALTER TABLE `audit_log`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT for table `cart_orders`
--
ALTER TABLE `cart_orders`
  MODIFY `id` int(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;
--
-- AUTO_INCREMENT for table `category_types`
--
ALTER TABLE `category_types`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
--
-- AUTO_INCREMENT for table `delivery_options`
--
ALTER TABLE `delivery_options`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
--
-- AUTO_INCREMENT for table `items`
--
ALTER TABLE `items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=73;
--
-- AUTO_INCREMENT for table `items_categories`
--
ALTER TABLE `items_categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;
--
-- AUTO_INCREMENT for table `items_conditions`
--
ALTER TABLE `items_conditions`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
--
-- AUTO_INCREMENT for table `location`
--
ALTER TABLE `location`
  MODIFY `id` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=775;
--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT for table `newsletter`
--
ALTER TABLE `newsletter`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
--
-- AUTO_INCREMENT for table `payment_options`
--
ALTER TABLE `payment_options`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
--
-- AUTO_INCREMENT for table `reg_users`
--
ALTER TABLE `reg_users`
  MODIFY `id` int(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
--
-- AUTO_INCREMENT for table `saved_items`
--
ALTER TABLE `saved_items`
  MODIFY `id` int(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;
--
-- AUTO_INCREMENT for table `transaction_log`
--
ALTER TABLE `transaction_log`
  MODIFY `id` int(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
--
-- AUTO_INCREMENT for table `users_messages`
--
ALTER TABLE `users_messages`
  MODIFY `id` int(100) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 10, 2025 at 03:41 PM
-- Server version: 10.4.21-MariaDB
-- PHP Version: 7.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_pucungkerep`
--

-- --------------------------------------------------------

--
-- Table structure for table `agenda`
--

CREATE TABLE `agenda` (
  `id` int(11) NOT NULL,
  `photo` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `agenda`
--

INSERT INTO `agenda` (`id`, `photo`) VALUES
(5, '434b5c1ef49b8d91c3c127ebe5f8336e.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `banners`
--

CREATE TABLE `banners` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `text` varchar(255) NOT NULL,
  `photo` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `banners`
--

INSERT INTO `banners` (`id`, `title`, `text`, `photo`) VALUES
(1, 'Desa Pucungkerep', 'Sumber informasi terbaru tentang pemerintah Desa Pucungkerep', '98cecf563afbaef9013932045f823a54.png'),
(3, 'Kantor Desa Pucungkerep', ' \"Siap melayani masyarakat desa pucungkerep\"', '6f4b834d922d414b19b84d67bbe84bb6.png'),
(4, 'Masyarakat Desa', '\"Peningkatan Infrastruktur Desa: Perbaikan Jalan untuk Akses yang Lebih Baik\"', '96b1880a8db1e57a5debac40a604f51a.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `bg_majors`
--

CREATE TABLE `bg_majors` (
  `id` int(11) NOT NULL,
  `photo` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `bg_majors`
--

INSERT INTO `bg_majors` (`id`, `photo`) VALUES
(1, 'a1d3520fca0170b01c382783d598eb88.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `facilities`
--

CREATE TABLE `facilities` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `photo` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `facilities`
--

INSERT INTO `facilities` (`id`, `name`, `photo`) VALUES
(3, 'Lab Komputer', 'lab-komputer-20220825185508.jpg'),
(5, 'Kantin', 'kantin-20220825190142.png'),
(9, 'Musholla', 'musholla-20200430120051.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `groups`
--

CREATE TABLE `groups` (
  `id` mediumint(8) UNSIGNED NOT NULL,
  `name` varchar(20) NOT NULL,
  `description` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `groups`
--

INSERT INTO `groups` (`id`, `name`, `description`) VALUES
(1, 'admin', 'Administrator'),
(2, 'members', 'General User');

-- --------------------------------------------------------

--
-- Table structure for table `identity`
--

CREATE TABLE `identity` (
  `id` int(11) NOT NULL,
  `meta_title` varchar(255) NOT NULL,
  `meta_description` text NOT NULL,
  `meta_keyword` text NOT NULL,
  `photo` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `identity`
--

INSERT INTO `identity` (`id`, `meta_title`, `meta_description`, `meta_keyword`, `photo`) VALUES
(1, '', 'Pucungkerep adalah sebuah desa yang terletak di kecamatan Kaliwiro, kabupaten Wonosobo, Jawa Tengah, Indonesia.', 'Desa Pucungkerep', '18efe02e7fcc5c6a4ee8c619e501a7d9.png');

-- --------------------------------------------------------

--
-- Table structure for table `login_attempts`
--

CREATE TABLE `login_attempts` (
  `id` int(11) UNSIGNED NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `login` varchar(100) NOT NULL,
  `time` int(11) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- --------------------------------------------------------

--
-- Table structure for table `majors`
--

CREATE TABLE `majors` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `menus`
--

CREATE TABLE `menus` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `url` varchar(100) NOT NULL,
  `icon` varchar(100) NOT NULL,
  `is_active` char(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `menus`
--

INSERT INTO `menus` (`id`, `user_id`, `title`, `url`, `icon`, `is_active`) VALUES
(1, 2, 'Pengaturan Web', '', 'fas fa-fw fa-cog', 'Y'),
(2, 2, 'Agenda', 'jadwal', 'fas fa-fw fa-users', 'Y'),
(3, 2, 'Manajemen Media', '', 'fas fa-fw fa-school', 'Y'),
(4, 2, 'Struktur Organisasi', 'struktur', 'fas fa-fw fa-sitemap', 'Y'),
(5, 1, 'Manajemen User', 'user', 'fas fa-fw fa-user', 'Y'),
(6, 2, 'Profile', '', 'fas fa-fw fa-home', 'Y');

-- --------------------------------------------------------

--
-- Table structure for table `opening`
--

CREATE TABLE `opening` (
  `id` int(11) NOT NULL,
  `content` text NOT NULL,
  `photo` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `opening`
--

INSERT INTO `opening` (`id`, `content`, `photo`) VALUES
(1, 'Assalamu’alaikum warahmatullahi wabarakatuh.\r\n\r\nWebsite ini hadir sebagai bagian dari upaya Desa Pucungkerep dalam memanfaatkan teknologi informasi dan komunikasi secara optimal. Dengan sistem yang terintegrasi secara online, kami berkomitmen untuk meningkatkan transparansi informasi, mempercepat layanan publik, serta mendukung pertumbuhan ekonomi desa. Semua ini bertujuan untuk menjadikan Desa Pucungkerep sebagai desa yang maju, mandiri, dan berdaya saing, serta mampu beradaptasi dengan perkembangan zaman dan tantangan lingkungan.  \r\n\r\nKami mengucapkan terima kasih kepada seluruh pihak yang telah berkontribusi, baik melalui tenaga, pemikiran, maupun dukungan lainnya. Secara khusus, apresiasi kami sampaikan kepada semua mitra. Semoga kehadiran platform ini membawa manfaat besar bagi seluruh masyarakat Desa Pucungkerep.  \r\nWassalamu’alaikum warahmatullahi wabarakatuh.', '156d8d5b6eb4aa3640163a6bc62ddec7.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `seo_title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `photo` varchar(100) NOT NULL,
  `is_active` char(1) NOT NULL,
  `date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`id`, `title`, `seo_title`, `content`, `photo`, `is_active`, `date`) VALUES
(10, 'Perbaikan jalan Desa Pucungkerep', 'perbaikan-jalan-desa-pucungkerep', '\r\nPucungkerep, Wonosobo – Pemerintah Desa Pucungkerep bersama warga menggelar kegiatan perbaikan jalan desa sebagai upaya meningkatkan aksesibilitas dan kenyamanan bagi masyarakat. Kegiatan ini berlangsung pada 19 Januari 2025 dan melibatkan berbagai elemen masyarakat, termasuk perangkat desa, tokoh masyarakat, serta warga setempat yang bergotong royong demi kelancaran pembangunan infrastruktur desa.  \r\n\r\nKepala Desa Pucungkerep, dalam sambutannya menyampaikan bahwa perbaikan jalan ini merupakan langkah strategis dalam mendukung mobilitas warga serta meningkatkan perekonomian desa. “Jalan yang baik akan mempermudah akses ke sekolah, pasar, dan fasilitas kesehatan, serta menunjang kelancaran distribusi hasil pertanian dan usaha masyarakat,” ujarnya.  \r\n\r\nProyek perbaikan jalan ini didanai melalui dana pemerintah. Dengan adanya dukungan dari berbagai pihak, perbaikan jalan ini diharapkan dapat memberikan manfaat jangka panjang bagi seluruh warga.  \r\n\r\nSalah satu warga, Amir, mengungkapkan rasa syukur atas terlaksananya kegiatan ini. “Kami sangat terbantu dengan adanya perbaikan jalan ini. Sebelumnya, kondisi jalan rusak cukup menghambat aktivitas, terutama saat musim hujan. Sekarang, akses jadi lebih mudah dan nyaman,” tuturnya.  \r\n\r\nGotong royong menjadi semangat utama dalam kegiatan ini. Warga bahu-membahu melakukan pengerasan jalan, penimbunan lubang, serta pembersihan area sekitar. Kegiatan ini juga menjadi bukti nyata kebersamaan dan kepedulian masyarakat dalam membangun desa yang lebih baik.  \r\n\r\nDengan adanya perbaikan jalan ini, diharapkan Desa Pucungkerep semakin berkembang dan warganya dapat merasakan manfaat nyata dalam kehidupan sehari-hari. Pemerintah desa juga berkomitmen untuk terus meningkatkan infrastruktur demi kesejahteraan masyarakat.  \r\n\r\n-Redaksi Berita Pucungkerep', '-20250207121237.jpg', 'Y', '2025-02-07'),
(11, 'Penanaman TOGA (Tanaman Obat Keluarga)', 'penanaman-toga-tanaman-obat-keluarga', 'Pucungkerep, Wonosobo – Dalam upaya meningkatkan kesadaran masyarakat akan pentingnya tanaman obat keluarga (TOGA), warga Desa Pucungkerep bersama perangkat desa menggelar kegiatan penanaman TOGA pada [tanggal kegiatan]. Acara ini bertujuan untuk mendorong pemanfaatan tanaman herbal sebagai alternatif pengobatan alami serta memperkuat ketahanan pangan dan kesehatan masyarakat.  \r\n\r\nKegiatan ini berlangsung di Desa Pucungkerep dengan melibatkan berbagai pihak, termasuk kader PKK, kelompok tani, serta masyarakat umum. Berbagai jenis tanaman obat seperti jahe, kunyit, kencur, lidah buaya, dan sambiloto ditanam dalam kegiatan ini.  \r\n\r\nKepala Desa Pucungkerep, [Nama Kepala Desa], dalam sambutannya menyampaikan bahwa penanaman TOGA merupakan langkah nyata dalam meningkatkan kesadaran masyarakat akan pentingnya tanaman herbal. “Dengan adanya TOGA, masyarakat dapat lebih mandiri dalam menjaga kesehatan, mengurangi ketergantungan pada obat-obatan kimia, serta memanfaatkan lahan kosong untuk hal yang lebih bermanfaat,” ujarnya.  \r\n\r\nSelain penanaman, kegiatan ini juga diisi dengan edukasi mengenai manfaat masing-masing tanaman serta cara pengolahannya sebagai obat tradisional. Tanaman obat seperti jahe dan kunyit sangat berguna, terutama untuk menjaga daya tahan tubuh.\r\n\r\nDengan adanya program penanaman TOGA ini, diharapkan masyarakat Desa Pucungkerep semakin sadar akan pentingnya tanaman herbal sebagai bagian dari gaya hidup sehat. Pemerintah desa juga berencana untuk terus mengembangkan program ini agar semakin banyak warga yang dapat memanfaatkan tanaman obat keluarga dalam kehidupan sehari-hari.  \r\n\r\nRedaksi Berita Pucungkerep', 'penanaman-toga-tanaman-obat-keluarga-20250207122349.jpg', 'Y', '2025-02-07'),
(12, 'Bantu UMKM dalam Pengemasan Gula Semut', 'bantu-umkm-dalam-pengemasan-gula-semut', 'Mahasiswa Kuliah Kerja Nyata (KKN) Universitas Muhammadiyah Purwokerto (UMP) turut serta dalam pengembangan produk lokal dengan mengadakan program pelatihan pengemasan gula semut bagi pelaku Usaha Mikro, Kecil, dan Menengah (UMKM) di Desa Pucungkerep, Wonosobo.\r\n\r\nKegiatan ini bertujuan untuk meningkatkan daya saing produk gula semut yang merupakan hasil produksi petani lokal. Dalam pelatihan yang berlangsung di Balai Desa, mahasiswa KKN UMP memberikan edukasi tentang teknik pengemasan yang higienis, penggunaan label yang menarik, serta strategi pemasaran agar produk lebih bernilai jual di pasar nasional maupun internasional.\r\n\r\nKetua kelompok KKN, Alif Arhansyah, menyampaikan bahwa pengemasan yang baik tidak hanya berfungsi untuk menjaga kualitas produk, tetapi juga menjadi faktor penting dalam menarik minat konsumen.\r\n\r\n\"Kami berharap, melalui program ini, para pelaku UMKM dapat meningkatkan nilai tambah produk mereka sehingga dapat menjangkau pasar yang lebih luas,\" ujar Alif.\r\n\r\nKepala Desa [Nama Kepala Desa] mengapresiasi inisiatif mahasiswa KKN UMP dalam membantu masyarakat mengembangkan usaha mereka. \"Kami sangat terbantu dengan adanya program ini. Dengan pengemasan yang lebih baik, kami optimis gula semut dari desa kami dapat lebih dikenal,\" katanya.\r\n\r\nSelain pelatihan, mahasiswa KKN juga membantu UMKM dalam pembuatan desain kemasan dan pemasaran melalui platform digital. Kegiatan ini mendapat respons positif dari masyarakat dan diharapkan dapat menjadi langkah awal bagi pengembangan industri gula semut di desa tersebut.\r\n\r\nDengan adanya program ini, diharapkan potensi lokal semakin berkembang dan kesejahteraan petani serta pelaku UMKM dapat meningkat secara signifikan.\r\n\r\n', '-20250208023102.jpg', 'Y', '2025-02-08'),
(13, 'Mahasiswa KKN UMP Gelar Program DSPS', 'mahasiswa-kkn-ump-gelar-program-dsps', 'Mahasiswa Kuliah Kerja Nyata (KKN) Universitas Muhammadiyah Purwokerto (UMP) mengadakan program \"Dapur Sehat Peduli Stunting\" di Desa Pucungkerep sebagai upaya untuk meningkatkan kesadaran masyarakat terhadap pentingnya gizi seimbang dalam mencegah stunting pada anak.\r\n\r\nKegiatan ini dilakukan sebagai bentuk kepedulian terhadap masalah stunting yang masih menjadi tantangan di berbagai daerah. Dalam program ini, mahasiswa KKN UMP memberikan edukasi kepada ibu-ibu dan kader posyandu tentang pentingnya asupan gizi yang baik untuk tumbuh kembang anak. Selain itu, mereka juga mengadakan praktik memasak makanan sehat yang bergizi, mudah diolah, dan terjangkau bagi keluarga.\r\n\r\nKetua kelompok KKN, Alif, menjelaskan bahwa program ini bertujuan untuk memberikan solusi praktis dalam memenuhi kebutuhan gizi anak-anak.\r\n\r\n\"Kami ingin mengedukasi masyarakat bahwa makanan sehat tidak harus mahal. Dengan bahan lokal yang mudah didapat, kita bisa menyajikan makanan bergizi untuk mencegah stunting,\" ujarnya.\r\n\r\nKepala Desa Pucungkerep menyambut baik program ini dan berharap dapat memberikan manfaat jangka panjang bagi masyarakat. \"Kami sangat mengapresiasi inisiatif mahasiswa KKN UMP. Kegiatan ini membantu meningkatkan kesadaran warga tentang pentingnya gizi bagi anak-anak agar tumbuh sehat dan cerdas,\" katanya.\r\n\r\nSelain penyuluhan dan praktik memasak, mahasiswa KKN juga membagikan buku panduan gizi serta resep makanan sehat kepada warga. Program ini mendapat respons positif dari masyarakat dan diharapkan dapat menjadi langkah awal dalam menekan angka stunting di desa tersebut.\r\n\r\nDengan adanya kegiatan \"Dapur Sehat Peduli Stunting\", mahasiswa KKN UMP berharap masyarakat semakin memahami pentingnya pola makan sehat dalam membangun generasi yang lebih sehat dan berkualitas.', 'mahasiswa-kkn-ump-gelar-program-dapur-sehat-peduli-stunting-20250208023549.jpg', 'Y', '2025-02-08'),
(14, 'Mahasiswa KKN UMP Peduli Kesalamatan', 'mahasiswa-kkn-ump-peduli-kesalamatan', 'Mahasiswa Kuliah Kerja Nyata (KKN) Universitas Muhammadiyah Purwokerto (UMP) melakukan aksi nyata dalam meningkatkan keselamatan pejalan kaki dengan membangun zebra cross di titik strategis Desa Pucungkerep.\r\n\r\nProgram ini dilakukan sebagai respons terhadap minimnya fasilitas keselamatan bagi pejalan kaki, terutama di sekitar sekolah, pasar, dan pusat keramaian desa. Dengan adanya zebra cross, diharapkan masyarakat lebih tertib dalam berlalu lintas dan angka kecelakaan dapat ditekan.\r\n\r\nKetua kelompok KKN, Alif menjelaskan bahwa program ini merupakan bagian dari upaya peningkatan kesadaran masyarakat terhadap pentingnya keselamatan di jalan.\r\n\r\n\"Kami melihat banyak anak sekolah dan warga yang kesulitan menyeberang jalan dengan aman. Oleh karena itu, kami berinisiatif membuat zebra cross sebagai solusi sederhana namun sangat bermanfaat,\" ujarnya.\r\n\r\nPembangunan zebra cross ini dilakukan dengan melibatkan perangkat desa dan warga sekitar. Selain pengecatan jalan, mahasiswa KKN UMP juga memberikan sosialisasi kepada masyarakat dan pengendara mengenai pentingnya mematuhi rambu lalu lintas demi keselamatan bersama.\r\n\r\nKepala Desa Pucungkerep mengapresiasi langkah mahasiswa KKN dalam menciptakan lingkungan yang lebih aman bagi pejalan kaki. \"Kami sangat berterima kasih atas inisiatif ini. Dengan adanya zebra cross, warga, terutama anak-anak dan lansia, kini bisa menyeberang dengan lebih aman,\" katanya.\r\n\r\nMasyarakat pun menyambut baik kegiatan ini dan berharap ada lebih banyak fasilitas pendukung keselamatan lalu lintas di desa mereka. Dengan adanya program \"Pembuatan Zebra Cross\", mahasiswa KKN UMP menunjukkan bahwa kepedulian terhadap keselamatan berlalu lintas dapat diwujudkan melalui aksi nyata yang memberikan dampak positif bagi masyarakat.', 'mahasiswa-kkn-ump-peduli-kesalamatan-20250208024808.jpg', 'Y', '2025-02-08');

-- --------------------------------------------------------

--
-- Table structure for table `structure`
--

CREATE TABLE `structure` (
  `id` int(11) NOT NULL,
  `photo` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `structure`
--

INSERT INTO `structure` (`id`, `photo`) VALUES
(1, 'bc25851a9fa3bf294fc6313c58eed272.png');

-- --------------------------------------------------------

--
-- Table structure for table `submenus`
--

CREATE TABLE `submenus` (
  `id` int(11) NOT NULL,
  `menu_id` int(11) NOT NULL,
  `sub_title` varchar(50) NOT NULL,
  `sub_url` varchar(100) NOT NULL,
  `is_active` char(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `submenus`
--

INSERT INTO `submenus` (`id`, `menu_id`, `sub_title`, `sub_url`, `is_active`) VALUES
(1, 1, 'Identitas Web', 'identitas', 'Y'),
(2, 1, 'Sambutan', 'sambutan', 'Y'),
(3, 3, 'Banner', 'banner', 'Y'),
(4, 3, 'Fasilitas', 'fasilitas', 'Y'),
(5, 3, 'Berita', 'berita', 'Y'),
(6, 3, 'Background', 'background', 'Y');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) UNSIGNED NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `username` varchar(100) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(254) NOT NULL,
  `activation_selector` varchar(255) DEFAULT NULL,
  `activation_code` varchar(255) DEFAULT NULL,
  `forgotten_password_selector` varchar(255) DEFAULT NULL,
  `forgotten_password_code` varchar(255) DEFAULT NULL,
  `forgotten_password_time` int(11) UNSIGNED DEFAULT NULL,
  `remember_selector` varchar(255) DEFAULT NULL,
  `remember_code` varchar(255) DEFAULT NULL,
  `created_on` int(11) UNSIGNED NOT NULL,
  `last_login` int(11) UNSIGNED DEFAULT NULL,
  `active` tinyint(1) UNSIGNED DEFAULT NULL,
  `first_name` varchar(50) DEFAULT NULL,
  `last_name` varchar(50) DEFAULT NULL,
  `company` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `ip_address`, `username`, `password`, `email`, `activation_selector`, `activation_code`, `forgotten_password_selector`, `forgotten_password_code`, `forgotten_password_time`, `remember_selector`, `remember_code`, `created_on`, `last_login`, `active`, `first_name`, `last_name`, `company`, `phone`) VALUES
(1, '127.0.0.1', 'administrator', '$2y$12$pfe4X24wUalRwJseC96pLOh2FshRtmYVNRhS8eLTKCSv9KVXRWxBy', 'admin@mail.com', NULL, '', NULL, NULL, NULL, '596e84bb08dbb2f0613ee61c5400442ad27b6dab', '$2y$10$rsdNoFQhObtgyuaFA2b0Z.P4akvqA6v/I9ixXN6D0okjHWVOI/.Ya', 1268889823, 1739188521, 1, 'Admin', 'Desa', NULL, '081222332442'),
(2, '::1', 'admindesa@gmail.com', '$2y$10$MGQQtlSLU0QW1Snv3At8X.rCxLnconrn0wiFKRkc/1MvE27rbw0Lu', 'admindesa@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1738923005, 1738923212, 1, 'Admin', 'Desa', 'Desa Pucungkerep', '-');

-- --------------------------------------------------------

--
-- Table structure for table `users_groups`
--

CREATE TABLE `users_groups` (
  `id` int(11) UNSIGNED NOT NULL,
  `user_id` int(11) UNSIGNED NOT NULL,
  `group_id` mediumint(8) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

--
-- Dumping data for table `users_groups`
--

INSERT INTO `users_groups` (`id`, `user_id`, `group_id`) VALUES
(38, 1, 1),
(39, 1, 2),
(40, 2, 2);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `agenda`
--
ALTER TABLE `agenda`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `banners`
--
ALTER TABLE `banners`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bg_majors`
--
ALTER TABLE `bg_majors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `facilities`
--
ALTER TABLE `facilities`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `groups`
--
ALTER TABLE `groups`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `identity`
--
ALTER TABLE `identity`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `login_attempts`
--
ALTER TABLE `login_attempts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `majors`
--
ALTER TABLE `majors`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `menus`
--
ALTER TABLE `menus`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `opening`
--
ALTER TABLE `opening`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `structure`
--
ALTER TABLE `structure`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `submenus`
--
ALTER TABLE `submenus`
  ADD PRIMARY KEY (`id`),
  ADD KEY `menu_id` (`menu_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uc_email` (`email`),
  ADD UNIQUE KEY `uc_activation_selector` (`activation_selector`),
  ADD UNIQUE KEY `uc_forgotten_password_selector` (`forgotten_password_selector`),
  ADD UNIQUE KEY `uc_remember_selector` (`remember_selector`);

--
-- Indexes for table `users_groups`
--
ALTER TABLE `users_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uc_users_groups` (`user_id`,`group_id`),
  ADD KEY `fk_users_groups_users1_idx` (`user_id`),
  ADD KEY `fk_users_groups_groups1_idx` (`group_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `agenda`
--
ALTER TABLE `agenda`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `banners`
--
ALTER TABLE `banners`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `bg_majors`
--
ALTER TABLE `bg_majors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `facilities`
--
ALTER TABLE `facilities`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `groups`
--
ALTER TABLE `groups`
  MODIFY `id` mediumint(8) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `identity`
--
ALTER TABLE `identity`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `login_attempts`
--
ALTER TABLE `login_attempts`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `majors`
--
ALTER TABLE `majors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `menus`
--
ALTER TABLE `menus`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `opening`
--
ALTER TABLE `opening`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `structure`
--
ALTER TABLE `structure`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `submenus`
--
ALTER TABLE `submenus`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `users_groups`
--
ALTER TABLE `users_groups`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `submenus`
--
ALTER TABLE `submenus`
  ADD CONSTRAINT `submenus_ibfk_1` FOREIGN KEY (`menu_id`) REFERENCES `menus` (`id`);

--
-- Constraints for table `users_groups`
--
ALTER TABLE `users_groups`
  ADD CONSTRAINT `fk_users_groups_groups1` FOREIGN KEY (`group_id`) REFERENCES `groups` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION,
  ADD CONSTRAINT `fk_users_groups_users1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE NO ACTION;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

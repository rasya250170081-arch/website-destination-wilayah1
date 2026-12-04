-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 02, 2026 at 07:22 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `wisata_aceh`
--

-- --------------------------------------------------------

--
-- Table structure for table `destinasi_wisata`
--

CREATE TABLE `destinasi_wisata` (
  `id_destinasi` int(11) NOT NULL,
  `nama_destinasi` varchar(150) NOT NULL,
  `jenis_wisata` varchar(50) NOT NULL,
  `kabupaten_kota` varchar(50) NOT NULL,
  `lokasi` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `destinasi_wisata`
--

INSERT INTO `destinasi_wisata` (`id_destinasi`, `nama_destinasi`, `jenis_wisata`, `kabupaten_kota`, `lokasi`) VALUES
(1, 'Pantai Ujong Serangga, Pesona Sunset yang Menenangkan', 'Wisata Alam', 'Aceh Barat Daya', 'Desa Padang Baru, Kec. Susoh, Kab. Aceh Barat Daya'),
(2, 'Air Terjun Babah Suak, Surga Tersembunyi di Tengah Hutan', 'Wisata Alam', 'Aceh Barat Daya', 'Kawasan Perbukitan Babah Suak, Kab. Aceh Barat Daya'),
(3, 'Pantai Lhok Pawoh, Ikon Wisata Bahari Abdy', 'Wisata Alam', 'Aceh Barat Daya', 'Desa Lhok Pawoh, Kec. Manggeng, Kab. Aceh Barat Daya'),
(4, 'Pulau Gosong, Eksotisme Pasir Timbul di Tengah Laut', 'Wisata Alam', 'Aceh Barat Daya', 'Desa Sangkalan, Kec. Susoh, Kab. Aceh Barat Daya'),
(5, 'Gunung Kila, Destinasi Pendakian yang Menantang', 'Wisata Alam', 'Aceh Barat Daya', 'Desa Kuta Tinggi, Kec. Blangpidie, Kab. Aceh Barat Daya'),
(6, 'Air Terjun Kolam Biru Rerebe', 'Wisata Alam', 'Gayo Lues', 'Desa Rerebe, Kec. Tripe Jaya, Kab. Gayo Lues'),
(7, 'Bukit Cinta', 'Wisata Buatan', 'Gayo Lues', 'Desa Penggalangan, Kec. Blangkejeren, Kab. Gayo Lues'),
(8, 'Taman Nasional Gunung Leuser', 'Wisata Alam', 'Gayo Lues', 'Jalur Pendakian Kedah, Kec. Blangjerango, Kab. Gayo Lues'),
(9, 'Wisata Kuala Paret', 'Wisata Alam', 'Aceh Tamiang', 'Kampung Kaloy, Kec. Tamiang Hulu, Kab. Aceh Tamiang'),
(10, 'Wisata Pemandian Sungai Gunung Pandan', 'Wisata Alam', 'Aceh Tamiang', 'Kampung Selamat, Kec. Tenggulun, Kab. Aceh Tamiang'),
(11, 'Pemandian Air Panas Kaloy', 'Wisata Alam', 'Aceh Tamiang', 'Kampung Kaloy, Kec. Tamiang Hulu, Kab. Aceh Tamiang'),
(12, 'Air Terjun Sangkapane', 'Wisata Alam', 'Aceh Tamiang', 'Kampung Pengidam / Bengkelang, Kec. Bandar Pusaka, Kab. Aceh Tamiang'),
(13, 'Air Terjun Seribu', 'Wisata Alam', 'Aceh Tamiang', 'Kampung Rongoh, Kec. Tamiang Hulu, Kab. Aceh Tamiang'),
(14, 'Air Terjun Gunung Pandan', 'Wisata Alam', 'Aceh Tamiang', 'Dusun Pandan, Kampung Selamat, Kec. Tenggulun, Kab. Aceh Tamiang'),
(15, 'Air Terjun Tamsar 27', 'Wisata Alam', 'Aceh Tamiang', 'Kampung Bengkelang, Kec. Bandar Pusaka, Kab. Aceh Tamiang'),
(16, 'Wisata Pendidikan Mangrove Ujung Tamiang', 'Wisata Alam', 'Aceh Tamiang', 'Desa Pusung Kapal, Kec. Seruway, Kab. Aceh Tamiang'),
(17, 'Pantai Nagan Permai', 'Wisata Alam', 'Nagan Raya', 'Desa Gampong Lhok & Suak Puntong, Kec. Kuala Pesisir, Kab. Nagan Raya'),
(18, 'Pantai Seunagan', 'Wisata Alam', 'Nagan Raya', 'Desa Kuala Trang / Kubang Gajah, Kec. Kuala Pesisir, Kab. Nagan Raya'),
(19, 'Pantai Kuala Tripa', 'Wisata Alam', 'Nagan Raya', 'Kec. Tripa Makmur, Kab. Nagan Raya'),
(20, 'Danau Laot Tadu', 'Wisata Alam', 'Nagan Raya', 'Gampong Krueng Itam / Alue Gajah, Kec. Tadu Raya, Kab. Nagan Raya'),
(21, 'Pulau Keluang', 'Wisata Alam', 'Aceh Jaya', 'Kec. Jaya, Kab. Aceh Jaya'),
(22, 'Pulau Tsunami', 'Wisata Alam', 'Aceh Jaya', 'Kawasan Gle Jong, Kec. Jaya, Kab. Aceh Jaya'),
(23, 'Pantai Kuala Merisi', 'Wisata Alam', 'Aceh Jaya', 'Desa Dayah Baro / Ketapang, Kec. Krueng Sabee, Kab. Aceh Jaya'),
(24, 'Puncak Gunung Geurutee', 'Wisata Alam', 'Aceh Jaya', 'Jl. Banda Aceh–Meulaboh, Meudheun, Kec. Jaya, Kab. Aceh Jaya'),
(25, 'Puncak Lageun', 'Wisata Alam', 'Aceh Jaya', 'Desa Lhok Geulumpang, Kec. Setia Bakti, Kab. Aceh Jaya'),
(26, 'Pemandian Air Panas Wih Pesam', 'Wisata Alam', 'Bener Meriah', 'Simpang Balik, Kec. Wih Pesam, Kab. Bener Meriah'),
(27, 'Pemandian Air Panas Bandar Lampahan', 'Wisata Alam', 'Bener Meriah', 'Kampung Bandar Lampahan, Kec. Timang Gajah, Kab. Bener Meriah'),
(28, 'Lut Kucak', 'Wisata Alam', 'Bener Meriah', 'Kampung Lut Kucak, Kec. Wih Pesam, Kab. Bener Meriah'),
(29, 'Air Terjun Reje Ilang', 'Wisata Alam', 'Bener Meriah', 'Desa Meriah Jaya, Kec. Gajah Putih, Kab. Bener Meriah'),
(30, 'Arung Jeram Samar Kilang', 'Wisata Alam', 'Bener Meriah', 'Kawasan Samar Kilang, Kec. Syiah Utama, Kab. Bener Meriah'),
(31, 'Air Terjun 7 Bidadari', 'Wisata Alam', 'Bener Meriah', 'Hutan Syiah Utama Selatan, Kec. Syiah Utama, Kab. Bener Meriah'),
(32, 'Pentago Garden', 'Wisata Alam', 'Bener Meriah', 'Desa Blang Tampu, Kec. Bukit, Kab. Bener Meriah'),
(33, 'Umah Pitu Ruang Bale Atu', 'Wisata Budaya', 'Bener Meriah', 'Kampung Bale Atu, Kec. Bukit, Kab. Bener Meriah'),
(34, 'Wisata Taman Kota.', 'Wisata Buatan', 'Pidie Jaya', 'Komplek Perkantoran Cot Trieng, Kec. Meureudu, Kab. Pidie Jaya'),
(35, 'PANTAI KIRAN', 'Wisata Alam', 'Pidie Jaya', 'Kec. Jangka Buya, Kab. Pidie Jaya'),
(36, 'Museum Tsunami Banda Aceh', 'Wisata Budaya', 'Kota Banda Aceh', 'Jl. Sultan Iskandar Muda No. 3, Sukaramai, Kec. Baiturrahman, Kota Banda Aceh'),
(37, 'Masjid Raya Baiturrahman Banda Aceh', 'Wisata Budaya', 'Kota Banda Aceh', 'Jl. Moh. Jam No. 1, Kp. Baru, Kec. Baiturrahman, Kota Banda Aceh'),
(38, 'Museum Negeri Aceh', 'Wisata Budaya', 'Kota Banda Aceh', 'Jl. Sultan Mahmudsyah No. 10, Peuniti, Kec. Baiturrahman, Kota Banda Aceh'),
(39, 'Taman Putroe Phang di Aceh', 'Wisata Buatan', 'Kota Banda Aceh', 'Jl. Teuku Umar, Sukaramai, Kec. Baiturrahman, Kota Banda Aceh'),
(40, 'Pantai Iboih', 'Wisata Alam', 'Kota Sabang', 'Gampong Iboih, Kec. Sukamakmue, Kota Sabang'),
(41, 'Pulau Rubiah', 'Wisata Alam', 'Kota Sabang', 'Perairan Barat Laut Pulau Weh (Seberang Pantai Iboih), Kec. Sukamakmue, Kota Sabang'),
(42, 'Pantai Anoi Itam', 'Wisata Alam', 'Kota Sabang', 'Gampong Anoi Itam (Kec. Sukajaya), Kota Sabang'),
(43, 'Gua Sarang', 'Wisata Alam', 'Kota Sabang', 'Gampong Iboih, Kec. Sukamakmue, Kota Sabang'),
(44, 'Pantai Ujung Kareung', 'Wisata Alam', 'Kota Sabang', 'Gampong Ujong Kareung, Kec. Sukajaya, Kota Sabang'),
(45, 'Air Terjun Pria Laot', 'Wisata Alam', 'Kota Sabang', 'Gampong Batee Shok, Kec. Sukamakmue, Kota Sabang'),
(46, 'Danau Aneuk Laot', 'Wisata Alam', 'Kota Sabang', 'Gampong Aneuk Laot, Kec. Sukajaya, Kota Sabang'),
(47, 'Pantai Sumur Tiga', 'Wisata Alam', 'Kota Sabang', 'Gampong Ie Meulee, Kec. Sukajaya, Kota Sabang'),
(48, 'Hutan Mangrove Kuala Langsa', 'Wisata Alam', 'Kota Langsa', 'Gampong Kuala Langsa, Kec. Langsa Barat, Kota Langsa'),
(49, 'Taman Bambu Runcing', 'Wisata Buatan', 'Kota Langsa', 'Gampong Jawa, Kec. Langsa Kota, Kota Langsa'),
(50, 'Pantai Ujong Blang', 'Wisata Alam', 'Kota Lhokseumawe', 'Gampong Ujong Blang, Kec. Banda Sakti, Kota Lhokseumawe'),
(51, 'Waduk Jeulikat', 'Wisata Alam', 'Kota Lhokseumawe', 'Gampong Jeulikat, Kec. Blang Mangat, Kota Lhokseumawe'),
(52, 'Taman Goa Jepang', 'Wisata Alam', 'Kota Lhokseumawe', 'Gampong Blang Panyang, Kec. Muara Satu, Kota Lhokseumawe'),
(53, 'Waduk Reservoir', 'Wisata Alam', 'Kota Lhokseumawe', 'Gampong Pusong, Kec. Banda Sakti, Kota Lhokseumawe'),
(54, 'Air Terjun Kedabuhan', 'Wisata Alam', 'Kota Subulussalam', 'Jl. Subulussalam–Sidikalang, Desa Jontor, Kec. Penanggalan, Kota Subulussalam'),
(55, 'Air Terjun Silangit-Langit', 'Wisata Alam', 'Kota Subulussalam', 'Kampong Singgersing, Kec. Sultan Daulat, Kota Subulussalam'),
(56, 'Air Terjun SKPC', 'Wisata Alam', 'Kota Subulussalam', 'Desa Penuntungan / Lae Bersih, Kec. Penanggalan, Kota Subulussalam'),
(57, 'Sungai Lae Kombih', 'Wisata Alam', 'Kota Subulussalam', 'Kawasan TAHURA Lae Kombih, Kec. Penanggalan, Kota Subulussalam'),
(58, 'Jembatan Lae Kombih', 'Wisata Buatan', 'Kota Subulussalam', 'Desa Dasan Raja, Kec. Penanggalan, Kota Subulussalam'),
(59, 'Lae Soraya', 'Wisata Alam', 'Kota Subulussalam', 'Kampong Pasir Belo, Kec. Sultan Daulat, Kota Subulussalam'),
(60, 'Pantai Lasikin', 'Wisata Alam', 'Simeulue', 'Desa Lasikin, Kec. Teupah Tengah, Kab. Simeulue'),
(61, 'Pantai Along', 'Wisata Alam', 'Simeulue', 'Desa Along (Along Jaya), Kec. Salang, Kab. Simeulue'),
(62, 'Pantai Naibos', 'Wisata Alam', 'Simeulue', 'Desa Naibos, Kec. Teupah Barat, Kab. Simeulue'),
(63, 'Pemakaman Tgk. Khailullah', 'Wisata Budaya', 'Simeulue', 'Desa Kampung Aie, Kec. Simeulue Tengah, Kab. Simeulue'),
(64, 'Pulau Simanaha', 'Wisata Alam', 'Simeulue', 'Kec. Simeulue Timur, Kab. Simeulue'),
(65, 'Pulau Mincau', 'Wisata Alam', 'Simeulue', 'Kec. Teupah Barat, Kab. Simeulue'),
(66, 'Wisata Bumdes Pasi Bakelok', 'Wisata Alam', 'Aceh Singkil', 'Desa Teluk Nibung, Kec. Pulau Banyak, Kab. Aceh Singkil'),
(67, 'Ujung Batu', 'Wisata Alam', 'Aceh Singkil', 'Desa Teluk Nibung, Kec. Pulau Banyak, Kab. Aceh Singkil'),
(68, 'Jembatan Balai Bung', 'Wisata Buatan', 'Aceh Singkil', 'Penghubung Pulau Balai – Pulau Teluk Nibung, Kec. Pulau Banyak, Kab. Aceh Singkil'),
(69, 'Kolam Renang Pulo Madura', 'Wisata Buatan', 'Aceh Singkil', 'Desa Tunas Harapan, Kec. Gunung Meriah, Kab. Aceh Singkil'),
(70, 'DANAU BUNGARA', 'Wisata Alam', 'Aceh Singkil', 'Desa Danau Bungara, Kecamatan Kota Baharu, Kabupaten Aceh Singkil'),
(71, 'PULAU PALAMBAK', 'Wisata Alam', 'Aceh Singkil', 'Kec. Pulau Banyak, Kab. Aceh Singkil'),
(72, 'Pantai Batee Puteh', 'Wisata Alam', 'Aceh Selatan', 'Gampong Lhok Aman, Kec. Meukek, Kab. Aceh Selatan'),
(73, 'Pantai Lhok Nibong', 'Wisata Alam', 'Aceh Selatan', 'Gampong Labuhan Tarok, Kec. Meukek, Kab. Aceh Selatan'),
(74, 'Sungai Jambo Papeun', 'Wisata Alam', 'Aceh Selatan', 'Gampong Jambo Papeun, Kec. Meukek, Kab. Aceh Selatan'),
(75, 'Dermaga Tradisional Tapaktuan', 'Wisata Buatan', 'Aceh Selatan', 'Kec. Tapaktuan, Kab. Aceh Selatan'),
(76, 'Waterboom Anugerah', 'Wisata Buatan', 'Aceh Selatan', 'Gampong Ladang Rimba, Kec. Trumon Tengah, Kab. Aceh Selatan'),
(77, 'Makam Tuan Tapa', 'Wisata Budaya', 'Aceh Selatan', 'Kel. Padang, Kec. Tapaktuan, Kab. Aceh Selatan'),
(78, 'Pantai Sawang Biduk Buruak', 'Wisata Alam', 'Aceh Selatan', 'Kawasan Padang Bakau, Desa Sawang Indah, Kec. Labuhanhaji, Kab. Aceh Selatan'),
(79, 'Pantai Cemara Ujung Batee', 'Wisata Alam', 'Aceh Selatan', 'Kec. Pasie Raja, Kab. Aceh Selatan'),
(80, 'Ruang Terbuka Hijau Taman Pala Indah', 'Wisata Buatan', 'Aceh Selatan', 'Gampong Pasar, Kec. Tapaktuan, Kab. Aceh Selatan'),
(81, 'Air Terjun Tangga Seribu', 'Wisata Alam', 'Aceh Selatan', 'Kec. Trumon Tengah, Kab. Aceh Selatan'),
(82, 'Air terjun ketambe', 'Wisata Alam', 'Aceh Tenggara', 'Jl. Kutacane–Blangkejeren Km 32, Desa Ketambe, Kec. Ketambe, Kab. Aceh Tenggara'),
(83, 'Jeram alas', 'Wisata Alam', 'Aceh Tenggara', 'Desa Lawe Mengkudu, Kec. Ketambe, Kab. Aceh Tenggara'),
(84, 'Pantai Kuala Peudawa', 'Wisata Alam', 'Aceh Timur', 'Kec. Peudawa, Kab. Aceh Timur'),
(85, 'Air Terjun Seulureu', 'Wisata Alam', 'Aceh Timur', 'Jl. Peunaron, Gampong Tampak, Kec. Peunaron, Kab. Aceh Timur'),
(86, 'kuala panggoh', 'Wisata Alam', 'Aceh Timur', 'Desa Alur Duren, Kec. Serbajadi, Kab. Aceh Timur'),
(87, 'waduk pemkab aceh timur', 'Wisata Buatan', 'Aceh Timur', 'Kompleks Pusat Pemerintahan Kab. Aceh Timur, Kec. Idi Rayeuk, Kab. Aceh Timur'),
(88, 'Makam Sultan Alaidin Syah Sayed Maulana Abdul Aziz Syah', 'Wisata Budaya', 'Aceh Timur', 'Gampong Mon Geudong Kec. Peureulak Barat, Kab. Aceh Timur'),
(89, 'Masjid Ba`alawi', 'Wisata Budaya', 'Aceh Timur', 'Gampong Pucok Alue Dua, Kec. Simpang Ulim, Kab. Aceh Timur'),
(90, 'Kubu Aneuk 3 Alue Bu', 'Wisata Budaya', 'Aceh Timur', 'Jl. Lintas Sumatera, Gampong Paya Gajah, Kec. Peureulak Barat, Kab. Aceh Timur'),
(91, 'vihara murni sakti', 'Wisata Buatan', 'Aceh Timur', 'Jl. Sultan Iskandar Muda, Kec. Idi Rayeuk, Kab. Aceh Timur'),
(92, 'wisata Air Panas Terujak', 'Wisata Alam', 'Aceh Timur', 'Desa Terujak, Kec. Serbajadi, Kab. Aceh Timur'),
(93, 'Pantai Pelangi', 'Wisata Alam', 'Aceh Timur', 'Gampong Matang Rayeuk, Kec. Idi Timur, Kab. Aceh Timur'),
(94, 'Mesjid Agung Darul Salihin', 'Wisata Budaya', 'Aceh Timur', 'Kec. Idi Rayeuk, Kab. Aceh Timur'),
(95, 'AIR TERJUN MENGAYA', 'Wisata Alam', 'Aceh Tengah', 'Desa Mengaya, Kec. Bintang, Kab. Aceh Tengah'),
(96, 'Arung Jeram Lukub Badak', 'Wisata Alam', 'Aceh Tengah', 'Jl. Takengon–Angkup, Desa Lukup Badak, Kec. Pegasing, Kab. Aceh Tengah'),
(97, 'DERMAGA LUKUP PENALAM', 'Wisata Buatan', 'Aceh Tengah', 'Kawasan Dedalu, Kec. Lut Tawar, Kab. Aceh Tengah'),
(98, 'LANCUK LEWENG', 'Wisata Alam', 'Aceh Tengah', 'Kampung Asir-Asir, Kec. Lut Tawar, Kab. Aceh Tengah'),
(99, 'MUSEUM NEGERI GAYO', 'Wisata Budaya', 'Aceh Tengah', 'Kemili / Kemili Baru, Kec. Bebesen, Kab. Aceh Tengah'),
(100, 'WISATA BATU SUSUN', 'Wisata Alam', 'Aceh Tengah', 'Kampung Tensaren, Kec. Bebesen, Kab. Aceh Tengah'),
(101, 'GOA PUTRI PUKES', 'Wisata Budaya', 'Aceh Tengah', 'Kampung Mendale, Kec. Kebayakan, Kab. Aceh Tengah'),
(102, 'LUNGUNDI PARK', 'Wisata Buatan', 'Aceh Tengah', 'Jl. Lintang / Jl. Sengeda, Lintang Mampak, Kab. Aceh Tengah'),
(103, 'ANAK MAS RIVER PARADISE', 'Wisata Alam', 'Aceh Tengah', 'Kampung Jurusen, Kec. Pegasing, Kab. Aceh Tengah'),
(104, 'PANTE GEMASIH', 'Wisata Buatan', 'Aceh Tengah', 'Kec. Kebayakan, Kab. Aceh Tengah'),
(105, 'LOYANG DATU', 'Wisata Budaya', 'Aceh Tengah', 'Desa Isaq, Kec. Linge, Kab. Aceh Tengah'),
(106, 'MASJID AGUNG RUHAMA', 'Wisata Budaya', 'Aceh Tengah', 'Jl. Lebe Kader No. 2, Takengon Barat, Kec. Lut Tawar, Kab. Aceh Tengah'),
(107, 'TAMBATAN PERAHU LOT KALA', 'Wisata Buatan', 'Aceh Tengah', 'Desa Lot Kala, Kec. Kebayakan, Kab. Aceh Tengah'),
(108, 'Kolam Renang Elang Sakti', 'Wisata Buatan', 'Aceh Barat', 'Gampong Ujong Tanoh Darat, Kec. Meureubo, Kab. Aceh Barat'),
(109, 'Taman Pantai Kasih', 'Wisata Alam', 'Aceh Barat', 'Kec. Johan Pahlawan (Meulaboh), Kab. Aceh Barat'),
(110, 'Water Boom Peunaga Pasi', 'Wisata Buatan', 'Aceh Barat', 'Gampong Peunaga Pasi, Kec. Meureubo, Kab. Aceh Barat'),
(111, 'wisata tugu Teuku umar', 'Wisata Budaya', 'Aceh Barat', 'Gampong Ujong Kalak, Kec. Johan Pahlawan, Meulaboh, Kab. Aceh Barat'),
(112, 'Wisata Pantai Geudebang', 'Wisata Alam', 'Aceh Barat', 'Gampong Suak Geudebang, Kec. Samatiga, Kab. Aceh Barat'),
(113, 'wisata sejarah makam pocut baren', 'Wisata Budaya', 'Aceh Barat', 'Kemukiman Tungkop, Kec. Sungai Mas, Kab. Aceh Barat'),
(114, 'Wisata Adventure dan Air Terjun Pungki', 'Wisata Alam', 'Aceh Barat', 'Kec. Sungai Mas, Kab. Aceh Barat'),
(115, 'Air Terjun Kuta Malaka', 'Wisata Alam', 'Aceh Besar', 'Gampong Luthu Dayah Krueng, Kec. Kuta Malaka, Kab. Aceh Besar'),
(116, 'Air Terjun peucari', 'Wisata Alam', 'Aceh Besar', 'Gampong Bueng, Kec. Kota Jantho, Kab. Aceh Besar'),
(117, 'Air terjun Peukan biluy', 'Wisata Alam', 'Aceh Besar', 'Desa Bilui / Lamsod, Kec. Darul Kamal, Kab. Aceh Besar'),
(118, 'Bukit siron', 'Wisata Alam', 'Aceh Besar', 'Gampong Siron Krueng / Bak Sukon, Kec. Kuta Cot Glie, Kab. Aceh Besar'),
(119, 'Air Terjun Suhom', 'Wisata Alam', 'Aceh Besar', 'Desa Krueng Kala, Kecamatan Lhoong, Kab. Aceh Besar'),
(120, 'Cagar budaya Iskandar muda', 'Wisata Budaya', 'Aceh Besar', 'Desa Beurandeh, Kec. Mesjid Raya, Kab. Aceh Besar'),
(121, 'Waduk Brayen', 'Wisata Buatan', 'Aceh Besar', 'Kec. Leupung, Kab. Aceh Besar'),
(122, 'Pantai Pulau kapuk', 'Wisata Alam', 'Aceh Besar', 'Desa Mon Ikeun, Kec. Lhoknga, Kab. Aceh Besar'),
(123, 'Pantai Babah Kuala', 'Wisata Alam', 'Aceh Besar', 'Gampong Moen Ikuen (Dusun Rada), Kec. Lhoknga, Kab. Aceh Besar'),
(124, 'Pantai Pasir Putih Lhok Mee', 'Wisata Alam', 'Aceh Besar', 'Desa Lamreh, Kec. Mesjid Raya, Kab. Aceh Besar'),
(125, 'Puncak bukit Soeharto', 'Wisata Alam', 'Aceh Besar', 'Desa Lamreh, Kec. Mesjid Raya, Kab. Aceh Besar'),
(126, 'Tebing pulod', 'Wisata Alam', 'Aceh Besar', 'Gampong Pulot, Kec. Leupung, Kab. Aceh Besar'),
(127, 'Air Terjun pudeng', 'Wisata Alam', 'Aceh Besar', 'Desa Pudeng (Kaki Bukit Glee Bruek), Kec. Lhoong, Kab. Aceh Besar'),
(128, 'Taman wisata burung dara', 'Wisata Buatan', 'Aceh Besar', 'Desa Reukih Dayah, Kec. Indrapuri, Kab. Aceh Besar'),
(129, 'Objek wisata Indrapatra', 'Wisata Budaya', 'Aceh Besar', 'Desa Ladong, Kec. Masjid Raya, dekat Pantai Ujong Batee, Jalan Krueng Jaya'),
(130, 'Beungga Geothermal Hot Pool, Tangse', 'Wisata Alam', 'Pidie', 'Kemukiman/Kawasan Beungga, Kec. Tangse, Kab. Pidie'),
(131, 'Pantai Mantak Tari', 'Wisata Alam', 'Pidie', 'Kec. Simpang Tiga, Kab. Pidie'),
(132, 'Batee Iliek', 'Wisata Alam', 'Bireuen', 'Gampong Batee Iliek, Kec. Samalanga, Kab. Bireuen'),
(133, 'pantai Lipah Rayeuk', 'Wisata Alam', 'Bireuen', 'Desa Lipah Rayeuk, Kec. Jeumpa, Kab. Bireuen'),
(134, 'Waterboom Halimon Dua', 'Wisata Buatan', 'Bireuen', 'Paloh Seulimeng, Kec. Jeumpa, Kab. Bireuen'),
(135, 'Waduk Bate kureng', 'Wisata Buatan', 'Bireuen', 'Kawasan Bendungan Neulob / Batee Kureng, Kec. Peulimbang / Peudada, Kab. Bireuen'),
(136, 'Makam Tgk Chik Awe Geutah', 'Wisata Budaya', 'Bireuen', 'Desa Awe Geutah, Kec. Peusangan Siblah Krueng, Kab. Bireuen'),
(137, 'Air Terjun 7 Bidadari', 'Wisata Alam', 'Aceh Utara', 'Desa Pulo Meuria, Kec. Geureudong Pase, Kab. Aceh Utara'),
(138, 'Krueng Sawang', 'Wisata Alam', 'Aceh Utara', 'Kec. Sawang (Sawang Kuta Batee / Babah Krueng), Kab. Aceh Utara'),
(139, 'Museum Islam Samudera Pasai', 'Wisata Budaya', 'Aceh Utara', 'Desa Beuringin, Kec. Samudera, Kab. Aceh Utara'),
(140, 'Pemandian krueng lhok jok', 'Wisata Alam', 'Aceh Utara', 'Kec. Sawang, Kab. Aceh Utara'),
(141, 'Taman Makam Pahlawan Cut Meutia', 'Wisata Budaya', 'Aceh Utara', 'Kawasan hulu sungai/hutan Kec. Pirak Timur, Kab. Aceh Utara'),
(142, 'air terjun blang kolam', 'Wisata Alam', 'Aceh Utara', 'Desa Panton Rayeuk Satu / Sidomulyo, Kec. Kuta Makmur, Kab. Aceh Utara'),
(143, 'Wisata Gunung Salak', 'Wisata Alam', 'Aceh Utara', 'Km 31, Kec. Nisam Antara, Kab. Aceh Utara');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `destinasi_wisata`
--
ALTER TABLE `destinasi_wisata`
  ADD PRIMARY KEY (`id_destinasi`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `destinasi_wisata`
--
ALTER TABLE `destinasi_wisata`
  MODIFY `id_destinasi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=144;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

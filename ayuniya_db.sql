-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 18 Des 2026 pada 04.19
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ayuniya_db`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `goals`
--

CREATE TABLE `goals` (
  `id_goal` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `deadline` datetime DEFAULT NULL,
  `status` enum('pending','completed') NOT NULL DEFAULT 'pending',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `goals`
--

INSERT INTO `goals` (`id_goal`, `user_id`, `title`, `description`, `deadline`, `status`, `created_at`) VALUES
(1, 1, 'uui', '8uhj', '2026-12-01 20:29:00', 'completed', '2026-12-01 20:29:23');

-- --------------------------------------------------------

--
-- Struktur dari tabel `journals`
--

CREATE TABLE `journals` (
  `id_journal` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `title` varchar(200) NOT NULL,
  `content` text NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `journals`
--

INSERT INTO `journals` (`id_journal`, `user_id`, `title`, `content`, `created_at`, `updated_at`) VALUES
(1, 1, 'nhunh', 'uhu', '2026-12-01 20:29:00', '2026-12-01 20:29:00');

-- --------------------------------------------------------

--
-- Struktur dari tabel `moods`
--

CREATE TABLE `moods` (
  `id_mood` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `mood` varchar(20) NOT NULL,
  `note` text DEFAULT NULL,
  `mood_date` date NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `moods`
--

INSERT INTO `moods` (`id_mood`, `user_id`, `mood`, `note`, `mood_date`, `created_at`) VALUES
(1, 1, 'good', 'hihuuu', '2026-12-01', '2026-12-01 20:28:24');

-- --------------------------------------------------------

--
-- Struktur dari tabel `songs`
--

CREATE TABLE `songs` (
  `id_song` int(10) UNSIGNED NOT NULL,
  `title` varchar(200) NOT NULL,
  `artist` varchar(150) NOT NULL,
  `spotify_embed_url` varchar(500) DEFAULT NULL,
  `mood_category` varchar(20) NOT NULL,
  `vibe_category` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `songs`
--

INSERT INTO `songs` (`id_song`, `title`, `artist`, `spotify_embed_url`, `mood_category`, `vibe_category`) VALUES
(1, 'Espresso', 'Sabrina Carpenter', 'https://open.spotify.com/track/2HRqTpkrJO5ggZyyK6NPWz?si=0a2aef1f81524066', 'happy', 'energetic'),
(2, 'APT.', 'ROSÉ & Bruno Mars', 'https://open.spotify.com/album/2IYQwwgxgOIn7t3iF6ufFD?si=uRPzi3c6T7OHXYeNWhFe9A', 'happy', 'energetic'),
(3, 'Golden', 'HUNTR/X', 'https://open.spotify.com/track/1CPZ5BxNNd0n0nF4Orb9JS?si=83297949f83241dd', 'happy', 'energetic'),
(4, 'Please Please Please', 'Sabrina Carpenter', 'https://open.spotify.com/track/5N3hjp1WNayUPZrA8kJmJP?si=5c7d0145a5db4ead', 'happy', 'energetic'),
(5, 'Taste', 'Sabrina Carpenter', 'https://open.spotify.com/track/5G2f63n7IPVPPjfNIGih7Q?si=e96d172264354c91', 'happy', 'energetic'),
(6, 'Good Luck, Babe!', 'Chappell Roan', 'https://open.spotify.com/track/0WbMK4wrZ1wFSty9F7FCgu?si=94f90299b1024f15', 'happy', 'energetic'),
(7, 'Pink Pony Club', 'Chappell Roan', 'https://open.spotify.com/track/1k2pQc5i348DCHwbn5KTdc?si=46f081d3a28842a4', 'happy', 'energetic'),
(8, 'HOT TO GO!', 'Chappell Roan', 'https://open.spotify.com/track/4xdBrk0nFZaP54vvZj0yx7?si=4666271c44f347e0', 'happy', 'energetic'),
(9, 'Texas Hold \'Em', 'Beyoncé', 'https://open.spotify.com/track/0Z7nGFVCLfixWctgePsRk9?si=8b22317ffcd6431a', 'happy', 'energetic'),
(10, 'Houdini', 'Dua Lipa', 'https://open.spotify.com/track/6D8y7Bck8h11byRY88Pt2z?si=f4d6ab6a48564208', 'happy', 'energetic'),
(11, 'Dance The Night', 'Dua Lipa', 'https://open.spotify.com/track/11C4y2Yz1XbHmaQwO06s9f?si=ac5941954bba4552', 'happy', 'energetic'),
(12, 'Levitating', 'Dua Lipa', 'https://open.spotify.com/track/39LLxExYz6ewLAcYrzQQyP?si=a30b9f8a5a2e47a7', 'happy', 'energetic'),
(13, 'Cruel Summer', 'Taylor Swift', 'https://open.spotify.com/track/1BxfuPKGuaTgP7aM0Bbdwr?si=f2c7edcb93414c21', 'happy', 'energetic'),
(14, 'Shake It Off', 'Taylor Swift', 'https://open.spotify.com/track/0cqRj7pUJDkTCEsJkx8snD?si=25179098b88f4e79', 'happy', 'energetic'),
(15, 'Blinding Lights', 'The Weeknd', 'https://open.spotify.com/track/0VjIjW4GlUZAMYd2vXMi3b?si=0547936ae2b74726', 'happy', 'energetic'),
(16, 'Uptown Funk', 'Mark Ronson & Bruno Mars', 'https://open.spotify.com/track/1oP75mIKhxUPbdYadfKAts?si=f2d08fcdb6294bca', 'happy', 'energetic'),
(17, 'Dynamite', 'BTS', 'https://open.spotify.com/track/72IwoG8tqvIWV10IHjpNNA?si=741ce78d1c3a49e7', 'happy', 'energetic'),
(18, 'Butter', 'BTS', 'https://open.spotify.com/track/1mWdTewIgB3gtBM3TOSFhB?si=ba71864e68074d65', 'happy', 'energetic'),
(19, 'Super Shy', 'NewJeans', 'https://open.spotify.com/track/5sdQOyqq2IDhvmx2lHOpwd?si=0abec0a5756c4be5', 'happy', 'energetic'),
(20, 'Goyang Dumang', 'Cita Citata', 'https://open.spotify.com/track/0brp2WknmgZUNmnJ8hmj8Y?si=d08db916a7104415', 'happy', 'energetic'),
(21, 'Merakit', 'Yura Yunita', 'https://open.spotify.com/track/4hJmkoLth8wWuI9NqoTPKz?si=acb1d383061041b9', 'happy', 'energetic'),
(22, 'Melompat Lebih Tinggi', 'Sheila On 7', 'https://open.spotify.com/track/7Hun5YHQ5TEe9j97cU5XPg?si=f7a58af237534365', 'happy', 'energetic'),
(23, 'Manchild', 'Sabrina Carpenter', 'https://open.spotify.com/track/42UBPzRMh5yyz0EDPr6fr1?si=483b98377c7f4506', 'happy', 'chill'),
(24, 'Bersenja Gurau', 'Raim Laode', 'https://open.spotify.com/track/4DrJqdZgPBHoMNVG5iOLlG?si=5237b6f9e858412f', 'happy', 'chill'),
(25, 'As It Was', 'Harry Styles', 'https://open.spotify.com/embed/track/ID_LAGU', 'happy', 'chill'),
(26, 'Komang', 'Raim Laode', 'https://open.spotify.com/track/3zltzCUqDOxeYQvx3OQiIX?si=4098f99948d444bb', 'happy', 'chill'),
(27, 'Mama', 'Jonas Blue, William Singe', 'https://open.spotify.com/track/7jEyX4bqaCSdMN4D4JNnVj?si=2a9f1622cf464b60', 'happy', 'chill'),
(28, 'Nanti Kita Seperti Ini', 'Batas Senja', 'https://open.spotify.com/track/2NjbJR8y083mOV59255QSe?si=90bff0b0bc964645', 'happy', 'chill'),
(29, 'Perahu Kertas', 'Maudy Ayunda', 'https://open.spotify.com/track/0eFl0s1v88DTqsXFJWFTmO?si=799e38724d0349be', 'happy', 'chill'),
(30, 'Positions', 'Ariana Grande', 'https://open.spotify.com/track/35mvY5S1H3J2QZyna3TFe0?si=0561de46a8e94464', 'happy', 'chill'),
(31, 'Standing Next to You', 'Jung Kook', 'https://open.spotify.com/track/2KslE17cAJNHTsI2MI0jb2?si=72bb495d75374354', 'happy', 'chill'),
(32, 'Indak Ka Diganti Ganti', 'Rayola', 'https://open.spotify.com/track/7sFL3dHgUx5zTCgFC0sFVH?si=acf06c6f38af442f', 'happy', 'chill'),
(33, 'Cangguang', 'Kintani', 'https://open.spotify.com/track/2mTGv5BuFIMpXw4hUVuLTt?si=6f50b8d71e4f402d', 'happy', 'chill'),
(34, 'Sugar', 'Maroon 5', 'https://open.spotify.com/track/5d6Mjuu2uCGRPYpFjGpCX5?si=2d5284ca8ce84047', 'happy', 'chill'),
(35, 'Laskar Pelangi', 'Nidji', 'https://open.spotify.com/track/75kGIfzjjDwK5X7qoh2PE5?si=f50f27fc04894101', 'happy', 'chill'),
(36, 'Cake By The Ocean', 'DNCE', 'https://open.spotify.com/embed/track/ID_LAGU', 'happy', 'chill'),
(37, 'Zona Nyaman', 'Fourtwnty', 'https://open.spotify.com/track/4lfAvFv8roumWVKXhHF8uN?si=372cb0f4a6f34c20', 'happy', 'chill'),
(38, 'Cinta Luar Biasa', 'Andmesh', 'https://open.spotify.com/track/2gxlS2XgSldS0MnCqitbHO?si=d76c2c26a1a84f98', 'happy', 'chill'),
(39, 'Sampai Akhir', 'Judika, Dumas', 'https://open.spotify.com/track/1apPmtDyQfYTtsMdfziIdN?si=8f957092e0d94ca8', 'happy', 'chill'),
(40, 'What a Wonderful World', 'Louis Armstrong', 'https://open.spotify.com/track/29U7stRjqHU6rMiS8BfaI9?si=08fd94a0a06e407f', 'happy', 'healing'),
(41, 'At My Worst', 'Pink Sweat$', 'https://open.spotify.com/track/0ri0Han4IRJhzvERHOZTMr?si=a6fbbe875f2f4345', 'happy', 'healing'),
(42, 'Count on Me', 'Bruno Mars', 'https://open.spotify.com/track/5QBOGAX4SDVHA21nNo1yUL?si=5d2164531b7848fd', 'happy', 'healing'),
(43, 'One Last Time', 'Ariana Grande', 'https://open.spotify.com/track/7xoUc6faLbCqZO6fQEYprd?si=440e67393f654d7a', 'happy', 'healing'),
(44, 'I\'m Yours', 'Jason Mraz', 'https://open.spotify.com/track/5qgf03WNjVRNZOCMvfvbCs?si=cb0ae39362c24859', 'happy', 'healing'),
(45, 'Don\'t Worry, Be Happy', 'Bobby McFerrin', 'https://open.spotify.com/track/4hObp5bmIJ3PP3cKA9K9GY?si=c265a176c10b4c15', 'happy', 'healing'),
(46, 'Summer', 'Joe Hisaishi', 'https://open.spotify.com/track/5ZXftinY2hIwD0eZ7ovnAp?si=953859517de84543', 'happy', 'focus'),
(47, 'Merry-Go-Round of Life', 'Joe Hisaishi', 'https://open.spotify.com/track/1CHswVnHopmeIly3bTSnmF?si=af91e3d7138b44f2', 'happy', 'focus'),
(48, 'I\'ll Be There', 'Jin', 'https://open.spotify.com/track/48ZIrgOwD74LvIf3EvLTt9?si=4ed354fa55d947c3', 'happy', 'focus'),
(49, 'Sunday Morning', 'Maroon 5', 'https://open.spotify.com/track/5qII2n90lVdPDcgXEEVHNy?si=2f7f4b91f37e4fd0', 'happy', 'focus'),
(50, 'Float On', 'Modest Mouse', 'https://open.spotify.com/track/2lwwrWVKdf3LR9lbbhnr6R?si=5c2061198fa74c65', 'happy', 'focus'),
(51, 'Die With A Smile', 'Lady Gaga & Bruno Mars', 'https://open.spotify.com/track/2plbrEY59IikOBgBGLjaoe?si=81539c6759ba434f', 'good', 'chill'),
(52, 'BIRDS OF A FEATHER', 'Billie Eilish', 'https://open.spotify.com/track/6dOtVTDdiauQNBQEDOtlAB?si=5137d21b664e41b5', 'good', 'chill'),
(53, 'Hati-Hati di Jalan', 'Tulus', 'https://open.spotify.com/track/2hHeGD57S0BcopfVcmehdl?si=add630ff9b0d46d6', 'good', 'chill'),
(54, 'Monokrom', 'Tulus', 'https://open.spotify.com/track/4GfK1qOF3uBWidbPlTCQRL?si=352d9a2c6818418e', 'good', 'chill'),
(55, 'Sewindu', 'Tulus', 'https://open.spotify.com/track/0nXXgjpcisM0bheuDZHAub?si=2658d34393b940b5', 'good', 'chill'),
(56, 'Lover', 'Taylor Swift', 'https://open.spotify.com/track/1dGr1c8CrMLDpV6mPbImSI?si=731677649e3d4ed6', 'good', 'chill'),
(57, 'Enchanted', 'Taylor Swift', 'https://open.spotify.com/track/04S1pkp1VaIqjg8zZqknR5?si=413ecfd5d136404e', 'good', 'chill'),
(58, 'Perfect', 'Ed Sheeran', 'https://open.spotify.com/track/0tgVpDi06FyKpA1z0VMD4v?si=a65ed8f8b851485e', 'good', 'chill'),
(59, 'Thinking Out Loud', 'Ed Sheeran', 'https://open.spotify.com/track/34gCuhDGsG4bRPIf9bb02f?si=2992b60fc0254107', 'good', 'chill'),
(60, 'Golden Hour', 'JVKE', 'https://open.spotify.com/track/4yNk9iz9WVJikRFle3XEvn?si=e5979ac4f9874b67', 'good', 'chill'),
(61, 'Best Part', 'Daniel Caesar & H.E.R.', 'https://open.spotify.com/track/1Q7EgiMOuwDcB0PJC6AzON?si=3859b6c1fef1467d', 'good', 'chill'),
(62, 'Good Days', 'SZA', 'https://open.spotify.com/track/4PMqSO5qyjpvzhlLI5GnID?si=1e82b6b7036d4811', 'good', 'chill'),
(63, 'Beautiful Things', 'Benson Boone', 'https://open.spotify.com/track/6tNQ70jh4OwmPGpYy6R2o9?si=6a8729b4739a42e5', 'good', 'chill'),
(64, 'Sweater Weather', 'The Neighbourhood', 'https://open.spotify.com/track/2QjOHCTQ1Jl3zawyYOpxh6?si=9c25a628df0742f3', 'good', 'chill'),
(65, 'Electric Love', 'BØRNS', 'https://open.spotify.com/track/2GiJYvgVaD2HtM8GqD9EgQ?si=9da5e72640f040da', 'good', 'chill'),
(66, 'Adore You', 'Harry Styles', 'https://open.spotify.com/track/3jjujdWJ72nww5eGnfs2E7?si=1370ad73f9814203', 'good', 'chill'),
(67, 'Golden', 'Harry Styles', 'https://open.spotify.com/track/45S5WTQEGOB1VHr1Q4FuPl?si=624d5ed349e14515', 'good', 'chill'),
(68, 'Kisah Sempurna', 'Mahalini', 'https://open.spotify.com/track/6qolkjGnFjsui0h0bosp9p?si=75b76c34aaa14cf7', 'good', 'chill'),
(69, 'Lantas', 'Juicy Luicy', 'https://open.spotify.com/track/1ZPVEo8RfmrEz8YAD5n6rW?si=fd61a99e146e408b', 'good', 'chill'),
(70, 'Banana Pancakes', 'Jack Johnson', 'https://open.spotify.com/track/0BgbobvykXxEvxo2HhCuvM?si=40af517669a44964', 'good', 'chill'),
(71, 'Shape of You', 'Ed Sheeran', 'https://open.spotify.com/track/7qiZfU4dY1lWllzX7mPBI3?si=a05b13ef8a384e19', 'good', 'energetic'),
(72, 'Stay', 'The Kid LAROI & Justin Bieber', 'https://open.spotify.com/track/5HCyWlXZPP0y6Gqq8TgA20?si=a90dac3ce80e4518', 'good', 'energetic'),
(73, 'Good as Hell', 'Lizzo', 'https://open.spotify.com/track/6KgBpzTuTRPebChN0VTyzV?si=6b287838ce94471e', 'good', 'energetic'),
(74, 'Sparks Fly', 'Taylor Swift', 'https://open.spotify.com/track/46NGAvL695VnbcSeTmQWmM?si=5f95d796e3af4cfb', 'good', 'energetic'),
(75, 'Love Story', 'Taylor Swift', 'https://open.spotify.com/track/1D4PL9B8gOg78jiHg3FvBb?si=e4f10335d74a4c51', 'good', 'energetic'),
(76, 'Shut Up and Dance', 'WALK THE MOON', 'https://open.spotify.com/track/4kbj5MwxO1bq9wjT5g9HaA?si=7b234bd66a1444ff', 'good', 'energetic'),
(77, 'On Top of the World', 'Imagine Dragons', 'https://open.spotify.com/track/213x4gsFDm04hSqIUkg88w?si=86effd21a13d48b1', 'good', 'energetic'),
(78, 'Best Day of My Life', 'American Authors', 'https://open.spotify.com/track/5Hroj5K7vLpIG4FNCRIjbP?si=da8e5106241c4ce0', 'good', 'energetic'),
(79, 'Kiss Me More', 'Doja Cat & SZA', 'https://open.spotify.com/track/3DarAbFujv6eYNliUTyqtz?si=befe1a63841549b3', 'good', 'energetic'),
(80, 'Peaches', 'Justin Bieber', 'https://open.spotify.com/track/4iJyoBOLtHqaGxP12qzhQI?si=2eb2b56ecfbf48a6', 'good', 'energetic'),
(81, 'Lagi Syantik', 'Siti Badriah', 'https://open.spotify.com/track/2t65pJQA9BpPXehQLkOydo?si=b414599906924872', 'good', 'energetic'),
(82, 'Meraih Bintang', 'Via Vallen', 'https://open.spotify.com/track/2mrR1hg9kId9agwSyW6vjc?si=767ee762b1f24fe1', 'good', 'energetic'),
(83, 'Rehat', 'Kunto Aji', 'https://open.spotify.com/track/7mjO4RbTZIb1SfE8G673Lm?si=79de194ca2f34beb', 'good', 'healing'),
(84, 'Through the Night', 'IU', 'https://open.spotify.com/track/3P3UA61WRQqwCXaoFOTENd?si=635d5bffee9748b7', 'good', 'healing'),
(85, 'Dandelions', 'Ruth B.', 'https://open.spotify.com/track/2eAvDnpXP5W0cVtiI0PUxV?si=ed8f20d88f0a4156', 'good', 'healing'),
(86, 'Tetap Dalam Jiwa', 'Isyana Sarasvati', 'https://open.spotify.com/track/3CL92yaLkx1lxJxDNiPrFI?si=aa74c0534aa94b9d', 'good', 'healing'),
(87, 'Secukupnya', 'Hindia', 'https://open.spotify.com/track/5drW6PGRxkE6MxttzVLNk5?si=b6cf72ec89cc4486', 'good', 'healing'),
(88, 'Bertaut', 'Nadin Amizah', 'https://open.spotify.com/track/630DpnzdfjdVqv2yLfPbAX?si=60c855d228634ee9', 'good', 'healing'),
(89, 'Gala Bunga Matahari', 'Sal Priadi', 'https://open.spotify.com/track/5eBk8ZXcd0pb0AO4a5PpOg?si=c2f77a971bc14a4b', 'good', 'healing'),
(90, 'Kita Usahakan Rumah Itu', 'Sal Priadi', 'https://open.spotify.com/track/1x9jnpPOAMSrr7DuIG5jMl?si=42f1422bd6b34aa1', 'good', 'healing'),
(91, 'Usai Di Sini', 'Raisa', 'https://open.spotify.com/track/6i5sIqE4lglanzlXXl8gCj?si=f7cb760e920a4aea', 'good', 'healing'),
(92, 'Palette', 'IU', 'https://open.spotify.com/track/3y7ByLZ05tluscOTRgEJ9Y?si=abed876347dc449f', 'good', 'focus'),
(93, 'Dreams', 'Fleetwood Mac', 'https://open.spotify.com/track/0ofHAoxe9vBkTCp2UQIavz?si=c1ca599f2df943ca', 'good', 'focus'),
(94, 'Sofia', 'Clairo', 'https://open.spotify.com/track/1zHUEIQ6yzaWBzhNCV1SGW?si=09c739f9bc514be5', 'good', 'focus'),
(95, 'Bubble Gum', 'Clairo', 'https://open.spotify.com/track/3zksbXteOCeSusJ5Xltr3t?si=724cc4012b874df5', 'good', 'focus'),
(96, 'Blueming', 'IU', 'https://open.spotify.com/track/4Dr2hJ3EnVh2Aaot6fRwDO?si=ba195e4590c44717', 'good', 'focus'),
(97, 'Doin\' Time', 'Lana Del Rey', 'https://open.spotify.com/track/0Oqc0kKFsQ6MhFOLBNZIGX?si=4a0b45aa6b8142b1', 'good', 'focus'),
(98, 'Heat Waves', 'Glass Animals', 'https://open.spotify.com/track/3USxtqRwSYz57Ewm6wWRMp?si=b531ed4296f448e3', 'good', 'focus'),
(99, 'Sunflower', 'Post Malone & Swae Lee', 'https://open.spotify.com/track/3KkXRkHbMCARz0aVfEt68P?si=00e3fdb2b5ea46fd', 'good', 'focus'),
(100, 'To the Bone', 'Pamungkas', 'https://open.spotify.com/track/5pvlSx0s2w3nKuyfrFnYBZ?si=878716037ccf4f21', 'good', 'focus'),
(101, 'Sailor Song', 'Gigi Perez', 'https://open.spotify.com/track/2262bWmqomIaJXwCRHr13j?si=50be9171d8db4c13', 'okay', 'chill'),
(102, 'Ordinary', 'Alex Warren', 'https://open.spotify.com/track/6qqrTXSdwiJaq8SO0X2lSe?si=dd7fad04527f4f2f', 'okay', 'chill'),
(103, 'Apocalypse', 'Cigarettes After Sex', 'https://open.spotify.com/track/1oAwsWBovWRIp7qLMGPIet?si=6318ef4e805e476a', 'okay', 'chill'),
(104, 'Sunsetz', 'Cigarettes After Sex', 'https://open.spotify.com/track/0yuAWlxq59xT3agQ965OxE?si=a4fb4a2acb694838', 'okay', 'chill'),
(105, 'K.', 'Cigarettes After Sex', 'https://open.spotify.com/track/2xGjfbXZnI8uQDhukoQURQ?si=acf0d300c4924962', 'okay', 'chill'),
(106, 'Redbone', 'Childish Gambino', 'https://open.spotify.com/track/3vQ4T78TTMOjQXGfXVKQJo?si=ab664312bcd6490b', 'okay', 'chill'),
(107, 'Yellow', 'Coldplay', 'https://open.spotify.com/track/3AJwUDP919kvQ9QcozQPxg?si=1e0b71a33cfc4cb6', 'okay', 'chill'),
(108, 'Riptide', 'Vance Joy', 'https://open.spotify.com/track/7yq4Qj7cqayVTp3FF9CWbm?si=c78cce704b7c44bc', 'okay', 'chill'),
(109, 'Ho Hey', 'The Lumineers', 'https://open.spotify.com/track/0DwClY2t9YAWHBROMIgrXb?si=f824294c3afa4a4c', 'okay', 'chill'),
(110, 'Put Your Records On', 'Corinne Bailey Rae', 'https://open.spotify.com/track/2nGFzvICaeEWjIrBrL2RAx?si=8bcc8b6524674cce', 'okay', 'chill'),
(111, 'Coffee', 'Beabadoobee', 'https://open.spotify.com/track/429NtPmr12aypzFH3FkN9l?si=bd859e1ed19e4256', 'okay', 'chill'),
(112, 'Glue Song', 'Beabadoobee', 'https://open.spotify.com/track/3iBgrkexCzVuPy4O9vx7Mf?si=2e400a46aa6d4a89', 'okay', 'chill'),
(113, 'Better Together', 'Jack Johnson', 'https://open.spotify.com/track/2iXdwVdzA0KrI2Q0iZNJbX?si=80d7a382fc4343c6', 'okay', 'chill'),
(114, 'Pink + White', 'Frank Ocean', 'https://open.spotify.com/track/3xKsf9qdS1CyvXSMEid6g8?si=be005d209f794519', 'okay', 'chill'),
(115, 'Ivy', 'Frank Ocean', 'https://open.spotify.com/track/2ZWlPOoWh0626oTaHrnl2a?si=3d3f8cf354b249d7', 'okay', 'chill'),
(116, 'Is It The End?', 'Reality Club', 'https://open.spotify.com/track/2ktoK3iAhuVDuMEleoFo0L?si=3309c4c12bba44dd', 'okay', 'chill'),
(117, 'Telenovia', 'Reality Club', 'https://open.spotify.com/track/67YVZ8XKist6XE3Usm0cZt?si=414edcb2234444ac', 'okay', 'chill'),
(118, 'Fana Merah Jambu', 'Fourtwnty', 'https://open.spotify.com/track/67YVZ8XKist6XE3Usm0cZt?si=d4c3ee5da7464e0c', 'okay', 'chill'),
(119, 'Sweet Disposition', 'The Temper Trap', 'https://open.spotify.com/track/1jUkHIMc7UaJQuzWe5Iop2?si=4f59b22fcbe64064', 'okay', 'chill'),
(120, 'Loving Is Easy', 'Rex Orange County', 'https://open.spotify.com/track/7ASFZh1D0DPZro7UXUKGmd?si=e6fc5f0fb0bb4616', 'okay', 'chill'),
(121, 'Nina', 'Feast', 'https://open.spotify.com/track/1zFaLYA10ImwEejge3F5nm?si=ad606677a308431d', 'okay', 'focus'),
(122, 'Space Song', 'Beach House', 'https://open.spotify.com/track/1ujxjsoNvh4XgS2fUNwkZ2?si=6b9a177fe57b4bda', 'okay', 'focus'),
(123, 'Myth', 'Beach House', 'https://open.spotify.com/track/2vAts2sr7wl8NJwd8qmUEo?si=edb83029bb594da9', 'okay', 'focus'),
(124, 'Nights', 'Frank Ocean', 'https://open.spotify.com/track/7eqoqGkKwgOaWNNHx90uEZ?si=7536c37dc9b54ab3', 'okay', 'focus'),
(125, 'Weightless', 'Marconi Union', 'https://open.spotify.com/track/6kkwzB6hXLIONkEk9JciA6?si=165fbfaf89b34a80', 'okay', 'focus'),
(126, 'Experience', 'Ludovico Einaudi', 'https://open.spotify.com/track/6pUz6IbeA9jsgpbn2WD1BJ?si=730f1b0abc394cc8', 'okay', 'focus'),
(127, 'Nuvole Bianche', 'Ludovico Einaudi', 'https://open.spotify.com/track/3weNRklVDqb4Rr5MhKBR3D?si=002771fea1b94a06', 'okay', 'focus'),
(128, 'River Flows in You', 'Yiruma', 'https://open.spotify.com/track/2agBDIr9MYDUducQPC1sFU?si=f8b61b8d47c0497f', 'okay', 'focus'),
(129, 'Comptine d\'un autre été', 'Yann Tiersen', 'https://open.spotify.com/track/14rZjW3RioG7WesZhYESso?si=def0cdccdd674288', 'okay', 'focus'),
(130, 'Clair de Lune', 'Claude Debussy', 'https://open.spotify.com/track/3lKLk6xMszNAXH4YyWIiX9?si=c4f03cb89ce8433b', 'okay', 'focus'),
(131, 'Gymnopédie No. 1', 'Erik Satie', 'https://open.spotify.com/track/5NGtFXVpXSvwunEIGeviY3?si=da8572c36d344f15', 'okay', 'focus'),
(132, 'Cornfield Chase', 'Hans Zimmer', 'https://open.spotify.com/track/6pWgRkpqVfxnj3WuIcJ7WP?si=e76693deaaae410a', 'okay', 'focus'),
(133, 'Time', 'Hans Zimmer', 'https://open.spotify.com/track/6ZFbXIJkuI1dVNWvzJzown?si=1827cf7413274386', 'okay', 'focus'),
(134, 'Tadow', 'Masego & FKJ', 'https://open.spotify.com/track/6FMMd1fixOMmhplCevpjL7?si=a21f4b618d744379', 'okay', 'focus'),
(135, 'Una Mattina', 'Ludovico Einaudi', 'https://open.spotify.com/track/0Dkibk70FDp6t7eOZNemNQ?si=8cfa90d0291f405e', 'okay', 'focus'),
(136, 'Primavera', 'Ludovico Einaudi', 'https://open.spotify.com/track/1GstcZ4ooGDwEFlB9a66H6?si=bffe0b4eb2664dad', 'okay', 'focus'),
(137, 'Arrival of the Birds', 'The Cinematic Orchestra', 'https://open.spotify.com/track/0Gr2XQOIMaaUH86iOrWGur?si=497a5384888047d8', 'okay', 'focus'),
(138, 'Divenire', 'Ludovico Einaudi', 'https://open.spotify.com/track/6KpO4neDXxGdiEgsivZieY?si=617005327fa84838', 'okay', 'focus'),
(139, 'Membasuh', 'Hindia', 'https://open.spotify.com/track/3CBxVM0zGj41BQtE6m7gwb?si=156a2608a4444932', 'okay', 'healing'),
(140, 'Everything u are', 'Hindia', 'https://open.spotify.com/track/5WOSNVChcadlsCRiqXE45K?si=b3c5bbc1bb834acf', 'okay', 'healing'),
(141, 'Sampai Jadi Debu', 'Banda Neira', 'https://open.spotify.com/track/4B3DEANIvod8552CbwftCG?si=c4f2367c2f2c4ac8', 'okay', 'healing'),
(142, 'Yang Patah Tumbuh Yang Hilang Berganti', 'Banda Neira', 'https://open.spotify.com/track/0hzIdk9dIvDablVS6UW7Vi?si=b884129218ba4295', 'okay', 'healing'),
(143, 'Seperti Tulang', 'Nadin Amizah', 'https://open.spotify.com/track/5JkqtXOEny6plNCmLilBal?si=fc6871e5be584d3d', 'okay', 'healing'),
(144, 'Lintasan Waktu', 'Danilla', 'https://open.spotify.com/track/34D3pIIUBuVmY5NWQUo5GJ?si=049095cbc2e44608', 'okay', 'healing'),
(145, 'Mangu', 'Fourtwnty', 'https://open.spotify.com/track/0wULafSHeHYZFu54R9ZFRJ?si=184af3c88a5149e3', 'okay', 'healing'),
(146, 'Untitled', 'Maliq & D\'Essentials', 'https://open.spotify.com/track/1i9iliTpiPLizleapSg37I?si=99a076a678e1429d', 'okay', 'healing'),
(147, 'Me and My Boyfriend', 'Mocca', 'https://open.spotify.com/track/35ZTWBiyETWHbsb2iYEMRa?si=8dc0153af80a40d7', 'okay', 'energetic'),
(148, 'Mr. Blue Sky', 'Electric Light Orchestra', 'https://open.spotify.com/track/2RlgNHKcydI9sayD2Df2xp?si=9bd73069e1af40e2', 'okay', 'energetic'),
(149, 'Walking on a Dream', 'Empire of the Sun', 'https://open.spotify.com/track/5r5cp9IpziiIsR6b93vcnQ?si=e1917d448cd440ad', 'okay', 'energetic'),
(150, '1901', 'Phoenix', 'https://open.spotify.com/track/68hYdj3GepWm2R202KhJT7?si=6c1884ac4ba4415d', 'okay', 'energetic'),
(151, 'Satu Bulan', 'Bernadya', 'https://open.spotify.com/track/7zOVh5fGpEwSbZd0g9z80B?si=aa681865e35447d7', 'sad', 'healing'),
(152, 'Untungnya, Hidup Harus Tetap Berjalan', 'Bernadya', 'https://open.spotify.com/track/2gcMYiZzzmzoF8PPAfL3IO?si=36b84271c6794c6e', 'sad', 'healing'),
(153, 'Terlalu Lama Sendiri', 'Kunto Aji', 'https://open.spotify.com/track/2BYjHJxyEgy5Bu8wFgeSAg?si=094259ccfc4e40cf', 'sad', 'healing'),
(154, 'Sialan', 'Juicy Luicy & Adrian Khalif', 'https://open.spotify.com/track/2aDgJHhAbABvdW9NszrAPQ?si=72e9a2e5e313402e', 'sad', 'healing'),
(155, 'Sisa Rasa', 'Mahalini', 'https://open.spotify.com/track/0R6KCq5TLJB3gi2ragMrXZ?si=b5d729e115f24709', 'sad', 'healing'),
(156, 'Hanya Rindu', 'Andmesh', 'https://open.spotify.com/track/0qGWdzIbvxO1QsUiwfAoNz?si=9fa2425bd7744596', 'sad', 'healing'),
(157, 'Rayuan Perempuan Gila', 'Nadin Amizah', 'https://open.spotify.com/track/1nYdkPCbHdYi4w7s2L6SHA?si=ab16b93a228e4188', 'sad', 'healing'),
(158, 'Sorai', 'Nadin Amizah', 'https://open.spotify.com/track/3ymuBMTviroWLuf1jMsMVf?si=ea1ae83ffbfd4f1f', 'sad', 'healing'),
(159, 'Ruang Sendiri', 'Tulus', 'https://open.spotify.com/track/3xTRHJwjjTP9dBP9aWbCi1?si=e531da0998c14b07', 'sad', 'healing'),
(160, 'Celengan Rindu', 'Fiersa Besari', 'https://open.spotify.com/track/1PX64DOBmmCHGM1YG3hLiW?si=82de92c1c7354e3a', 'sad', 'healing'),
(161, 'Garis Terdepan', 'Fiersa Besari', 'https://open.spotify.com/track/6JNoIVtIVFTKTwEMk5uHGh?si=a25d32e428634f85', 'sad', 'healing'),
(162, 'All Too Well', 'Taylor Swift', 'https://open.spotify.com/track/3nsfB1vus2qaloUdcBZvDu?si=adc7c99fc435445f', 'sad', 'healing'),
(163, 'Back to December', 'Taylor Swift', 'https://open.spotify.com/track/5l6GqSxplqnZbLg0LTPQeG?si=c1acf7340ea24b2f', 'sad', 'healing'),
(164, 'cardigan', 'Taylor Swift', 'https://open.spotify.com/track/4R2kfaDFhslZEMJqAFNpdd?si=92e32ab760b5433b', 'sad', 'healing'),
(165, 'champagne problems', 'Taylor Swift', 'https://open.spotify.com/track/0sY6ZUTh4yoctD8VIXz339?si=e3787dc354a94124', 'sad', 'healing'),
(166, 'august', 'Taylor Swift', 'https://open.spotify.com/track/3hUxzQpSfdDqwM3ZTFQY0K?si=7ba890a6e41143bc', 'sad', 'healing'),
(167, 'drivers license', 'Olivia Rodrigo', 'https://open.spotify.com/track/5wANPM4fQCJwkGd4rN57mH?si=7ba2fc1f884d40d0', 'sad', 'healing'),
(168, 'vampire', 'Olivia Rodrigo', 'https://open.spotify.com/track/1kuGVB7EU95pJObxwvfwKS?si=d463cfbd8ff24dc9', 'sad', 'healing'),
(169, 'traitor', 'Olivia Rodrigo', 'https://open.spotify.com/track/5CZ40GBx1sQ9agT82CLQCT?si=714bc6d3191f40e0', 'sad', 'healing'),
(170, 'happier', 'Olivia Rodrigo', 'https://open.spotify.com/track/2tGvwE8GcFKwNdAXMnlbfl?si=cc648437199b4691', 'sad', 'healing'),
(171, 'Someone You Loved', 'Lewis Capaldi', 'https://open.spotify.com/track/7qEHsqek33rTcFNT9PFqLf?si=251fca2fb0484b30', 'sad', 'healing'),
(172, 'Someone Like You', 'Adele', 'https://open.spotify.com/track/3bNv3VuUOKgrf5hu3YcuRo?si=2e0209f5ecce4a9d', 'sad', 'healing'),
(173, 'Easy On Me', 'Adele', '', 'sad', 'healing'),
(174, 'Hello', 'Adele', 'https://open.spotify.com/track/0gplL1WMoJ6iYaPgMCL0gX?si=1ba58843b8734eac', 'sad', 'healing'),
(175, 'Too Good at Goodbyes', 'Sam Smith', 'https://open.spotify.com/track/1mXVgsBdtIVeCLJnSnmtdV?si=7ced44c759af4482', 'sad', 'healing'),
(176, 'Glimpse of Us', 'Joji', 'https://open.spotify.com/track/3aBGKDiAAvH2H7HLOyQ4US?si=1b8c677ef60d41f2', 'sad', 'healing'),
(177, 'when the party\'s over', 'Billie Eilish', 'https://open.spotify.com/track/43zdsphuZLzwA9k4DJhU0I?si=dd0a519fa50f4f89', 'sad', 'chill'),
(178, 'lovely', 'Billie Eilish & Khalid', 'https://open.spotify.com/track/7b4eqsDeLUzSrGth8uB2D1?si=9f334c95ca734cdc', 'sad', 'chill'),
(179, 'Everything I Wanted', 'Billie Eilish', 'https://open.spotify.com/track/3ZCTVFBt2Brf31RLEnCkWJ?si=0cc35291979b4d20', 'sad', 'chill'),
(180, 'Before You Go', 'Lewis Capaldi', 'https://open.spotify.com/track/2gMXnyrvIjhVBUZwvLZDMP?si=eb115f8a19004eae', 'sad', 'chill'),
(181, 'Photograph', 'Ed Sheeran', 'https://open.spotify.com/track/1HNkqx9Ahdgi1Ixy2xkKkL?si=c6b111033f9b4f83', 'sad', 'chill'),
(182, 'Slow Dancing in the Dark', 'Joji', 'https://open.spotify.com/track/6rY5FAWxCdAGllYEOZMbjW?si=7beed2b186844a11', 'sad', 'chill'),
(183, 'Here With Me', 'd4vd', 'https://open.spotify.com/track/0NLm9bQG7ikL5k9x9TtYT7?si=2680374bc31f4eeb', 'sad', 'chill'),
(184, 'Romantic Homicide', 'd4vd', 'https://open.spotify.com/track/1xK59OXxi2TAAAbmZK0kBL?si=cc61174d060e48f0', 'sad', 'chill'),
(185, 'Heather', 'Conan Gray', 'https://open.spotify.com/track/4xqrdfXkTW4T0RauPLv3WA?si=e64d55f9aaf84b1c', 'sad', 'chill'),
(186, 'Memories', 'Conan Gray', 'https://open.spotify.com/track/5UXJzLFdBn6u9FJTCnoHrH?si=6e0183b74434471b', 'sad', 'chill'),
(187, 'Summertime Sadness', 'Lana Del Rey', 'https://open.spotify.com/track/3BJe4B8zGnqEdQPMvfVjuS?si=4b95ef21045744dc', 'sad', 'chill'),
(188, 'Young and Beautiful', 'Lana Del Rey', 'https://open.spotify.com/track/2nMeu6UenVvwUktBCpLMK9?si=141ec9de28dd4058', 'sad', 'chill'),
(189, 'I Wanna Be Yours', 'Arctic Monkeys', 'https://open.spotify.com/track/5XeFesFbtLpXzIVDNQP22n?si=1bc476a2bc2644ec', 'sad', 'chill'),
(190, 'Get You', 'Daniel Caesar & Kali Uchis', 'https://open.spotify.com/track/2uP6t2J5MEwhr9rDkAAzwh?si=a7d752d79f2444ad', 'sad', 'chill'),
(191, 'Stay With Me', 'Sam Smith', 'https://open.spotify.com/track/5Nm9ERjJZ5oyfXZTECKmRt?si=e831d2131c3b4429', 'sad', 'chill'),
(192, 'deja vu', 'Olivia Rodrigo', 'https://open.spotify.com/track/6HU7h9RYOaPRFeh0R3UeAr?si=163960ea580c48cc', 'sad', 'chill'),
(193, 'Nocturne Op. 9 No. 2', 'Frédéric Chopin', 'https://open.spotify.com/track/61YM5SkqqeUjIBL7It56cs?si=76cce7ea51764d1a', 'sad', 'focus'),
(194, 'Moonlight Sonata', 'Ludwig van Beethoven', 'https://open.spotify.com/track/1j2M5ekufbxpzGYzuorgKt?si=a8368ecd38964fa9', 'sad', 'focus'),
(195, 'Gnossienne No. 1', 'Erik Satie', 'https://open.spotify.com/track/4820SC1xnUaabzzYQTDkP2?si=099adbcbb0a74cbd', 'sad', 'focus'),
(196, 'Spiegel im Spiegel', 'Arvo Pärt', 'https://open.spotify.com/track/7zHd9LxIZB8WKosSWN9Umj?si=67ffad93a5fd4486', 'sad', 'focus'),
(197, 'The Heart Asks Pleasure First', 'Michael Nyman', 'https://open.spotify.com/track/4RW7EZi7SHSLRwvn1Q8Mqj?si=2e596bd294e044f7', 'sad', 'focus'),
(198, 'Dancing On My Own', 'Robyn', 'https://open.spotify.com/track/6aqNCrRA7vs7v6QvRpI50t?si=9de2190890a246f1', 'sad', 'energetic'),
(199, 'Since U Been Gone', 'Kelly Clarkson', 'https://open.spotify.com/track/6JY1IdkZGeIcPegKxjSKeb?si=6e7a7fc5b1af4281', 'sad', 'energetic'),
(200, 'Misery Business', 'Paramore', 'https://open.spotify.com/track/3l9CW99AHtExIRV4hW2N5m?si=b13ee7f6c636409a', 'sad', 'energetic'),
(201, 'Rekayasa Cinta', 'Endang Wijayanti', 'https://open.spotify.com/track/0RMJyP4ScrYFBEhtNkX9mu?si=3bd665063de047e8', 'sad', 'energetic'),
(202, 'Evakuasi', 'Hindia', 'https://open.spotify.com/track/1bcIiU5FWRa2IYBqx0bk67?si=48c51e6d014e46f7', 'stressed', 'healing'),
(203, 'Rumah ke Rumah', 'Hindia', 'https://open.spotify.com/track/2wAiFWjRupWmnDkQcu91MF?si=676264d490f64b34', 'stressed', 'healing'),
(204, 'Besok Mungkin Kita Sampai', 'Hindia', 'https://open.spotify.com/track/08OPqLv99g8avzmxQepmiw?si=4cce5a3443844cc7', 'stressed', 'healing'),
(205, 'Demons', 'Imagine Dragons', 'https://open.spotify.com/track/5qaEfEh1AtSdrdrByCP7qR?si=03c484b62c7a4448', 'stressed', 'healing'),
(206, 'Heavy', 'Linkin Park & Kiiara', 'https://open.spotify.com/track/1ShRHPAiiIrh0arZbSFmx1?si=d53e2126f2f84a8c', 'stressed', 'healing'),
(207, 'Here Comes the Sun', 'The Beatles', 'https://open.spotify.com/track/6dGnYIeXmHdcikdzNNDMm2?si=40aa5d21b0134fea', 'stressed', 'healing'),
(208, 'Three Little Birds', 'Bob Marley', 'https://open.spotify.com/track/7vggqxNKwd6xdRoYS0pQtM?si=b73954a87b624782', 'stressed', 'healing'),
(209, 'Anxiety', 'Julia Michaels & Selena Gomez', 'https://open.spotify.com/track/1musbempyJAw5gfSKZHXP9?si=c923ee3539db4ca5', 'stressed', 'healing'),
(210, 'Sephia', 'Sheila On 7', 'https://open.spotify.com/track/5gkTGkjFB5wAd3mSBEcQPY?si=9cde4b8dc6814e21', 'stressed', 'healing'),
(211, 'Pamit', 'Tulus', 'https://open.spotify.com/track/3B4VP6swG49n3scg2aMfA6?si=24dfc23eca234baa', 'stressed', 'healing'),
(212, 'Fix You', 'Coldplay', 'https://open.spotify.com/track/7LVHVU3tWfcxj5aiPFEW4Q?si=86489bbf12a24ac1', 'stressed', 'healing'),
(213, 'Breathe Me', 'Sia', 'https://open.spotify.com/track/7jqzZyJJLrpkRFYGpkqSK6?si=a3fad704434441d9', 'stressed', 'healing'),
(214, 'Let It Be', 'The Beatles', 'https://open.spotify.com/track/7iN1s7xHE4ifF5povM6A48?si=747b28f70e8e41d6', 'stressed', 'healing'),
(215, 'Lean on Me', 'Bill Withers', 'https://open.spotify.com/track/5zCJvrT3C7cIfHsR5iG95l?si=06e8bba88e814544', 'stressed', 'healing'),
(216, 'Pelukku untuk Pelikmu', 'Fiersa Besari', 'https://open.spotify.com/track/5sgRYOTpFZRROlndD460KI?si=a08770a5d8a34a59', 'stressed', 'healing'),
(217, 'Untuk Perempuan yang Sedang dalam Pelukan', 'Payung Teduh', 'https://open.spotify.com/track/42ieuRE6r1tSyxDYnLFLWz?si=0920060d25524215', 'stressed', 'healing'),
(218, 'Weightless', 'Marconi Union', 'https://open.spotify.com/track/6kkwzB6hXLIONkEk9JciA6?si=46f2b65c548645f4', 'stressed', 'focus'),
(219, 'Heathens', 'Twenty One Pilots', 'https://open.spotify.com/track/6i0V12jOa3mr6uu4WYhUBr?si=836d2f6228cc4567', 'stressed', 'focus'),
(220, 'Resonance', 'HOME', 'https://open.spotify.com/track/2NHkwSwm6C6eAX3z6xm7Uy?si=81dd551e179b4e63', 'stressed', 'focus'),
(221, 'Intro', 'The xx', 'https://open.spotify.com/track/2usrT8QIbIk9y0NEtQwS4j?si=57ed81a66b624e0a', 'stressed', 'focus'),
(222, 'Teardrop', 'Massive Attack', 'https://open.spotify.com/track/67Hna13dNDkZvBpTXRIaOJ?si=02aa627e28074e61', 'stressed', 'focus'),
(223, 'Sunset Lover', 'Petit Biscuit', 'https://open.spotify.com/track/0hNduWmlWmEmuwEFcYvRu1?si=0b359e4b711d48ba', 'stressed', 'focus'),
(224, 'Open Eye Signal', 'Jon Hopkins', 'https://open.spotify.com/track/0c9MTfnssGoNXUgmsaE5XU?si=6a01cf7d70674469', 'stressed', 'focus'),
(225, 'Porcelain', 'Moby', 'https://open.spotify.com/track/6EXi6ZqTITKGtVBKqbphjL?si=241161e759814399', 'stressed', 'focus'),
(226, 'Avril 14th', 'Aphex Twin', 'https://open.spotify.com/track/1uaGSDFsLdReQgg8p7Obwh?si=192c9c9fb77c46e8', 'stressed', 'focus'),
(227, 'Re: Stacks', 'Bon Iver', 'https://open.spotify.com/track/20AC70RUlVz6A6dCcQ5tRS?si=fee9b003ad414ac0', 'stressed', 'focus'),
(228, 'Holocene', 'Bon Iver', 'https://open.spotify.com/track/35KiiILklye1JRRctaLUb4?si=c7491c2033e147c2', 'stressed', 'focus'),
(229, 'On the Nature of Daylight', 'Max Richter', 'https://open.spotify.com/track/56oReVXIfUO9xkX7pHmEU0?si=1427eb406fc14fb7', 'stressed', 'focus'),
(230, 'Terbelah Jadi Dua', 'Gloria Jessica, Ade Govinda', 'https://open.spotify.com/track/3aM3bFzA2dCtej0U3h4WKH?si=1c581dfd88cc46ad', 'stressed', 'chill'),
(231, 'breathin', 'Ariana Grande', 'https://open.spotify.com/track/4OafepJy2teCjYJbvFE60J?si=3cdacf8848aa4572', 'stressed', 'chill'),
(232, 'Stressed Out', 'Twenty One Pilots', 'https://open.spotify.com/track/3CRDbSIZ4r5MsZ0YwxuEkn?si=89e8dd9223e6488b', 'stressed', 'chill'),
(233, 'Ride', 'Twenty One Pilots', 'https://open.spotify.com/track/2Z8WuEywRWYTKe1NybPQEW?si=d45336d066234197', 'stressed', 'chill'),
(234, 'Lovely Day', 'Bill Withers', 'https://open.spotify.com/track/0bRXwKfigvpKZUurwqAlEh?si=ca383016af544d88', 'stressed', 'chill'),
(235, 'Ocean Eyes', 'Billie Eilish', 'https://open.spotify.com/track/2uIX8YMNjGMD7441kqyyNU?si=51d2d65288cc45f7', 'stressed', 'chill'),
(236, 'Lost', 'Frank Ocean', 'https://open.spotify.com/track/3GZD6HmiNUhxXYf8Gch723?si=662deaae63e5456c', 'stressed', 'chill'),
(237, 'Derita', 'Revo Ramon', 'https://open.spotify.com/track/5CKVbSBOotfurFcWZO1nbm?si=093ea31f899e4107', 'stressed', 'chill'),
(238, 'Say You Won\'t Let Go', 'James Arthur', 'https://open.spotify.com/track/5uCax9HTNlzGybIStD3vDh?si=6fa206214c924ee1', 'stressed', 'chill'),
(239, 'Let Her Go', 'Passenger', 'https://open.spotify.com/track/1nHKI4L5pWrN5CUvW07nHP?si=fcff46637a6344ef', 'stressed', 'chill'),
(240, 'The A Team', 'Ed Sheeran', 'https://open.spotify.com/track/1VdZ0vKfR5jneCmWIUAMxK?si=9aacfdd3cd73418f', 'stressed', 'chill'),
(241, 'Jalan Pulang', 'Yura Yunita', 'https://open.spotify.com/track/1ado6H8nwj0izGVinobwuP?si=69baab135ba0477d', 'stressed', 'chill'),
(242, 'Lose Yourself', 'Eminem', 'https://open.spotify.com/track/5Z01UMMf7V1o0MzF86s6WJ?si=8d20a589dba74839', 'stressed', 'energetic'),
(243, 'Not Afraid', 'Eminem', 'https://open.spotify.com/track/7Ie9W94M7OjPoZVV216Xus?si=9ae8750d016d4e02', 'stressed', 'energetic'),
(244, 'Till I Collapse', 'Eminem', 'https://open.spotify.com/track/4xkOaSrkexMciUUogZKVTS?si=020e347410f64f4a', 'stressed', 'energetic'),
(245, 'Stronger', 'Kelly Clarkson', 'https://open.spotify.com/track/1nInOsHbtotAmEOQhtvnzP?si=8577356fc59e4f90', 'stressed', 'energetic'),
(246, 'Laskar Pelangi', 'Nidji', 'https://open.spotify.com/track/0ejpHFKbEqTcNQ4OMBawrP?si=e2a9e4b0c9274fe3', 'stressed', 'energetic'),
(247, 'Beraksi', 'Kotak', 'https://open.spotify.com/track/1x1zmEE1YLQLSlXkZr4dzv?si=b5377e6906964086', 'stressed', 'energetic'),
(248, 'Suara Kemenangan', 'Cokelat', 'https://open.spotify.com/track/2oTIZxRzqUyfdBuiPPp2LR?si=4faf96d9a3594df4', 'stressed', 'energetic'),
(249, 'Bongkar', 'Swami', ' https://open.spotify.com/track/10Ayaoo1seNMwAkpVZHBw0?si=2423d79851e54421', 'stressed', 'energetic'),
(250, 'Bendera', 'Cokelat', 'https://open.spotify.com/track/0BsTURzR1eWY6GXAKSqyVW?si=c75dc2778ee84921', 'stressed', 'energetic'),
(251, 'Jiwa yang Bersedih', 'Ghea Indrawari', 'https://open.spotify.com/track/6XsFgTG4dY768oIB4Dmeu0?si=3d9cde4db28046b5', 'stressed', 'energetic'),
(252, 'merry Christmast, Please Don\'t Call', 'Bleachers', 'https://open.spotify.com/intl-id/track/0UOG0zUn7t8m8QcxfzR7AH?si=81452f6e47ce47d9', 'sad', 'chill');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id_user` int(10) UNSIGNED NOT NULL,
  `nama` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `profile_picture` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id_user`, `nama`, `email`, `password`, `profile_picture`, `created_at`) VALUES
(1, 'anisa', '1403ayukhairunnisa@gmail.com', '$2y$10$2ff3r0.xARQc8/59EMbsoOCD/4t.37InPWeDKVMoFvDyQ/VPziwUS', 'assets/uploads/profile/446d6fa688e53cf73f0d693dd11cb29d.jpg', '2026-11-19 11:21:00');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `goals`
--
ALTER TABLE `goals`
  ADD PRIMARY KEY (`id_goal`),
  ADD KEY `goals_user_fk` (`user_id`);

--
-- Indeks untuk tabel `journals`
--
ALTER TABLE `journals`
  ADD PRIMARY KEY (`id_journal`),
  ADD KEY `journals_user_fk` (`user_id`);

--
-- Indeks untuk tabel `moods`
--
ALTER TABLE `moods`
  ADD PRIMARY KEY (`id_mood`),
  ADD UNIQUE KEY `one_mood_per_day` (`user_id`,`mood_date`);

--
-- Indeks untuk tabel `songs`
--
ALTER TABLE `songs`
  ADD PRIMARY KEY (`id_song`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `goals`
--
ALTER TABLE `goals`
  MODIFY `id_goal` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `journals`
--
ALTER TABLE `journals`
  MODIFY `id_journal` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `moods`
--
ALTER TABLE `moods`
  MODIFY `id_mood` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `songs`
--
ALTER TABLE `songs`
  MODIFY `id_song` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=253;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id_user` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `goals`
--
ALTER TABLE `goals`
  ADD CONSTRAINT `goals_user_fk` FOREIGN KEY (`user_id`) REFERENCES `users` (`id_user`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `journals`
--
ALTER TABLE `journals`
  ADD CONSTRAINT `journals_user_fk` FOREIGN KEY (`user_id`) REFERENCES `users` (`id_user`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `moods`
--
ALTER TABLE `moods`
  ADD CONSTRAINT `moods_user_fk` FOREIGN KEY (`user_id`) REFERENCES `users` (`id_user`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

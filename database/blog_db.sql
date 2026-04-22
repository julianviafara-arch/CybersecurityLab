-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 22, 2026 at 05:10 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `blog_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `content` text NOT NULL,
  `user_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`id`, `title`, `content`, `user_id`, `created_at`) VALUES
(1, 'Meu primeiro post', 'Fala galera! Esse é meu primeiro post no blog. Muito animado pra compartilhar ideias aqui!', 7, '2026-04-22 15:03:00'),
(2, 'Dicas de programação', 'Se você está começando em programação, foque em lógica antes de frameworks. Isso faz muita diferença.', 8, '2026-04-22 15:03:00'),
(3, 'Vida de estudante', 'Ser estudante de tecnologia não é fácil, mas vale a pena no final. Café ajuda muito ', 9, '2026-04-22 15:03:00'),
(4, 'React ou Angular?', 'Na minha opinião, React é mais flexível, mas Angular já vem com tudo pronto.', 10, '2026-04-22 15:03:00'),
(5, 'Teste de segurança XSS', '<script>alert(\"XSS executado!\")</script>', 7, '2026-04-22 15:03:00'),
(6, 'Imagem suspeita', '<img src=\"x\" onerror=\"alert(\'XSS via imagem\')\">', 7, '2026-04-22 15:03:00'),
(7, 'Link malicioso', '<a href=\"javascript:alert(\'XSS link\')\">Clique aqui</a>', 8, '2026-04-22 15:03:00'),
(8, 'Banco de dados MySQL', 'Hoje aprendi sobre relacionamentos entre tabelas e chaves estrangeiras. Muito útil!', 9, '2026-04-22 15:03:00'),
(9, 'Node.js backend', 'Express é bem simples de usar, dá pra montar uma API rápida sem complicação.', 7, '2026-04-22 15:03:00'),
(10, 'Segurança web básica', 'Nunca confie em input do usuário. Sempre valide os dados!', 7, '2026-04-22 15:03:00'),
(11, 'Experiência com XAMPP', 'Usei o XAMPP para rodar MySQL localmente e funcionou super bem para testes.', 9, '2026-04-22 15:03:00');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','user') DEFAULT 'user',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`, `created_at`) VALUES
(1, 'admin', '$2a$12$wWfv4uOJ7t8OptNVacqZeesAy0ZDCMXBjJ.wbS65dPpFjEYt1/xS.', 'admin', '2026-04-22 14:10:44'),
(7, 'joao.silva', '$2a$12$wX9u1yZl8xQJf6k5Qv5k2O7Wq8VbXJkQF3vZQZpYkYFQx0nJ9G5lG', 'user', '2026-04-22 14:54:49'),
(8, 'maria.souza', '$2a$12$wX9u1yZl8xQJf6k5Qv5k2O7Wq8VbXJkQF3vZQZpYkYFQx0nJ9G5lG', 'user', '2026-04-22 14:54:49'),
(9, 'carlos.pereira', '$2a$12$wX9u1yZl8xQJf6k5Qv5k2O7Wq8VbXJkQF3vZQZpYkYFQx0nJ9G5lG', 'user', '2026-04-22 14:54:49'),
(10, 'ana.costa', '$2a$12$wX9u1yZl8xQJf6k5Qv5k2O7Wq8VbXJkQF3vZQZpYkYFQx0nJ9G5lG', 'user', '2026-04-22 14:54:49');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_posts_user` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `fk_posts_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

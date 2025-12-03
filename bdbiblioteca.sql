CREATE DATABASE IF NOT EXISTS `bdbiblioteca`
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_uca1400_ai_ci;

USE `bdbiblioteca`;

CREATE TABLE IF NOT EXISTS `usuarios` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `nome` VARCHAR(100) NOT NULL,
  `cpf` VARCHAR(11) NOT NULL,
  `email` VARCHAR(100) NOT NULL,
  `senha` VARCHAR(255) NOT NULL,                   
  `data_nascimento` DATE DEFAULT NULL,
  `celular` VARCHAR(20) DEFAULT NULL,
  `curso` VARCHAR(100) DEFAULT NULL,
  `perfil` ENUM('Aluno','Admin','Visitante') DEFAULT 'Visitante',
  `criado_em` DATETIME DEFAULT CURRENT_TIMESTAMP(),
  `atualizado_em` DATETIME DEFAULT CURRENT_TIMESTAMP() ON UPDATE CURRENT_TIMESTAMP(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `cpf` (`cpf`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `livros` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `titulo` VARCHAR(150) NOT NULL,
  `autor` VARCHAR(100) NOT NULL,
  `genero` VARCHAR(100) NOT NULL,
  `editora` VARCHAR(100) DEFAULT NULL,
  `ano_publicacao` SMALLINT(6) DEFAULT NULL,
  `isbn` VARCHAR(20) NOT NULL,
  `idioma` VARCHAR(50) DEFAULT 'Português',
  `formato` ENUM('Físico','E-book','Audiobook') DEFAULT 'Físico',
  `caminho_capa` VARCHAR(255) DEFAULT NULL,
  `sinopse` TEXT DEFAULT NULL,
  `ativo` TINYINT(1) DEFAULT 1,
  `criado_em` DATETIME DEFAULT CURRENT_TIMESTAMP(),
  `atualizado_em` DATETIME DEFAULT CURRENT_TIMESTAMP() ON UPDATE CURRENT_TIMESTAMP(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `isbn` (`isbn`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `avaliacoes` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `usuario_id` INT(11) NOT NULL,
  `livro_id` INT(11) NOT NULL,
  `nota` INT(11) NOT NULL CHECK (`nota` >= 0 AND `nota` <= 10),
  `comentario` TEXT DEFAULT NULL,
  `data_avaliacao` DATE NOT NULL DEFAULT CURDATE(),
  PRIMARY KEY (`id`),
  KEY `usuario_id` (`usuario_id`),
  KEY `livro_id` (`livro_id`),
  CONSTRAINT fk_avaliacoes_usuario FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  CONSTRAINT fk_avaliacoes_livro FOREIGN KEY (`livro_id`) REFERENCES `livros` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `favoritos` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `usuario_id` INT(11) NOT NULL,
  `livro_id` INT(11) NOT NULL,
  `data_favoritado` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP(),
  PRIMARY KEY (`id`),
  KEY `usuario_id` (`usuario_id`),
  KEY `livro_id` (`livro_id`),
  CONSTRAINT fk_favoritos_usuario FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE,
  CONSTRAINT fk_favoritos_livro FOREIGN KEY (`livro_id`) REFERENCES `livros` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `reservas` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `usuario_id` INT(11) NOT NULL,
  `data_reserva` DATE NOT NULL DEFAULT CURDATE(),
  `data_devolucao` DATE NOT NULL,                  
  `status_reserva` ENUM('Emprestado','Devolvido','Atrasado') DEFAULT 'Emprestado',
  PRIMARY KEY (`id`),
  KEY `usuario_id` (`usuario_id`),
  CONSTRAINT fk_reservas_usuario FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `reserva_itens` (
  `id` INT(11) NOT NULL AUTO_INCREMENT,
  `reserva_id` INT(11) NOT NULL,
  `livro_id` INT(11) NOT NULL,
  `data_prevista` DATE NOT NULL,
  `data_devolvido` DATE DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `reserva_id` (`reserva_id`),
  KEY `livro_id` (`livro_id`),
  CONSTRAINT fk_reservaitens_reserva FOREIGN KEY (`reserva_id`) REFERENCES `reservas` (`id`) ON DELETE CASCADE,
  CONSTRAINT fk_reservaitens_livro FOREIGN KEY (`livro_id`) REFERENCES `livros` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO usuarios
(id, nome, cpf, email, senha, data_nascimento, celular, curso, perfil, criado_em)
VALUES
(1, 'Isabella Leite dos Santos', '12345678901', 'isabella.leite562@gmail.com', 'isa123', '2009-02-09', '(11) 99999-9998', 'Técnico em Desenvolvimento de Sistemas', 'Aluno', '2025-12-01'),
(2, 'Giovanna Santana da Silva', '01987654321', 'gigisantanasilva@gmail.com', 'gi0909', '2008-02-07', '(11) 95335-0971', NULL, 'Aluno', '2025-12-01'),
(3, 'Ana Martins', '55544433322', 'ana@mail.com', '123456', '2001-05-21', '(11) 98888-7777', 'Redes', 'Aluno', '2025-12-01');

INSERT INTO favoritos
(usuario_id, livro_id, data_favoritado)
VALUES
(1, 1, '2025-12-02'),
(1, 3, '2025-12-02'),
(3, 2, '2025-12-02');

INSERT INTO avaliacoes
(usuario_id, livro_id, nota, comentario, data_avaliacao)
VALUES
(1, 2, 9, 'Muito bom, direto ao ponto.', '2025-12-02'),
(2, 1, 10, 'História incrível, amei!', '2025-12-02'),
(3, 3, 8, 'Clássico brasileiro que nunca decepciona.', '2025-12-02');

INSERT INTO livros
(titulo, autor, genero, editora, ano_publicacao, isbn, idioma, formato, caminho_capa, sinopse, ativo, criado_em)
VALUES
('O Hobbit', 'J.R.R. Tolkien', 'Fantasia', 'HarperCollins', 1937, '9780000000001', 'Português', 'Físico', NULL, 'Um hobbit parte em uma aventura inesperada.', 1, '2025-12-01'),
('Clean Code', 'Robert C. Martin', 'Tecnologia', 'Prentice Hall', 2008, '9780132350884', 'Português', 'Físico', NULL, 'Práticas para escrever código limpo.', 1, '2025-12-01'),
('Dom Casmurro', 'Machado de Assis', 'Romance', 'Globo', 1899, '9788520920002', 'Português', 'Físico', NULL, 'A clássica história de Bentinho e Capitu.', 1, '2025-12-01');

INSERT INTO reservas
(usuario_id, data_reserva, data_devolucao, status_reserva)
VALUES
(1, '2025-12-01', '2025-12-15', 'Emprestado'),
(2, '2025-12-02', '2025-12-16', 'Emprestado'),
(3, '2025-12-03', '2025-12-17', 'Emprestado');

INSERT INTO reserva_itens
(reserva_id, livro_id, data_prevista, data_devolvido)
VALUES
(1, 2, '2025-12-15', NULL),
(2, 1, '2025-12-16', NULL),
(3, 3, '2025-12-17', NULL);


SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

CREATE SCHEMA IF NOT EXISTS `mydb` DEFAULT CHARACTER SET utf8 ;
USE `mydb` ;


CREATE TABLE IF NOT EXISTS `mydb`.`Cliente` (
  `id_Cliente` INT NOT NULL AUTO_INCREMENT,
  `CPF_cliente` VARCHAR(11) NOT NULL,
  `Nome` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`id_Cliente`),
  UNIQUE INDEX `CPF_cliente_UNIQUE` (`CPF_cliente` ASC) VISIBLE)
ENGINE = InnoDB;


CREATE TABLE IF NOT EXISTS `mydb`.`Endereco` (
  `idEndereco` INT NOT NULL AUTO_INCREMENT,
  `UF` VARCHAR(2) NOT NULL,
  `Cidade` VARCHAR(45) NOT NULL,
  `Logradouro` VARCHAR(45) NOT NULL,
  `fk_id_Cliente` INT NOT NULL,
  PRIMARY KEY (`idEndereco`),
  INDEX `fk_Endereco_Cliente1_idx` (`fk_id_Cliente` ASC) VISIBLE,
  UNIQUE INDEX `uk_endereco` (`fk_id_Cliente` ASC, `Logradouro` ASC, `Cidade` ASC, `UF` ASC) VISIBLE,
  CONSTRAINT `fk_Endereco_Cliente1`
    FOREIGN KEY (`fk_id_Cliente`)
    REFERENCES `mydb`.`Cliente` (`id_Cliente`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


CREATE TABLE IF NOT EXISTS `mydb`.`venda` (
  `id_venda` INT NOT NULL AUTO_INCREMENT,
  `Data_hora` DATETIME NOT NULL,
  `Valor_total` DECIMAL(10,2) NOT NULL,
  `Forma_pagamento` VARCHAR(45) NOT NULL,
  `fk_id_Cliente` INT NOT NULL,
  PRIMARY KEY (`id_venda`),
  INDEX `fk_venda_Cliente_idx` (`fk_id_Cliente` ASC) VISIBLE,
  UNIQUE INDEX `uk_venda` (`fk_id_Cliente` ASC, `Data_hora` ASC) VISIBLE,
  CONSTRAINT `fk_venda_Cliente`
    FOREIGN KEY (`fk_id_Cliente`)
    REFERENCES `mydb`.`Cliente` (`id_Cliente`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


CREATE TABLE IF NOT EXISTS `mydb`.`Produto` (
  `id_produto` INT NOT NULL AUTO_INCREMENT,
  `Nome_Produto` VARCHAR(45) NOT NULL,
  `QTD_Estoque_inicial` INT NOT NULL,
  `QTD_estoque_atual` INT NOT NULL,
  `Preco_venda` DECIMAL(10,2) NOT NULL,
  `Custo` DECIMAL(10,2) NOT NULL,
  UNIQUE INDEX `Nome_Produto_UNIQUE` (`Nome_Produto` ASC) VISIBLE,
  PRIMARY KEY (`id_produto`))
ENGINE = InnoDB;


CREATE TABLE IF NOT EXISTS `mydb`.`Item_acervo` (
  `id_Item_acervo` INT NOT NULL AUTO_INCREMENT,
  `Nome_item` VARCHAR(45) NOT NULL,
  `Disponibilidade` TINYINT NOT NULL,
  `Estado_conservacao` VARCHAR(45) NOT NULL,
  `Tipo` VARCHAR(45) NOT NULL,
  `Valor` DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (`id_Item_acervo`),
  UNIQUE INDEX `Nome_item_UNIQUE` (`Nome_item` ASC) VISIBLE)
ENGINE = InnoDB;


CREATE TABLE IF NOT EXISTS `mydb`.`Console` (
  `id_Console` INT NOT NULL AUTO_INCREMENT,
  `Num_serie` VARCHAR(45) NOT NULL,
  `Marca` VARCHAR(45) NOT NULL,
  `Status_funcionamento` TINYINT(2) NULL,
  `fk_id_Item_acervo` INT NOT NULL,
  PRIMARY KEY (`id_Console`),
  UNIQUE INDEX `fk_id_Item_acervo_UNIQUE` (`fk_id_Item_acervo` ASC) VISIBLE,
  CONSTRAINT `fk_Console_Item_acervo1`
    FOREIGN KEY (`fk_id_Item_acervo`)
    REFERENCES `mydb`.`Item_acervo` (`id_Item_acervo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


CREATE TABLE IF NOT EXISTS `mydb`.`Sessao` (
  `id_sessao` INT NOT NULL AUTO_INCREMENT,
  `Hora_inicio` TIME NOT NULL,
  `Hora_fim` TIME NOT NULL,
  `Valor_Hora` DECIMAL(10,2) NOT NULL,
  `fk_id_venda` INT NOT NULL,
  `fk_id_Console` INT NOT NULL,
  PRIMARY KEY (`id_sessao`),
  INDEX `fk_Sessao_venda1_idx` (`fk_id_venda` ASC) VISIBLE,
  INDEX `fk_Sessao_Console1_idx` (`fk_id_Console` ASC) VISIBLE,
  UNIQUE INDEX `uk_sessao` (`fk_id_venda` ASC, `Hora_inicio` ASC) VISIBLE,
  CONSTRAINT `fk_Sessao_venda1`
    FOREIGN KEY (`fk_id_venda`)
    REFERENCES `mydb`.`venda` (`id_venda`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Sessao_Console1`
    FOREIGN KEY (`fk_id_Console`)
    REFERENCES `mydb`.`Console` (`id_Console`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


CREATE TABLE IF NOT EXISTS `mydb`.`Funcionario` (
  `id_Funcionario` INT NOT NULL AUTO_INCREMENT,
  `CPF_Funcionario` VARCHAR(11) NOT NULL,
  `Nome_Funcionario` VARCHAR(45) NOT NULL,
  `Departamento` VARCHAR(45) NOT NULL,
  `Cargo` VARCHAR(45) NOT NULL,
  `Salario` DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (`id_Funcionario`),
  UNIQUE INDEX `CPF_Funcionario_UNIQUE` (`CPF_Funcionario` ASC) VISIBLE)
ENGINE = InnoDB;


CREATE TABLE IF NOT EXISTS `mydb`.`Manutencao` (
  `id_manutencao` INT NOT NULL AUTO_INCREMENT,
  `fk_id_Item_acervo` INT NOT NULL,
  `Data_hora` DATETIME NOT NULL,
  `Descricao_problema` VARCHAR(450) NOT NULL,
  `Custo` DECIMAL(10,2) NOT NULL,
  `fk_id_Funcionario` INT NOT NULL,
  PRIMARY KEY (`id_manutencao`),
  INDEX `fk_Manutencao_Funcionario1_idx` (`fk_id_Funcionario` ASC) VISIBLE,
  UNIQUE INDEX `uk_manutencao` (`fk_id_Item_acervo` ASC, `Data_hora` ASC) VISIBLE,
  INDEX `fk_Manutencao_Item_acervo1_idx` (`fk_id_Item_acervo` ASC) VISIBLE,
  CONSTRAINT `fk_Manutencao_Item_acervo1`
    FOREIGN KEY (`fk_id_Item_acervo`)
    REFERENCES `mydb`.`Item_acervo` (`id_Item_acervo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Manutencao_Funcionario1`
    FOREIGN KEY (`fk_id_Funcionario`)
    REFERENCES `mydb`.`Funcionario` (`id_Funcionario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


CREATE TABLE IF NOT EXISTS `mydb`.`Fornecedor` (
  `id_fornecedor` INT NOT NULL AUTO_INCREMENT,
  `CNPJ` VARCHAR(14) NOT NULL,
  `Nome_Fornecedor` VARCHAR(45) NOT NULL,
  `Razao_social` VARCHAR(45) NOT NULL,
  `Telefone` VARCHAR(11) NULL,
  PRIMARY KEY (`id_fornecedor`),
  UNIQUE INDEX `CNPJ_UNIQUE` (`CNPJ` ASC) VISIBLE)
ENGINE = InnoDB;


CREATE TABLE IF NOT EXISTS `mydb`.`Jogo_fisico` (
  `id_jogo` INT NOT NULL AUTO_INCREMENT,
  `fk_id_Item_acervo` INT NOT NULL,
  `Categoria` VARCHAR(45) NOT NULL,
  `QTD_pecas` INT NOT NULL,
  PRIMARY KEY (`id_jogo`),
  UNIQUE INDEX `fk_id_Item_acervo_UNIQUE` (`fk_id_Item_acervo` ASC) VISIBLE,
  CONSTRAINT `fk_Jogo_fisico_Item_acervo1`
    FOREIGN KEY (`fk_id_Item_acervo`)
    REFERENCES `mydb`.`Item_acervo` (`id_Item_acervo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


CREATE TABLE IF NOT EXISTS `mydb`.`Telefone` (
  `idTelefone` INT NOT NULL AUTO_INCREMENT,
  `DDDnumero` VARCHAR(11) NOT NULL,
  `fk_id_Cliente` INT NOT NULL,
  PRIMARY KEY (`idTelefone`),
  INDEX `fk_Telefone_Cliente1_idx` (`fk_id_Cliente` ASC) VISIBLE,
  UNIQUE INDEX `uk_telefone` (`DDDnumero` ASC, `fk_id_Cliente` ASC) VISIBLE,
  CONSTRAINT `fk_Telefone_Cliente1`
    FOREIGN KEY (`fk_id_Cliente`)
    REFERENCES `mydb`.`Cliente` (`id_Cliente`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


CREATE TABLE IF NOT EXISTS `mydb`.`venda_has_Produto` (
  `id_venda_produto` INT NOT NULL AUTO_INCREMENT,
  `fk_id_produto` INT NOT NULL,
  `fk_id_venda` INT NOT NULL,
  PRIMARY KEY (`id_venda_produto`),
  INDEX `fk_venda_has_Produto_venda1_idx` (`fk_id_venda` ASC) VISIBLE,
  UNIQUE INDEX `uk_venda_produto` (`fk_id_venda` ASC, `fk_id_produto` ASC) VISIBLE,
  INDEX `fk_venda_has_Produto_Produto1_idx` (`fk_id_produto` ASC) VISIBLE,
  CONSTRAINT `fk_venda_has_Produto_Produto1`
    FOREIGN KEY (`fk_id_produto`)
    REFERENCES `mydb`.`Produto` (`id_produto`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_venda_has_Produto_venda1`
    FOREIGN KEY (`fk_id_venda`)
    REFERENCES `mydb`.`venda` (`id_venda`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;



CREATE TABLE IF NOT EXISTS `mydb`.`Fornecedor_has_Item_acervo` (
  `id_fornecimento` INT NOT NULL AUTO_INCREMENT,
  `fk_id_fornecedor` INT NOT NULL,
  `fk_id_Item_acervo` INT NOT NULL,
  INDEX `fk_Fornecedor_has_Item_acervo_Item_acervo1_idx` (`fk_id_Item_acervo` ASC) VISIBLE,
  PRIMARY KEY (`id_fornecimento`),
  UNIQUE INDEX `uk_fornecimento` (`fk_id_fornecedor` ASC, `fk_id_Item_acervo` ASC) VISIBLE,
  CONSTRAINT `fk_Fornecedor_has_Item_acervo_Fornecedor1`
    FOREIGN KEY (`fk_id_fornecedor`)
    REFERENCES `mydb`.`Fornecedor` (`id_fornecedor`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_Fornecedor_has_Item_acervo_Item_acervo1`
    FOREIGN KEY (`fk_id_Item_acervo`)
    REFERENCES `mydb`.`Item_acervo` (`id_Item_acervo`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


CREATE TABLE IF NOT EXISTS `mydb`.`Endereco_Funcionario` (
  `id_Endereco_func` INT NOT NULL AUTO_INCREMENT,
  `UF` VARCHAR(2) NOT NULL,
  `Cidade` VARCHAR(45) NOT NULL,
  `Logradouro` VARCHAR(45) NOT NULL,
  `fk_id_Funcionario` INT NOT NULL,
  PRIMARY KEY (`id_Endereco_func`),
  INDEX `fk_Endereco_Funcionario_Funcionario1_idx` (`fk_id_Funcionario` ASC) VISIBLE,
  UNIQUE INDEX `uk_endereco_func` (`fk_id_Funcionario` ASC, `Logradouro` ASC, `Cidade` ASC, `UF` ASC) VISIBLE,
  CONSTRAINT `fk_Endereco_Funcionario_Funcionario1`
    FOREIGN KEY (`fk_id_Funcionario`)
    REFERENCES `mydb`.`Funcionario` (`id_Funcionario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


CREATE TABLE IF NOT EXISTS `mydb`.`Telefone_Funcionario` (
  `id_telefone_func` INT NOT NULL AUTO_INCREMENT,
  `DDDnumero` VARCHAR(11) NOT NULL,
  `fk_id_Funcionario` INT NOT NULL,
  PRIMARY KEY (`id_telefone_func`),
  INDEX `fk_Telefone_Funcionario_Funcionario1_idx` (`fk_id_Funcionario` ASC) VISIBLE,
  UNIQUE INDEX `uk_telefone_func` (`DDDnumero` ASC, `fk_id_Funcionario` ASC) VISIBLE,
  CONSTRAINT `fk_Telefone_Funcionario_Funcionario1`
    FOREIGN KEY (`fk_id_Funcionario`)
    REFERENCES `mydb`.`Funcionario` (`id_Funcionario`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;

USE `mydb`;
SET NAMES utf8;

-- Cadastro de clientes
INSERT INTO Cliente (id_Cliente, CPF_cliente, Nome) VALUES
  (1, '12345678901', 'Mariana Lopes de Souza'),
  (2, '23456789012', 'Roberta Souza da Costa'),
  (3, '34567890123', 'Beatriz Almeida Costa'),
  (4, '45678901234', 'Lucas Lucco Ribeiro'),
  (5, '56789012345', 'Camila Rocha Nogueira'),
  (6, '67890123456', 'Pedro Henrique Duarte'),
  (7, '78901234567', 'Juliana Almeida de Carvalho'),
  (8, '89012345678', 'Gabriel Teixeira Lima'),
  (9, '90123456789', 'Fernanda Barros Melo'),
  (10, '01234567890', 'Thiago Morone'),
  (11, '11223344556', 'Larissa Vieira'),
  (12, '22334455667', 'Bruna Nascimento Pinto'),
  (13, '33445566778', 'Isabela Freitas Gomes'),
  (14, '44556677889', 'Diego Araújo Neves'),
  (15, '55667788990', 'Carolina Moreira Azevedo'),
  (16, '66778899001', 'Felipe Correia Dias'),
  (17, '77889900112', 'Amanda Lima Cunha'),
  (18, '88990011223', 'Vinícius Monteiro Rezende'),
  (19, '99001122334', 'Patrícia Brasil Borges'),
  (20, '10293847566', 'Eduardo Fonseca Tavares');

-- Cadastro de endereços dos clientes
INSERT INTO Endereco (idEndereco, UF, Cidade, Logradouro, fk_id_Cliente) VALUES
  (1, 'RJ', 'Rio de Janeiro', 'Rua Voluntários da Pátria, 120', 1),
  (2, 'RJ', 'Rio de Janeiro', 'Av. Pasteur, 458 - ap. 301', 2),
  (3, 'RJ', 'Niterói', 'Rua Mariz e Barros, 55', 3),
  (4, 'RJ', 'Rio de Janeiro', 'Rua Barão de Mesquita, 700', 4),
  (5, 'RJ', 'Rio de Janeiro', 'Rua Real Grandeza, 88', 5),
  (6, 'RJ', 'Duque de Caxias', 'Av. Brigadeiro Lima e Silva, 1500', 6),
  (7, 'RJ', 'Rio de Janeiro', 'Rua São Clemente, 210', 7),
  (8, 'RJ', 'Niterói', 'Av. Roberto Silveira, 330', 8),
  (9, 'RJ', 'Rio de Janeiro', 'Rua Conde de Bonfim, 422', 9),
  (10, 'RJ', 'São Gonçalo', 'Rua Dr. Nilo Peçanha, 76', 10),
  (11, 'RJ', 'Rio de Janeiro', 'Rua Uruguai, 305', 11),
  (12, 'RJ', 'Rio de Janeiro', 'Rua Marquês de Abrantes, 99', 12),
  (13, 'RJ', 'Nova Iguaçu', 'Av. Governador Roberto Silveira, 640', 13),
  (14, 'RJ', 'Rio de Janeiro', 'Rua Álvaro Ramos, 15', 14),
  (15, 'RJ', 'Rio de Janeiro', 'Rua General Severiano, 90', 15),
  (16, 'RJ', 'Petrópolis', 'Rua do Imperador, 410', 16),
  (17, 'RJ', 'Rio de Janeiro', 'Rua Mena Barreto, 150', 17),
  (18, 'RJ', 'Rio de Janeiro', 'Av. Nossa Senhora de Copacabana, 1020', 18),
  (19, 'RJ', 'Rio de Janeiro', 'Rua Haddock Lobo, 275', 19),
  (20, 'RJ', 'Niterói', 'Rua Lopes Trovão, 130', 20),
  (21, 'RJ', 'Niterói', 'Rua Gavião Peixoto, 21', 1),
  (22, 'RJ', 'Rio de Janeiro', 'Av. Atlântica, 2400', 3),
  (23, 'RJ', 'Rio de Janeiro', 'Rua Visconde de Pirajá, 350', 7);

-- Cadastro de telefones dos clientes
INSERT INTO Telefone (idTelefone, DDDnumero, fk_id_Cliente) VALUES
  (1, '21983997000', 1),
  (2, '21990720120', 2),
  (3, '21996861630', 3),
  (4, '21997173920', 4),
  (5, '21983443921', 5),
  (6, '21987492186', 6),
  (7, '21998675021', 7),
  (8, '21994113495', 8),
  (9, '21999212221', 9),
  (10, '21998381502', 10),
  (11, '21996472018', 11),
  (12, '21999680373', 12),
  (13, '21994800692', 13),
  (14, '21988050851', 14),
  (15, '21980085055', 15),
  (16, '21982708636', 16),
  (17, '21983715701', 17),
  (18, '21989638182', 18),
  (19, '21983290066', 19),
  (20, '21995087912', 20),
  (21, '21980385501', 1),
  (22, '21996451292', 2),
  (23, '21990543914', 5),
  (24, '21987053969', 7),
  (25, '21993328404', 10),
  (26, '21988439379', 12),
  (27, '21991665461', 15),
  (28, '21991966720', 18),
  (29, '21992628025', 19),
  (30, '21999990000', 4);

-- Cadasro de funcionários
INSERT INTO Funcionario (id_Funcionario, CPF_Funcionario, Nome_Funcionario, Departamento, Cargo, Salario) VALUES
  (1, '20100200301', 'Helena Prado Siqueira', 'Administração', 'Gerente', 6500.0),
  (2, '20100200402', 'Marcelo Antunes Leal', 'Atendimento', 'Atendente', 2200.0),
  (3, '20100200503', 'Renata Moura Figueiredo', 'Atendimento', 'Atendente', 2200.0),
  (4, '20100200604', 'Caio Bastos Ventura', 'Atendimento', 'Caixa', 2300.0),
  (5, '20100200705', 'Aline Duarte Queiroz', 'Atendimento', 'Atendente', 2200.0),
  (6, '20100200806', 'Otávio Prates Medeiros', 'Manutenção', 'Técnico de Manutenção', 3200.0),
  (7, '20100200907', 'Sabrina Coelho Arruda', 'Manutenção', 'Técnico de Manutenção', 3200.0),
  (8, '20100201008', 'Rodrigo Valente Pacheco', 'Luderia', 'Monitor de Jogos', 2400.0);

-- Cadastro de endereços dos funcionários
INSERT INTO Endereco_Funcionario (id_Endereco_func, UF, Cidade, Logradouro, fk_id_Funcionario) VALUES
  (1, 'RJ', 'Rio de Janeiro', 'Rua Leão, 45', 1),
  (2, 'RJ', 'Rio de Janeiro', 'Rua Conde de Bonfim, 210', 2),
  (3, 'RJ', 'Niterói', 'Rua Presidente Backer, 33', 3),
  (4, 'RJ', 'Rio de Janeiro', 'Rua do Riachuelo, 301', 4),
  (5, 'RJ', 'Rio de Janeiro', 'Rua Engenheiro Clóvis Daudt, 87', 5),
  (6, 'RJ', 'São Gonçalo', 'Rua Feliciano Sodré, 520', 6),
  (7, 'RJ', 'Rio de Janeiro', 'Rua Sarmento Leite, 14', 7),
  (8, 'RJ', 'Rio de Janeiro', 'Rua Walter Guimarães, 60', 8);

-- Cadastro de telefones dos funcionários
INSERT INTO Telefone_Funcionario (id_telefone_func, DDDnumero, fk_id_Funcionario) VALUES
  (1, '21997233138', 1),
  (2, '21982560870', 2),
  (3, '21991421746', 3),
  (4, '21983008657', 4),
  (5, '21998704936', 5),
  (6, '21998054456', 6),
  (7, '21989801983', 7),
  (8, '21989650319', 8),
  (9, '21995349401', 1),
  (10, '21984727428', 6);

-- Cadastro de produtos de consumo
INSERT INTO Produto (id_produto, Nome_Produto, QTD_Estoque_inicial, QTD_estoque_atual, Preco_venda, Custo) VALUES
  (1, 'Refrigerante Cola Lata 350ml', 240, 231, 6.0, 2.2),
  (2, 'Refrigerante Guaraná Lata 350ml', 240, 236, 6.0, 2.1),
  (3, 'Água Mineral 500ml', 300, 294, 3.5, 0.9),
  (4, 'Suco de Laranja 300ml', 120, 115, 8.0, 6.2),
  (5, 'Chá Gelado 450ml', 120, 112, 7.0, 2.5),
  (6, 'Energético Lata 269ml', 100, 91, 12.0, 5.5),
  (7, 'Café Expresso', 400, 394, 5.0, 1.2),
  (8, 'Pipoca Doce', 150, 146, 7.5, 1.5),
  (9, 'Pipoca Salgada', 150, 143, 7.5, 1.5),
  (10, 'Batata Chips 90g', 110, 107, 9.0, 7.0),
  (11, 'Barra de Chocolate 80g', 130, 123, 8.5, 3.5),
  (12, 'Biscoito Recheado', 200, 198, 4.5, 1.6),
  (13, 'Sanduíche Natural', 60, 57, 14.0, 11.0),
  (14, 'Fatia de Pizza', 80, 74, 12.0, 9.5),
  (15, 'Pastel de Queijo', 90, 83, 9.0, 3.5);

-- Cadastro de itens de acervo
INSERT INTO Item_acervo (id_Item_acervo, Nome_item, Disponibilidade, Estado_conservacao, Tipo, Valor) VALUES
  (1, 'PlayStation 5 - Estação 1', 1, 'Ótimo', 'Console', 4200.0),
  (2, 'PlayStation 5 - Estação 2', 1, 'Ótimo', 'Console', 4200.0),
  (3, 'Xbox Series X - Estação 1', 1, 'Bom', 'Console', 4000.0),
  (4, 'Xbox Series X - Estação 2', 1, 'Bom', 'Console', 4000.0),
  (5, 'Nintendo Switch - Estação 1', 1, 'Bom', 'Console', 2300.0),
  (6, 'Nintendo Switch - Estação 2', 1, 'Regular', 'Console', 2300.0),
  (7, 'PC Gamer - Estação 1', 1, 'Ótimo', 'Console', 6800.0),
  (8, 'PC Gamer - Estação 2', 1, 'Ótimo', 'Console', 6800.0),
  (9, 'PC Gamer - Estação 3', 1, 'Bom', 'Console', 5900.0),
  (10, 'PlayStation 4 - Estação 1', 1, 'Regular', 'Console', 1800.0),
  (11, 'Catan', 1, 'Bom', 'Jogo', 320.0),
  (12, 'Carcassonne', 1, 'Ótimo', 'Jogo', 210.0),
  (13, 'Ticket to Ride', 1, 'Bom', 'Jogo', 350.0),
  (14, 'Dixit', 1, 'Ótimo', 'Jogo', 230.0),
  (15, 'Codenames', 1, 'Ótimo', 'Jogo', 150.0),
  (16, 'Exploding Kittens', 1, 'Regular', 'Jogo', 110.0),
  (17, 'Pandemic', 1, 'Bom', 'Jogo', 290.0),
  (18, '7 Wonders', 1, 'Bom', 'Jogo', 340.0),
  (19, 'Azul', 1, 'Ótimo', 'Jogo', 260.0),
  (20, 'Splendor', 1, 'Bom', 'Jogo', 240.0),
  (21, 'Dominion', 1, 'Regular', 'Jogo', 270.0),
  (22, 'Jungle Speed', 1, 'Bom', 'Jogo', 120.0),
  (23, 'Banco Imobiliário', 1, 'Regular', 'Jogo', 130.0),
  (24, 'Gloomhaven', 1, 'Ótimo', 'Jogo', 900.0);

-- Cadastro de jogos físicos
INSERT INTO Jogo_fisico (id_jogo, fk_id_Item_acervo, Categoria, QTD_pecas) VALUES
  (1, 11, 'Estratégia', 228),
  (2, 12, 'Estratégia', 72),
  (3, 13, 'Família', 240),
  (4, 14, 'Party Game', 84),
  (5, 15, 'Party Game', 200),
  (6, 16, 'Cartas', 56),
  (7, 17, 'Cooperativo', 160),
  (8, 18, 'Estratégia', 300),
  (9, 19, 'Abstrato', 130),
  (10, 20, 'Estratégia', 110),
  (11, 21, 'Cartas', 500),
  (12, 22, 'Party Game', 81),
  (13, 23, 'Família', 180),
  (14, 24, 'Aventura', 1200);

-- Cadastro de consoles
INSERT INTO Console (id_Console, Num_serie, Marca, Status_funcionamento, fk_id_Item_acervo) VALUES
  (1, 'PS5-0001', 'Sony', 1, 1),
  (2, 'PS5-0002', 'Sony', 1, 2),
  (3, 'XSX-0001', 'Microsoft', 1, 3),
  (4, 'XSX-0002', 'Microsoft', 1, 4),
  (5, 'NSW-0001', 'Nintendo', 1, 5),
  (6, 'NSW-0002', 'Nintendo', 1, 6),
  (7, 'PC-0001', 'Dell', 1, 7),
  (8, 'PC-0002', 'Dell', 1, 8),
  (9, 'PC-0003', 'Acer', 1, 9),
  (10, 'PS4-0001', 'Sony', 1, 10);

-- Cadastro de fornecedores
INSERT INTO Fornecedor (id_fornecedor, CNPJ, Nome_Fornecedor, Razao_social, Telefone) VALUES
  (1, '11222333000181', 'Dado de Ouro Distribuidora de Jogos', 'Dado de Ouro Distribuidora de Jogos Ltda', '2133445566'),
  (2, '22333444000172', 'Tabuleiro Express', 'Tabuleiro Express Comércio de Brinquedos Ltda', '2122334455'),
  (3, '33444555000163', 'GameTech Importadora', 'GameTech Importadora de Eletrônicos S.A.', '1141234567'),
  (4, '44555666000154', 'Pixel Hardware', 'Pixel Hardware e Informática Ltda', '2125557788'),
  (5, '55666777000145', 'Mesa Cheia Jogos', 'Mesa Cheia Jogos e Entretenimento Ltda', '2135559900'),
  (6, '66777888000136', 'Bit & Byte Informática', 'Bit & Byte Informática ME', '2124446677'),
  (7, '77888999000127', 'Torre de Marfim Games', 'Torre de Marfim Games Ltda', NULL);

-- Relação de Fornecimento (Fornecedor x Item)
INSERT INTO Fornecedor_has_Item_acervo (id_fornecimento, fk_id_fornecedor, fk_id_Item_acervo) VALUES
  (1, 6, 1),
  (2, 3, 1),
  (3, 3, 2),
  (4, 6, 3),
  (5, 3, 3),
  (6, 3, 4),
  (7, 6, 5),
  (8, 3, 6),
  (9, 3, 7),
  (10, 4, 7),
  (11, 4, 8),
  (12, 3, 9),
  (13, 4, 10),
  (14, 5, 11),
  (15, 1, 12),
  (16, 2, 12),
  (17, 2, 13),
  (18, 5, 14),
  (19, 1, 15),
  (20, 2, 16),
  (21, 5, 16),
  (22, 5, 17),
  (23, 1, 18),
  (24, 2, 19),
  (25, 5, 20),
  (26, 1, 20),
  (27, 1, 21),
  (28, 2, 22),
  (29, 5, 23),
  (30, 1, 24),
  (31, 2, 24);

-- Comanda das vendas
INSERT INTO venda (id_venda, Data_hora, Valor_total, Forma_pagamento, fk_id_Cliente) VALUES
  (1, '2026-08-05 13:32:00', 22.0, 'Cartão de Crédito', 14),
  (2, '2026-08-05 14:53:00', 73.5, 'Dinheiro', 18),
  (3, '2026-08-08 20:11:00', 23.0, 'Dinheiro', 3),
  (4, '2026-08-15 18:47:00', 26.0, 'Pix', 19),
  (5, '2026-08-16 14:13:00', 22.5, 'Pix', 1),
  (6, '2026-08-18 17:35:00', 41.5, 'Pix', 18),
  (7, '2026-08-29 11:40:00', 36.0, 'Pix', 9),
  (8, '2026-08-30 14:17:00', 21.5, 'Pix', 12),
  (9, '2026-09-02 17:29:00', 6.0, 'Cartão de Crédito', 3),
  (10, '2026-09-08 19:31:00', 27.5, 'Pix', 1),
  (11, '2026-09-14 18:52:00', 15.0, 'Cartão de Crédito', 3),
  (12, '2026-09-19 13:03:00', 30.0, 'Pix', 12),
  (13, '2026-09-21 14:04:00', 34.5, 'Cartão de Crédito', 4),
  (14, '2026-09-21 12:55:00', 24.0, 'Cartão de Crédito', 20),
  (15, '2026-09-25 15:36:00', 15.5, 'Cartão de Crédito', 2),
  (16, '2026-09-27 20:17:00', 19.5, 'Cartão de Crédito', 12),
  (17, '2026-09-27 12:58:00', 24.0, 'Cartão de Crédito', 15),
  (18, '2026-09-28 10:20:00', 34.5, 'Cartão de Débito', 12),
  (19, '2026-09-28 12:02:00', 51.0, 'Pix', 16),
  (20, '2026-09-29 12:23:00', 60.0, 'Cartão de Débito', 1),
  (21, '2026-09-30 12:04:00', 6.0, 'Pix', 7),
  (22, '2026-10-01 19:49:00', 47.0, 'Cartão de Crédito', 8),
  (23, '2026-10-01 14:55:00', 47.5, 'Cartão de Débito', 19),
  (24, '2026-10-03 14:20:00', 30.0, 'Pix', 20),
  (25, '2026-10-06 17:15:00', 27.0, 'Pix', 3),
  (26, '2026-10-08 18:52:00', 18.5, 'Pix', 1),
  (27, '2026-10-10 15:53:00', 52.0, 'Cartão de Crédito', 19),
  (28, '2026-10-11 18:25:00', 8.5, 'Cartão de Débito', 3),
  (29, '2026-10-12 20:10:00', 7.0, 'Cartão de Crédito', 3),
  (30, '2026-10-15 10:47:00', 29.0, 'Cartão de Crédito', 9),
  (31, '2026-10-15 15:06:00', 21.5, 'Cartão de Crédito', 15),
  (32, '2026-10-21 13:25:00', 45.0, 'Cartão de Crédito', 3),
  (33, '2026-10-25 12:24:00', 44.0, 'Cartão de Débito', 16),
  (34, '2026-10-25 15:20:00', 18.0, 'Cartão de Débito', 1),
  (35, '2026-10-25 12:22:00', 38.0, 'Pix', 1),
  (36, '2026-10-30 12:39:00', 63.0, 'Cartão de Débito', 1),
  (37, '2026-11-05 18:00:00', 12.0, 'Pix', 19),
  (38, '2026-11-14 10:01:00', 7.5, 'Cartão de Débito', 3),
  (39, '2026-11-15 15:15:00', 11.0, 'Pix', 2),
  (40, '2026-11-15 16:32:00', 38.0, 'Cartão de Débito', 9),
  (41, '2026-11-19 19:58:00', 30.5, 'Pix', 2),
  (42, '2026-11-20 11:55:00', 52.5, 'Cartão de Débito', 20),
  (43, '2026-11-20 12:46:00', 24.0, 'Cartão de Crédito', 10),
  (44, '2026-11-21 17:33:00', 53.5, 'Cartão de Crédito', 9);

-- Relação de produtos por venda
INSERT INTO venda_has_Produto (id_venda_produto, fk_id_venda, fk_id_produto) VALUES
  (1, 1, 1),
  (2, 2, 11),
  (3, 2, 1),
  (4, 2, 5),
  (5, 2, 6),
  (6, 3, 5),
  (7, 3, 8),
  (8, 3, 3),
  (9, 3, 7),
  (10, 4, 6),
  (11, 4, 2),
  (12, 4, 4),
  (13, 5, 10),
  (14, 5, 9),
  (15, 5, 2),
  (16, 6, 5),
  (17, 6, 11),
  (18, 6, 13),
  (19, 6, 14),
  (20, 8, 9),
  (21, 8, 13),
  (22, 9, 1),
  (23, 10, 6),
  (24, 10, 11),
  (25, 10, 5),
  (26, 13, 15),
  (27, 13, 14),
  (28, 13, 1),
  (29, 13, 8),
  (30, 14, 7),
  (31, 14, 5),
  (32, 15, 6),
  (33, 15, 3),
  (34, 16, 6),
  (35, 16, 9),
  (36, 17, 15),
  (37, 19, 7),
  (38, 20, 1),
  (39, 21, 1),
  (40, 22, 10),
  (41, 22, 14),
  (42, 22, 6),
  (43, 22, 13),
  (44, 23, 11),
  (45, 23, 2),
  (46, 23, 15),
  (47, 24, 15),
  (48, 24, 1),
  (49, 24, 5),
  (50, 25, 6),
  (51, 25, 10),
  (52, 25, 1),
  (53, 26, 3),
  (54, 27, 7),
  (55, 27, 15),
  (56, 27, 4),
  (57, 28, 11),
  (58, 29, 5),
  (59, 30, 2),
  (60, 30, 14),
  (61, 30, 3),
  (62, 30, 9),
  (63, 31, 8),
  (64, 31, 1),
  (65, 32, 6),
  (66, 32, 15),
  (67, 33, 14),
  (68, 33, 15),
  (69, 36, 4),
  (70, 36, 12),
  (71, 36, 11),
  (72, 38, 9),
  (73, 39, 9),
  (74, 39, 3),
  (75, 41, 7),
  (76, 41, 9),
  (77, 42, 14),
  (78, 42, 12),
  (79, 43, 7),
  (80, 43, 4),
  (81, 43, 3),
  (82, 43, 8),
  (83, 44, 11),
  (84, 44, 5),
  (85, 44, 4),
  (86, 44, 6);

-- Cadastro de sessões
INSERT INTO Sessao (id_sessao, fk_id_venda, Hora_inicio, Hora_fim, Valor_Hora, fk_id_Console) VALUES
  (1, 1, '13:30:00', '15:30:00', 8.0, 7),
  (2, 2, '15:00:00', '17:00:00', 8.0, 8),
  (3, 2, '17:30:00', '20:30:00', 8.0, 8),
  (4, 7, '12:00:00', '15:00:00', 8.0, 8),
  (5, 7, '20:00:00', '21:30:00', 8.0, 7),
  (6, 11, '19:00:00', '20:30:00', 10.0, 10),
  (7, 12, '13:00:00', '16:00:00', 10.0, 10),
  (8, 14, '13:00:00', '14:30:00', 8.0, 9),
  (9, 17, '13:00:00', '14:00:00', 15.0, 2),
  (10, 18, '10:30:00', '12:00:00', 15.0, 3),
  (11, 18, '18:00:00', '19:00:00', 12.0, 6),
  (12, 19, '12:00:00', '14:00:00', 8.0, 9),
  (13, 19, '19:30:00', '21:30:00', 15.0, 4),
  (14, 20, '12:30:00', '14:30:00', 12.0, 6),
  (15, 20, '20:00:00', '22:00:00', 15.0, 3),
  (16, 23, '15:00:00', '18:00:00', 8.0, 7),
  (17, 24, '14:30:00', '15:30:00', 8.0, 7),
  (18, 26, '19:00:00', '20:00:00', 15.0, 3),
  (19, 27, '16:00:00', '18:00:00', 15.0, 1),
  (20, 31, '15:00:00', '16:00:00', 8.0, 9),
  (21, 32, '13:30:00', '15:30:00', 12.0, 6),
  (22, 33, '12:30:00', '13:30:00', 8.0, 7),
  (23, 33, '14:00:00', '15:30:00', 10.0, 10),
  (24, 34, '15:30:00', '17:00:00', 12.0, 5),
  (25, 35, '12:30:00', '14:30:00', 15.0, 2),
  (26, 35, '18:00:00', '19:00:00', 8.0, 7),
  (27, 36, '12:30:00', '14:30:00', 15.0, 4),
  (28, 36, '14:30:00', '16:00:00', 8.0, 9),
  (29, 37, '18:00:00', '19:00:00', 12.0, 6),
  (30, 40, '16:30:00', '18:30:00', 15.0, 2),
  (31, 40, '19:30:00', '20:30:00', 8.0, 8),
  (32, 41, '20:00:00', '21:30:00', 12.0, 5),
  (33, 42, '12:00:00', '15:00:00', 12.0, 6),
  (34, 44, '17:30:00', '19:00:00', 12.0, 5);

-- ordens de manutenção
INSERT INTO Manutencao (id_manutencao, fk_id_Item_acervo, Data_hora, Descricao_problema, Custo, fk_id_Funcionario) VALUES
  (1, 1, '2026-08-05 09:30:00', 'Revisão preventiva do console - sem troca de peças', 0.0, 6),
  (2, 1, '2026-09-14 14:10:00', 'Ventoinha com ruído excessivo - limpeza e troca de componente', 120.0, 7),
  (3, 1, '2026-11-24 10:40:00', 'Controle com drift no analógico e superaquecimento - enviado para reparo', 380.0, 6),
  (4, 3, '2026-08-12 11:00:00', 'Revisão preventiva do console - sem troca de peças', 0.0, 7),
  (5, 4, '2026-10-03 15:20:00', 'Fonte de alimentação instável - troca do cabo', 95.0, 6),
  (6, 4, '2026-11-22 16:05:00', 'Console não liga - diagnóstico da placa', 450.0, 7),
  (7, 7, '2026-09-22 13:45:00', 'Troca de SSD com falha de leitura', 540.0, 6),
  (8, 9, '2026-10-18 10:15:00', 'Placa de vídeo com artefatos - substituição de componente', 160.0, 7),
  (9, 6, '2026-10-27 17:30:00', 'Controle com botão preso - troca do conjunto de botões', 210.0, 6),
  (10, 13, '2026-09-08 12:00:00', 'Cartas danificadas - reposição de 14 cartas', 45.0, 8),
  (11, 11, '2026-11-26 11:25:00', 'Perda de peças (4) - reposição junto ao fornecedor', 85.0, 8),
  (12, 17, '2026-10-09 18:10:00', 'Caixa rasgada - reforço e troca de insert interno', 30.0, 1);


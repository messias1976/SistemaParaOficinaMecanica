-- Estrutura para uma instalacao nova. Este script nao apaga nem altera tabelas existentes.
CREATE DATABASE IF NOT EXISTS dboficina
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE dboficina;

CREATE TABLE IF NOT EXISTS tbusuarios (
    iduser INT PRIMARY KEY,
    usuario VARCHAR(50) NOT NULL,
    fone VARCHAR(15),
    login VARCHAR(50) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL,
    perfil VARCHAR(20) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS tbclientes (
    idcli INT PRIMARY KEY AUTO_INCREMENT,
    nomecli VARCHAR(50) NOT NULL,
    endcli VARCHAR(100),
    fonecli VARCHAR(50) NOT NULL,
    emailcli VARCHAR(50),
    cidadecli VARCHAR(50),
    estadocli VARCHAR(50),
    cepcli VARCHAR(7)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS tbos (
    os INT PRIMARY KEY AUTO_INCREMENT,
    data_os TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tipo VARCHAR(20) NOT NULL,
    situacao VARCHAR(50) NOT NULL,
    veiculo VARCHAR(150) NOT NULL,
    defeito VARCHAR(200) NOT NULL,
    servico VARCHAR(150),
    mecanico VARCHAR(30),
    valor DECIMAL(10, 2),
    idcli INT NOT NULL,
    CONSTRAINT fk_tbos_tbclientes
        FOREIGN KEY (idcli) REFERENCES tbclientes(idcli)
) ENGINE=InnoDB;

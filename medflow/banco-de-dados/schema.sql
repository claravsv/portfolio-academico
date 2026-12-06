CREATE DATABASE IF NOT EXISTS usuport_db;
USE usuport_db;

CREATE TABLE paciente (
    id_paciente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    data_nasc DATE NOT NULL,
    telefone VARCHAR(20),
    endereco VARCHAR(255)
);

CREATE TABLE especialidade (
    id_especialidade INT AUTO_INCREMENT PRIMARY KEY,
    nome_especialidade VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE medico (
    id_medico INT AUTO_INCREMENT PRIMARY KEY,
    id_especialidade INT NOT NULL,
    crm VARCHAR(20) NOT NULL UNIQUE,
    nome VARCHAR(100) NOT NULL,
    CONSTRAINT fk_medico_especialidade
        FOREIGN KEY (id_especialidade) REFERENCES especialidade(id_especialidade)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE triagem (
    id_triagem INT AUTO_INCREMENT PRIMARY KEY,
    id_paciente INT NOT NULL,
    nivel_pressao VARCHAR(20),
    temperatura DECIMAL(4,1),
    nivel_urgencia VARCHAR(20) NOT NULL,
    CONSTRAINT fk_triagem_paciente
        FOREIGN KEY (id_paciente) REFERENCES paciente(id_paciente)
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE atendimento (
    id_atendimento INT AUTO_INCREMENT PRIMARY KEY,
    id_triagem INT NOT NULL UNIQUE,
    id_medico INT NOT NULL,
    data_hora DATETIME DEFAULT CURRENT_TIMESTAMP,
    diagnostico VARCHAR(255) NOT NULL,
    CONSTRAINT fk_atendimento_triagem
        FOREIGN KEY (id_triagem) REFERENCES triagem(id_triagem)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_atendimento_medico
        FOREIGN KEY (id_medico) REFERENCES medico(id_medico)
        ON UPDATE CASCADE ON DELETE RESTRICT
);
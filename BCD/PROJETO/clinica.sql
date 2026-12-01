-- Active: 1794917653546@@127.0.0.1@3306@clinica_ocupacional_senai_ig
CREATE DATABASE CLINICA_OCUPACIONAL_SENAI_IG;
USE CLINICA_OCUPACIONAL_SENAI_IG;
DROP DATABASE CLINICA_OCUPACIONAL_SENAI_IG;

-- DDL | CRIAÇÃO DE TABELA
CREATE TABLE USUARIO (
    ID_USUARIO INT AUTO_INCREMENT PRIMARY KEY,
    NOME VARCHAR(100) NOT NULL,
    EMAIL VARCHAR(150) NOT NULL UNIQUE,
    TELEFONE VARCHAR(14) NOT NULL UNIQUE,
    CPF VARCHAR(14) NOT NULL UNIQUE,
    CONTATO_EMERGENCIA VARCHAR(14) NOT NULL UNIQUE,
    TERMO_DE_CONSENTIMENTO VARCHAR(20) DEFAULT 'AUTORIZADO' CHECK (TERMO_DE_CONSENTIMENTO IN ('AUTORIZADO','NAO AUTORIZADO'))
    
);
-- SQL
INSERT INTO USUARIO (NOME, EMAIL, TELEFONE, CPF, CONTATO_EMERGENCIA, TERMO_DE_CONSENTIMENTO) VALUES
('Ládia Santana', 'ladia@email', '199876543', '123.456.789-01','19990000001', 'AUTORIZADO'),
('Leona Correa Lima', 'leona@email', '41988677667', '234.567.890-12','19990000002', 'NAO AUTORIZADO'),
('Henrique Sousa Martins', 'henrique@email', '199874563', '345.678.901-23','19990000003', 'AUTORIZADO'),
('Leonardo Lima', 'leonardo@email', '4178965034', '456.789.012-34','19990000004', 'AUTORIZADO'),
('Felipe Santana', 'felipe@email', '1956879324', '567.890.123-45','19990000005', 'AUTORIZADO'),
('Mel Sousa Martins', 'mel@email', '1967676767', '678.901.234-56','19990000006', 'NAO AUTORIZADO'),
('Pérola Lima', 'perola@email', '1978787878', '789.012.345-67',' 19990000007', 'AUTORIZADO'),
('Matteo Santana', 'matteo@email', '1927042026', '890.123.456-78',' 19990000008', 'AUTORIZADO'),
('Edilane da Silva Souza', 'edilane@email', '1987675430', '901.234.567-89',' 19990000009', 'AUTORIZADO'),
('Bruno Augusto Moraes', 'bruno@email', '1923675894', '012.345.678-90',' 19990000010', 'AUTORIZADO');
SELECT * FROM usuario;


CREATE TABLE EQUIPAMENTO (
    ID_EQUIPAMENTO INT AUTO_INCREMENT PRIMARY KEY,
    PATRIMONIO VARCHAR(100) NOT NULL UNIQUE,
    MODELO VARCHAR(100) NOT NULL,
    QUANTIDADE VARCHAR(100) NOT NULL,
    ESPECIFICACAO_TECNICA VARCHAR(100) NOT NULL,
    SETOR VARCHAR(100) NOT NULL,
    STATUS_ATUAL VARCHAR(35) DEFAULT 'ATIVO' CHECK (STATUS_ATUAL IN ('ATIVO', 'EM MANUTENCAO', 'AGUARDANDO CALIBRACAO', 'DESCARTADO'))
);
-- sql
INSERT INTO EQUIPAMENTO (PATRIMONIO, MODELO, QUANTIDADE, ESPECIFICACAO_TECNICA, SETOR, STATUS_ATUAL) VALUES
('PAT-2026-001', 'Audiometro Interacoustics AD226', '1', 'Audiometro diagnostico de dois canais com fone TDH39', 'AUDIOMETRIA', 'ATIVO'),
('PAT-2026-002', 'Cabine Audiometrica Vibrasom VSA40', '1', 'Cabine acustica portatil com isolamento de 40dB', 'AUDIOMETRIA', 'ATIVO'),
('PAT-2026-003', 'Espirometro MIR Spirobank II', '2', 'Espirometro digital portatil com turbina reutilizavel', 'EXAMES COMPLEMENTARES', 'ATIVO'),
('PAT-2026-004', 'Eletrocardiografo Bionet Cardiocare 2000', '1', 'ECG digital de 12 canais com impressora termica', 'EXAMES COMPLEMENTARES', 'AGUARDANDO CALIBRACAO'),
('PAT-2026-005', 'Esfigmomanometro Digital Omron HBP-1120', '3', 'Monitor de pressao arterial profissional de braco', 'TRIAGEM', 'ATIVO'),
('PAT-2026-006', 'Balanca Antropometrica Welmy W200A', '2', 'Balanca digital capacidade 200kg com estadiometro 2m', 'TRIAGEM', 'ATIVO'),
('PAT-2026-007', 'Otoscopio Welch Allyn Pocket Junior', '2', 'Otoscopio com iluminacao halogena e espéculos', 'CONSULTORIO', 'EM MANUTENCAO'),
('PAT-2026-008', 'Centrifuga de Bancada Daiki 80-2B', '1', 'Centrifuga clinica para 12 tubos ate 4000 RPM', 'COLETA', 'ATIVO'),
('PAT-2026-009', 'Acuidade Visual Ortho-Rater', '1', 'Aparelho para teste de triagem visual ocupacional', 'EXAMES COMPLEMENTARES', 'DESCARTADO');

-- DROP TABLE IF EXISTS EQUIPAMENTO;

-- DROP TABLE IF EXISTS CHAMADO;

SELECT * FROM equipamento;

CREATE TABLE TECNICO (
    ID_TECNICO INT AUTO_INCREMENT PRIMARY KEY,
    NOME VARCHAR(100) NOT NULL,
    TELEFONE VARCHAR(13) NOT NULL,
    CPF VARCHAR(14) NOT NULL,
    ENDERECO VARCHAR(100) NOT NULL,
    ESPECIALIDADE VARCHAR(100) NOT NULL,
    STATUS_SISTEMA VARCHAR(20) DEFAULT 'ATIVO' CHECK (STATUS_SISTEMA IN ('ATIVO', 'AFASTADO'))
);
-- sql
INSERT INTO TECNICO (NOME, TELEFONE, CPF, ENDERECO, ESPECIALIDADE, STATUS_SISTEMA) VALUES
('Mariana Ferreira Silva', '19 99123-4567', '123.456.789-01', 'Rua Sete de Setembro, 410 - Centro', 'Tecnica de Enfermagem do Trabalho', 'ATIVO'),
('Lucas Henrique Oliveira', '19 99234-5678', '234.567.890-12', 'Av. Campinas, 1250 - Vila Cidade Jardim', 'Tecnico em Seguranca do Trabalho', 'ATIVO'),
('Camila Rodrigues Santos', '19 99345-6789', '345.678.901-23', 'Rua Duque de Caxias, 890 - Centro', 'Fonoaudiologa - Audiometria', 'ATIVO'),
('Rafael Augusto Costa', '19 99456-7890', '456.789.012-34', 'Rua Boa Morte, 320 - Centro', 'Tecnico em Radiologia', 'ATIVO'),
('Patricia Almeida Souza', '19 99567-8901', '567.890.123-45', 'Av. Saudade, 745 - Jardim Paulista', 'Tecnica de Laboratorio e Coleta', 'AFASTADO'),
('Bruno Cesar Martins', '19 99678-9012', '678.901.234-56', 'Rua Barao de Cascalho, 512 - Centro', 'Tecnico em Espirometria e ECG', 'ATIVO');

SELECT * FROM tecnico;

CREATE TABLE CHAMADO (
    ID_CHAMADO INT PRIMARY KEY AUTO_INCREMENT,
    DESCRICAO VARCHAR(150),
    CATEGORIA VARCHAR(100) NOT NULL,
    PRIORIDADE VARCHAR(25) DEFAULT 'MEDIO(A)' CHECK (PRIORIDADE IN ('ALTO(A)','MEDIO(A)','BAIXO(A)')),
    STATUS VARCHAR(20) DEFAULT 'ABERTO' CHECK (STATUS IN ('ABERTO', 'EM ANDAMENTO', 'FINALIZADO')),
    DATA_ABERTA TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    DATA_FECHADA DATETIME NULL,
    SOLUCAO_APLICADA VARCHAR(250) NOT NULL,

    id_usuario INT NOT NULL,
    id_equipamento INT NULL,
    id_tecnico INT NULL,

    CONSTRAINT fk_chamado_usuario 
        FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario),
        
    CONSTRAINT fk_chamado_equipamento 
        FOREIGN KEY (id_equipamento) REFERENCES equipamento(id_equipamento),
        
    CONSTRAINT fk_chamado_tecnico 
        FOREIGN KEY (id_tecnico) REFERENCES tecnico(id_tecnico)

);
DROP TABLE CHAMADO;
INSERT INTO CHAMADO (
    DESCRICAO, CATEGORIA, PRIORIDADE, STATUS, DATA_ABERTA, DATA_FECHADA, SOLUCAO_APLICADA,
    id_usuario, id_equipamento, id_tecnico
) VALUES
('Otoscopio com falha na iluminacao halogena durante consulta.', 'Manutencao de Equipamento', 'ALTO(A)', 'EM ANDAMENTO', '2026-11-28 08:30:00', NULL, 'Equipamento recolhido para troca da lampada e revisao do contato interno.', 11, 7, 1),
('Eletrocardiografo vencendo prazo anual de calibracao.', 'Calibracao Preventiva', 'MEDIO(A)', 'ABERTO', '2026-11-29 10:15:00', NULL, 'Aguardando envio para laboratorio certificado de metrologia.', 12, 4, 2),
('Espirometro apresentando erro de leitura na turbina.', 'Manutencao de Equipamento', 'ALTO(A)', 'FINALIZADO', '2026-11-25 09:00:00', '2026-11-26 15:40:00', 'Realizada limpeza tecnica do sensor e substituicao da turbina descartavel.', 13, 3, 1),
('Cabine audiometrica com vedacao da porta frouxa.', 'Infraestrutura e Vedacao', 'MEDIO(A)', 'FINALIZADO', '2026-11-20 14:10:00', '2026-11-21 11:20:00', 'Ajuste nas dobradicas e troca da borracha de isolamento acustico.', 14, 2, 3),
('Solicitacao de liberacao de acesso ao modulo de agendamento.', 'Suporte de Sistema', 'BAIXO(A)', 'FINALIZADO', '2026-11-30 16:05:00', '2026-11-30 16:30:00', 'Perfil de permissao atualizado no sistema da recepcao.', 15, NULL, 2);


SELECT * FROM chamado;

CREATE TABLE AMBIENTES (
    ID_AMBIENTES INT AUTO_INCREMENT PRIMARY KEY,
    NOME_SALA VARCHAR(20) NOT NULL UNIQUE,
    ANDAR VARCHAR(25) DEFAULT 'TERREO' CHECK (ANDAR IN ('TERREO', '1°ANDAR')),
    HORARIO_FUNCIONAMENTO VARCHAR(45),
    INTERFONE_SALA VARCHAR(14) NOT NULL UNIQUE,
    TIPO_AMBIENTE VARCHAR(40) DEFAULT 'CONSULTORIO' CHECK (TIPO_AMBIENTE IN('RECEPCAO','CONSULTORIO','TRIAGEM','COLETA','AUDIOMETRIA','EXAMES COMPLEMENTARES'))

);
-- sql
INSERT INTO AMBIENTES (NOME_SALA, ANDAR, HORARIO_FUNCIONAMENTO, INTERFONE_SALA, TIPO_AMBIENTE) VALUES
('Recepcao Principal', 'TERREO', '07:00 as 18:00', 'Ramal 101', 'RECEPCAO'),
('Sala Triagem 01', 'TERREO', '07:00 as 17:00', 'Ramal 102', 'TRIAGEM'),
('Sala Coleta 01', 'TERREO', '07:00 as 13:00', 'Ramal 103', 'COLETA'),
('Consultorio 01', 'TERREO', '08:00 as 18:00', 'Ramal 104', 'CONSULTORIO'),
('Consultorio 02', '1°ANDAR', '08:00 as 18:00', 'Ramal 201', 'CONSULTORIO'),
('Cabine Audiometria', '1°ANDAR', '08:00 as 17:00', 'Ramal 202', 'AUDIOMETRIA'),
('Sala Exames 01', '1°ANDAR', '07:30 as 16:30', 'Ramal 203', 'EXAMES COMPLEMENTARES');

SELECT * FROM ambientes;
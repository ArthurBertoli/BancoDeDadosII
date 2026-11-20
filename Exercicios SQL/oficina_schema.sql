-- Esquema do banco da oficina mecânica usado em funcaoEx.txt e gatilhosEx.txt.
-- Deduzido das consultas dos exercícios:
--   setor    (cods, nome)
--   mecanico (codm, cpf, nome, idade, endereco, cidade, funcao, cods)
--   cliente  (codc, cpf, nome, idade, endereco, cidade)
--   veiculo  (codv, renavam, modelo, marca, ano, quilometragem, codc)
--   conserto (codm, codv, data, hora)  -- cada conserto dura 1 hora
--
-- Execute este arquivo antes de funcaoEx.txt e gatilhosEx.txt:
--   psql -U postgres -d oficina -f oficina_schema.sql

DROP TABLE IF EXISTS conserto CASCADE;
DROP TABLE IF EXISTS veiculo CASCADE;
DROP TABLE IF EXISTS mecanico CASCADE;
DROP TABLE IF EXISTS cliente CASCADE;
DROP TABLE IF EXISTS setor CASCADE;
DROP SEQUENCE IF EXISTS setor_cods_seq;
DROP SEQUENCE IF EXISTS cliente_codc_seq;

CREATE TABLE setor (
    cods int PRIMARY KEY,
    nome varchar(50) NOT NULL
);

CREATE TABLE mecanico (
    codm     int PRIMARY KEY,
    cpf      char(11) NOT NULL,
    nome     varchar(50) NOT NULL,
    idade    int,
    endereco varchar(500),
    cidade   varchar(100),
    funcao   varchar(50),
    cods     int REFERENCES setor (cods) ON DELETE SET NULL
);

-- Apenas codc é chave primária: o CPF pode se repetir (ver função 8).
CREATE TABLE cliente (
    codc     int PRIMARY KEY,
    cpf      char(11) NOT NULL,
    nome     varchar(50) NOT NULL,
    idade    int,
    endereco varchar(500),
    cidade   varchar(100)
);

CREATE TABLE veiculo (
    codv          int PRIMARY KEY,
    renavam       char(9) UNIQUE,
    modelo        varchar(50),
    marca         varchar(50),
    ano           int,
    quilometragem float,
    codc          int REFERENCES cliente (codc) ON DELETE CASCADE
);

CREATE TABLE conserto (
    codm int  NOT NULL REFERENCES mecanico (codm) ON DELETE CASCADE,
    codv int  NOT NULL REFERENCES veiculo (codv) ON DELETE CASCADE,
    data date NOT NULL,
    hora time NOT NULL,
    PRIMARY KEY (codm, codv, data)
);

-- Dados de exemplo (CPFs válidos, para não conflitar com o gatilho 4).
INSERT INTO setor (cods, nome) VALUES
    (1, 'Mecânica'),
    (2, 'Elétrica'),
    (3, 'Funilaria'),
    (4, 'Pintura'),
    (5, 'Suspensão');

INSERT INTO mecanico (codm, cpf, nome, idade, endereco, cidade, funcao, cods) VALUES
    (1, '52601815906', 'João',    40, 'América',     'Joinville',     'motor',   1),
    (2, '08301661305', 'Pedro',   21, 'Vila Nova',   'Joinville',     'motor',   1),
    (3, '18609139034', 'Paulo',   33, 'Centro',      'Florianópolis', 'elétrica', 2),
    (4, '99603082430', 'Marcos',  25, 'Saguaçu',     'Joinville',     'funilaria', 3),
    (5, '62819482112', 'Ana',     29, 'Boa Vista',   'Joinville',     'pintura', 4);

INSERT INTO cliente (codc, cpf, nome, idade, endereco, cidade) VALUES
    (1, '99351819019', 'Maria',    30, 'Glória',        'Joinville'),
    (2, '93786579741', 'José',     52, 'Centro',        'Joinville'),
    (3, '54323194897', 'Carla',    27, 'Bucarein',      'Joinville'),
    (4, '75749118606', 'Fernanda', 45, 'Trindade',      'Florianópolis'),
    (5, '25276018987', 'Carlos',   38, 'Costa e Silva', 'Joinville'),
    (6, '52998224725', 'Lucas',    19, 'Iririú',        'Joinville'),
    (7, '55597971115', 'Beatriz',  60, 'Atiradores',    'Joinville');

INSERT INTO veiculo (codv, renavam, modelo, marca, ano, quilometragem, codc) VALUES
    (1, '123456789', 'Gol',     'Volkswagen', 2010, 120000, 2),
    (2, '234567891', 'Uno',     'Fiat',       2008, 150000, 3),
    (3, '345678912', 'Onix',    'Chevrolet',  2018,  40000, 4),
    (4, '456789123', 'Corolla', 'Toyota',     2015,  90000, 5),
    (5, '567891234', 'HB20',    'Hyundai',    2020,  20000, 6);

INSERT INTO conserto (codm, codv, data, hora) VALUES
    (1, 1, '2014-06-12', '10:00'),
    (1, 3, '2014-06-13', '08:00'),
    (1, 4, '2014-06-13', '09:00'),
    (2, 2, '2014-06-13', '14:00'),
    (3, 5, '2014-06-14', '10:00'),
    (4, 3, '2014-06-15', '13:00');

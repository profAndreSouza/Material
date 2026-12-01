-- Preparação do relatório departamental — Aula 06
-- Execute uma única vez em um esquema Oracle vazio.
-- Cria DEPARTAMENTO e FUNCIONARIO, insere os dados de exemplo e cria
-- FN_VALOR_COM_ACRESCIMO e VW_RESUMO_DEPARTAMENTO, usados pelos DQLs.

-- DDL: departamentos
CREATE TABLE departamento (
    id_departamento   NUMBER(4)
        CONSTRAINT pk_departamento PRIMARY KEY,
    nome_departamento VARCHAR2(40) NOT NULL
);

-- DDL: funcionários e relacionamento com departamentos
CREATE TABLE funcionario (
    id_funcionario   NUMBER(4)
        CONSTRAINT pk_funcionario PRIMARY KEY,
    nome             VARCHAR2(60) NOT NULL,
    cargo            VARCHAR2(40) NOT NULL,
    salario          NUMBER(10, 2) NOT NULL,
    comissao         NUMBER(10, 2),
    data_admissao    DATE NOT NULL,
    id_departamento  NUMBER(4) NOT NULL,
    CONSTRAINT fk_func_depto
        FOREIGN KEY (id_departamento)
        REFERENCES departamento (id_departamento),
    CONSTRAINT ck_func_salario CHECK (salario >= 0)
);

-- DML: departamentos
INSERT INTO departamento (id_departamento, nome_departamento)
VALUES (10, 'Vendas');

INSERT INTO departamento (id_departamento, nome_departamento)
VALUES (20, 'Tecnologia');

INSERT INTO departamento (id_departamento, nome_departamento)
VALUES (30, 'Recursos Humanos');

-- DML: funcionários
INSERT INTO funcionario
    (id_funcionario, nome, cargo, salario, comissao, data_admissao, id_departamento)
VALUES
    (1, 'Ana Lima', 'Vendedora', 4200, 500, DATE '2022-01-10', 10);

INSERT INTO funcionario
    (id_funcionario, nome, cargo, salario, comissao, data_admissao, id_departamento)
VALUES
    (2, 'Bruno Reis', 'Vendedor', 3800, NULL, DATE '2023-06-12', 10);

INSERT INTO funcionario
    (id_funcionario, nome, cargo, salario, comissao, data_admissao, id_departamento)
VALUES
    (3, 'Fabio Costa', 'Gerente', 7800, 1500, DATE '2021-03-05', 10);

INSERT INTO funcionario
    (id_funcionario, nome, cargo, salario, comissao, data_admissao, id_departamento)
VALUES
    (4, 'Carla Souza', 'Analista', 5600, NULL, DATE '2020-08-17', 20);

INSERT INTO funcionario
    (id_funcionario, nome, cargo, salario, comissao, data_admissao, id_departamento)
VALUES
    (5, 'Diego Melo', 'Desenvolvedor', 6500, 800, DATE '2022-11-02', 20);

INSERT INTO funcionario
    (id_funcionario, nome, cargo, salario, comissao, data_admissao, id_departamento)
VALUES
    (6, 'Gabi Alves', 'Analista', 5900, NULL, DATE '2024-02-19', 20);

INSERT INTO funcionario
    (id_funcionario, nome, cargo, salario, comissao, data_admissao, id_departamento)
VALUES
    (7, 'Elisa Nunes', 'Assistente', 3200, NULL, DATE '2023-04-03', 30);

INSERT INTO funcionario
    (id_funcionario, nome, cargo, salario, comissao, data_admissao, id_departamento)
VALUES
    (8, 'Hugo Lima', 'Assistente', 3400, 250, DATE '2025-01-08', 30);

COMMIT;

-- DDL: function que calcula um acréscimo percentual sem alterar a tabela.
CREATE OR REPLACE FUNCTION fn_valor_com_acrescimo (
    p_valor      IN NUMBER,
    p_percentual IN NUMBER
)
RETURN NUMBER
IS
BEGIN
    RETURN ROUND(p_valor * (1 + p_percentual / 100), 2);
END;
/

-- DDL: view com resumo salarial por departamento.
CREATE OR REPLACE VIEW vw_resumo_departamento AS
SELECT d.id_departamento,
       d.nome_departamento,
       COUNT(f.id_funcionario) AS quantidade_funcionarios,
       ROUND(AVG(f.salario), 2) AS salario_medio,
       SUM(f.salario) AS folha_mensal
FROM departamento d
JOIN funcionario f
  ON f.id_departamento = d.id_departamento
GROUP BY d.id_departamento, d.nome_departamento;

-- Relatório departamental — desafio integrado da Aula 06
-- Pré-requisito: execute primeiro Aula_06_Preparacao_Relatorio_Departamental.sql
-- para criar e carregar as tabelas, a function e a view usadas abaixo.

-- 1. Funcionários admitidos a partir de 01/01/2022.
-- WHERE filtra as linhas pela data antes de apresentá-las.
SELECT f.nome,
       f.cargo,
       TO_CHAR(f.data_admissao, 'DD/MM/YYYY') AS admissao
FROM funcionario f
WHERE f.data_admissao >= DATE '2022-01-01'
ORDER BY f.data_admissao, f.nome;

-- 2. Quantidade, menor e maior salário e folha por departamento.
-- Não há filtro de linhas nem de grupos nesta consulta.
SELECT d.id_departamento,
       d.nome_departamento,
       COUNT(f.id_funcionario) AS quantidade_funcionarios,
       MIN(f.salario) AS menor_salario,
       MAX(f.salario) AS maior_salario,
       SUM(f.salario) AS folha
FROM departamento d
JOIN funcionario f
  ON f.id_departamento = d.id_departamento
GROUP BY d.id_departamento, d.nome_departamento
ORDER BY folha DESC;

-- 3. Departamentos com pelo menos três funcionários e folha acima de 15.000.
-- HAVING filtra os grupos depois que COUNT e SUM são calculados.
SELECT d.id_departamento,
       d.nome_departamento,
       COUNT(f.id_funcionario) AS quantidade_funcionarios,
       MIN(f.salario) AS menor_salario,
       MAX(f.salario) AS maior_salario,
       SUM(f.salario) AS folha
FROM departamento d
JOIN funcionario f
  ON f.id_departamento = d.id_departamento
GROUP BY d.id_departamento, d.nome_departamento
HAVING COUNT(f.id_funcionario) >= 3
   AND SUM(f.salario) > 15000
ORDER BY folha DESC;

-- 4. Exibe comissão nula como 0 e calcula o salário com acréscimo de 5%.
-- NVL substitui NULL somente no resultado apresentado; a function calcula
-- o salário ajustado e não altera os dados armazenados.
SELECT f.nome,
       NVL(f.comissao, 0) AS comissao,
       f.salario,
       fn_valor_com_acrescimo(f.salario, 5) AS salario_com_acrescimo
FROM funcionario f
ORDER BY f.id_funcionario;

-- 5. Departamentos cuja média salarial, calculada pela view, supera 4.000.
-- WHERE filtra as linhas de resumo retornadas pela view.
SELECT v.id_departamento,
       v.nome_departamento,
       v.quantidade_funcionarios,
       v.salario_medio,
       v.folha_mensal
FROM vw_resumo_departamento v
WHERE v.salario_medio > 4000
ORDER BY v.salario_medio DESC;

# Simulado teórico — Reavaliação de Informática Aplicada a Aeronáutica

Este simulado cobre fundamentos de informática, Excel e aplicações aeronáuticas estudados no semestre. A reavaliação será totalmente teórica; responda sem executar tarefas em aplicativos. Nas questões numéricas, apresente o raciocínio e mantenha as unidades.

**Pontuação sugerida para este simulado:** questões 1 a 16 valem 0,5 ponto cada; questões 17 e 18 valem 1,0 ponto cada. **Total: 10,0 pontos.** A pontuação serve para a autoavaliação e não define a distribuição de pontos da prova oficial.

## Parte A — Questões objetivas

Assinale uma alternativa em cada questão.

### 1. Hardware e software

Qual alternativa classifica corretamente os itens?

A. CPU é hardware; Windows é software de sistema; Excel é software de aplicação.  
B. CPU é software; Windows é hardware; Excel é software de sistema.  
C. RAM é software de aplicação; Windows é hardware; Excel é hardware.  
D. SSD é software de sistema; Windows é aplicativo; uma planilha eletrônica é hardware.

### 2. Componentes do computador

Qual afirmação está correta?

A. A RAM guarda arquivos permanentemente, mesmo sem energia.  
B. A RAM mantém temporariamente dados e programas em uso; o SSD armazena dados de forma persistente.  
C. A GPU é responsável por armazenar todos os arquivos do computador.  
D. A CPU é usada apenas para exibir imagens na tela.

### 3. Armazenamento em nuvem

Qual descrição corresponde ao OneDrive?

A. Memória volátil que substitui a RAM.  
B. Sistema operacional que controla o processador.  
C. Serviço de armazenamento e sincronização de arquivos na nuvem.  
D. Componente físico que substitui a GPU.

### 4. Endereços de células

Em uma planilha, a célula `C5` corresponde a:

A. O cruzamento da coluna C com a linha 5.  
B. O cruzamento da coluna 5 com a linha C.  
C. A quinta planilha da pasta de trabalho.  
D. A terceira linha e a quinta coluna.

### 5. Dados e formatação

O que acontece quando uma célula recebe formato de moeda?

A. A fórmula da célula é substituída pelo símbolo da moeda.  
B. A apresentação do valor muda; a formatação, por si só, não altera o cálculo.  
C. O valor passa automaticamente a ser texto e não pode mais ser calculado.  
D. Todas as células da planilha passam a usar moeda.

### 6. Contagem de células preenchidas

O que retorna a fórmula `=CONT.VALORES(A2:A10)`?

A. A soma dos números no intervalo.  
B. O número de células vazias no intervalo.  
C. A quantidade de células não vazias no intervalo.  
D. O maior valor encontrado no intervalo.

### 7. Arredondamento numérico

Qual resultado é obtido por `=ARRED(12,345;2)`?

A. `12,35`  
B. `12,34`  
C. `12,345`  
D. `12`

### 8. Fórmulas e precedência no Excel

Considerando a precedência dos operadores no Excel, qual alternativa está correta?

A. `=-5^2` resulta em -25, pois a subtração é feita depois da potência.
B. `=-5^2` e `=-(5^2)` sempre produzem o mesmo resultado.  
C. `=-5^2` resulta em 25; `=-(5^2)` deixa explícito o resultado -25.
D. Uma fórmula do Excel não pode usar parênteses.

### 9. Referências de células

A fórmula `=A4*$B$1` é copiada uma linha para baixo. Qual resultado é esperado?

A. `=A4*$B$2`  
B. `=$A$4*$B$1`  
C. `=A5*$B$1`  
D. `=$A$5*B2`

### 10. Média e mediana

Em um conjunto de custos de manutenção, um serviço muito caro é um valor extremo. Qual afirmação é correta?

A. A média tende a ser afetada mais pelo valor extremo; a mediana costuma representar melhor o valor central nesse caso.  
B. A mediana sempre é igual ao maior valor.  
C. A média ignora valores extremos.  
D. Média e mediana são nomes diferentes para a mesma operação.

### 11. Conversão de unidades

Usando `1 ft = 0,3048 m`, quanto correspondem `12.000 ft`?

A. `365,76 m`  
B. `12.304,8 m`  
C. `22.222 m`  
D. `3.657,6 m`

### 12. Peso e balanceamento

Qual relação define o momento e o centro de gravidade de um conjunto de estações?

A. Momento = peso × braço; CG = peso total ÷ momento total.  
B. Momento = peso × braço; CG = momento total ÷ peso total.  
C. Momento = peso + braço; CG = MTOW - BEW.  
D. Momento = peso total; CG = braço ÷ peso.

### 13. Funções lógicas

Considere `=SE(E(B2<=100;C2="OK");"LIBERADO";"INTERDITADO")`. Se `B2` contém `95` e `C2` contém `VENCIDO`, qual será o resultado?

A. LIBERADO, porque B2 é menor que 100.  
B. LIBERADO, porque basta uma condição ser verdadeira.  
C. INTERDITADO, porque `E` exige que as duas condições sejam verdadeiras.  
D. #N/D, porque a função `E` não aceita texto.

### 14. Tratamento de erro e Formatação Condicional

Qual alternativa diferencia corretamente `SEERRO` da Formatação Condicional?

A. Ambos apenas alteram a cor da célula.  
B. `SEERRO` conta registros; Formatação Condicional soma valores.  
C. Formatação Condicional corrige erros de fórmula automaticamente.  
D. `SEERRO` retorna uma alternativa quando o cálculo falha; Formatação Condicional altera a aparência conforme uma regra.

### 15. Agregações condicionais

Qual alternativa diferencia `CONT.SE` de `SOMASE`?

A. `CONT.SE` conta ocorrências que atendem ao critério; `SOMASE` soma valores das linhas que atendem ao critério.  
B. `CONT.SE` localiza peças; `SOMASE` cria gráficos.  
C. `CONT.SE` soma valores; `SOMASE` conta células.  
D. As duas funções sempre retornam o número de linhas da planilha.

### 16. Busca em catálogos

Qual afirmação está correta?

A. `PROCV` pode procurar a chave em qualquer coluna da tabela sem restrições.  
B. `PROCX` usa um intervalo de pesquisa e outro de retorno; `PROCV` exige que a chave esteja na primeira coluna da matriz e usa `0`/`FALSO` para busca exata.  
C. `PROCX` só retorna valores que estão à direita da chave.  
D. `PROCV` não permite indicar uma coluna de retorno.

## Parte B — Questões abertas

### 17. Momento e centro de gravidade

Uma pesagem apresenta estas estações:

| Estação | Peso líquido | Braço |
| --- | ---: | ---: |
| 1 | 250 lb | 100 in |
| 2 | 100 lb | 150 in |
| 3 | 50 lb | 200 in |

Calcule o momento de cada estação, o peso total, o momento total e o CG. Registre as unidades dos resultados.

### 18. Gráficos e Tabela Dinâmica

A base da oficina contém Prefixo, Modelo, Sistema ATA, Tipo de Serviço, Mês e Custo Total. A equipe quer comparar a quantidade de falhas por sistema ATA, acompanhar a evolução mensal dos custos e resumir o custo por prefixo e tipo de serviço, com opção de filtrar por modelo da aeronave.

Indique o tipo de gráfico apropriado para comparar falhas por sistema e para acompanhar custos mês a mês. Depois, descreva onde colocaria `Prefixo`, `Tipo de Serviço` e `Custo Total` em uma Tabela Dinâmica, como filtraria por modelo e o que faria após acrescentar novas linhas à base.

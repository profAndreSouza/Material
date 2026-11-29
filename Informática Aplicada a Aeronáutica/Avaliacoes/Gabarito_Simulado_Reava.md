# Gabarito — Simulado teórico da reavaliação

Este gabarito corresponde ao [Simulado teórico](Simulado_Reava.md). As respostas abertas são exemplos do raciocínio esperado; outras respostas corretas e bem justificadas também podem receber crédito.

## Questões objetivas

| Questão | Resposta | Justificativa |
| ---: | :---: | --- |
| 1 | A | CPU é hardware, Windows é software de sistema e Excel é software de aplicação. |
| 2 | B | RAM é temporária e volátil; SSD/HDD mantém os dados armazenados. |
| 3 | C | OneDrive é um serviço de armazenamento e sincronização na nuvem. |
| 4 | A | Uma célula é identificada pela letra da coluna seguida do número da linha. |
| 5 | B | O formato muda a apresentação do valor, enquanto a fórmula define o cálculo. |
| 6 | C | `CONT.VALORES` conta as células não vazias do intervalo. |
| 7 | A | `ARRED(12,345;2)` arredonda o valor para duas casas decimais: `12,35`. |
| 8 | C | No Excel, a negação é avaliada antes da exponenciação. Parênteses explicitam se o sinal negativo pertence à base ou ao resultado. |
| 9 | C | A referência relativa `A4` avança para `A5`; `$B$1` mantém linha e coluna fixas. |
| 10 | A | Um valor extremo pode deslocar a média; a mediana é mais robusta a esse tipo de valor. |
| 11 | D | `12.000 × 0,3048 = 3.657,6 m`. |
| 12 | B | Momento é peso multiplicado pelo braço; CG é o momento total dividido pelo peso total. |
| 13 | C | A função `E` só é verdadeira quando as duas condições são verdadeiras. `C2="OK"` é falso. |
| 14 | D | `SEERRO` trata o resultado de um erro; a Formatação Condicional muda a apresentação visual da célula. |
| 15 | A | `CONT.SE` conta registros; `SOMASE` soma valores com base em um critério. |
| 16 | B | `PROCX` separa intervalo pesquisado e intervalo de retorno. `PROCV` procura na primeira coluna da matriz; `0` ou `FALSO` exige correspondência exata. |

## Questão 17 — Resposta esperada

- Estação 1: `250 × 100 = 25.000 lb·in`.
- Estação 2: `100 × 150 = 15.000 lb·in`.
- Estação 3: `50 × 200 = 10.000 lb·in`.
- Peso total: `250 + 100 + 50 = 400 lb`.
- Momento total: `25.000 + 15.000 + 10.000 = 50.000 lb·in`.
- Centro de gravidade: `50.000 ÷ 400 = 125 in`.

## Questão 18 — Resposta esperada

- Falhas por sistema ATA: gráfico de colunas ou barras, pois compara categorias.
- Custos por mês: gráfico de linhas, pois mostra a evolução ao longo do tempo.
- Tabela Dinâmica: `Prefixo` em **Linhas**, `Tipo de Serviço` em **Colunas** e `Custo Total` em **Valores**, resumido por soma.
- Inserir um segmentador para `Modelo` permite filtrar o resumo visualmente.
- Depois de acrescentar linhas à base, atualizar a Tabela Dinâmica para incluir os dados novos.

# Guia de estudos para a reavaliação

A reavaliação será **totalmente teórica** e abordará fundamentos de informática, Excel e aplicações aeronáuticas estudados no semestre. Prepare-se para explicar conceitos, comparar recursos, interpretar fórmulas e escolher a ferramenta adequada para situações de manutenção aeronáutica.

## Como organizar a revisão

- Revise os conceitos de cada aula e explique-os com suas próprias palavras, sem consultar o material.
- Ao estudar uma fórmula, identifique os dados de entrada, a operação ou condição e o significado do resultado.
- Relacione cada recurso a um uso: por exemplo, por que uma oficina consulta um catálogo por Part Number ou resume ordens de serviço.
- Quando comparar duas ferramentas, saiba dizer o que cada uma faz e em que situação é mais adequada.

## 1. Fundamentos de informática

### Hardware, software e sistema operacional

- **Hardware** é a parte física do computador. **Software** é o conjunto de programas e instruções que utiliza o hardware.
- **Software de sistema**, como o sistema operacional, administra os recursos do computador e permite que os aplicativos funcionem. **Software de aplicação**, como o Excel, executa tarefas específicas.
- **CPU** processa instruções e cálculos. **RAM** mantém temporariamente os dados e programas em uso; é volátil. **SSD ou HDD** guardam arquivos e programas mesmo quando o computador é desligado. **GPU** acelera a produção de imagens, especialmente modelos e desenhos 3D.
- Saiba diferenciar RAM de armazenamento: RAM é área de trabalho temporária; SSD/HDD é armazenamento persistente. Uma estação para consultar manuais e lançar ordens de serviço tem necessidades diferentes de uma estação para CAD, modelos 3D e grandes bases de dados.
- Organizar arquivos técnicos em pastas com nomes claros ajuda a localizar documentos e identificar a versão correta. O OneDrive oferece armazenamento em nuvem e sincronização; não é o mesmo que RAM nem substitui o armazenamento local. Salvar o trabalho periodicamente evita a perda de alterações.

### Noção complementar: computação quântica

Computadores clássicos representam dados com bits, que assumem 0 ou 1. Computadores quânticos usam qubits e propriedades como superposição e emaranhamento. A aula apresentou seu possível uso em problemas especializados de otimização e ciência dos materiais; essa tecnologia não substitui o computador de uso diário para aplicativos de escritório ou consulta a manuais.

## 2. Excel: planilhas, dados e fórmulas

### Estrutura e tipos de dados

Uma pasta de trabalho pode conter várias planilhas. Cada planilha tem linhas numeradas e colunas identificadas por letras; uma célula, como `B4`, é o cruzamento de uma linha com uma coluna. Uma fórmula deve começar com `=` e pode usar números, operadores e referências de células. A formatação de moeda, data ou porcentagem muda a apresentação do dado, enquanto a fórmula define o cálculo.

Operadores trabalhados: adição `+`, subtração `-`, multiplicação `*`, divisão `/` e exponenciação `^`. Use parênteses para deixar explícita a ordem desejada. No Excel, a negação é avaliada antes da exponenciação: `=-5^2` resulta em 25; `=-(5^2)` resulta em -25. [A documentação da Microsoft descreve a ordem dos operadores](https://support.microsoft.com/en-us/excel/the-order-in-which-excel-performs-operations-in-formulas).

### Funções matemáticas e estatísticas

| Função | O que faz | O que você deve saber |
| --- | --- | --- |
| `SOMA(intervalo)` | Soma valores | útil para totalizar custos, pesos, momentos ou horas. |
| `MÉDIA(intervalo)` | Calcula a média aritmética | Um valor extremo pode puxar a média para cima ou para baixo. |
| `MED(intervalo)` | Calcula a mediana | é o valor central após ordenar os dados e costuma ser menos afetada por valores extremos. |
| `MÍNIMO` / `MÁXIMO` | Identifica o menor ou o maior valor | Resumem limites observados em um conjunto de dados. |
| `CONT.VALORES(intervalo)` | Conta células preenchidas | Diferencia quantidade de registros de uma soma numérica. |
| `ARRED(valor; casas)` | Arredonda um resultado | Use o número de casas adequado à precisão solicitada. |

## 3. Referências, conversões e peso e balanceamento

### Referências relativas e absolutas

- Uma referência **relativa**, como `A4`, ajusta-se quando a fórmula é copiada para outra linha ou coluna.
- Uma referência **absoluta**, como `$B$1`, mantém fixas a coluna e a linha. Use-a para um fator de conversão ou parâmetro constante usado em várias linhas. A tecla `F4` alterna os tipos de referência na fórmula.
- Exemplo conceitual: `=A4*$B$1` multiplica cada valor da coluna A pelo mesmo fator guardado em B1.

### Conversões de unidades trabalhadas

| Conversão | Fator de multiplicação |
| --- | ---: |
| Pés (`ft`) para metros (`m`) | `0,3048` |
| Nós (`kt`) para quilômetros por hora (`km/h`) | `1,852` |
| Libras (`lb`) para quilogramas (`kg`) | `0,453592` |
| Galões americanos (`US Gal`) para litros (`L`) | `3,78541` |
| `psi` para bar | `0,0689476` |

Ao converter, use o fator correspondente à unidade de entrada e mantenha a referência do fator fixa quando copiar a fórmula.

### Peso, momento e centro de gravidade

- **Peso líquido na balança** = leitura bruta - tara calibrada.
- **Momento** = peso × braço da estação. O braço representa a distância de referência usada para a posição da carga.
- **Peso total** = soma dos pesos das estações. **Momento total** = soma dos momentos.
- **Centro de gravidade (CG)** = momento total ÷ peso total. O resultado localiza o CG em relação ao datum/referência usada pela planilha.
- **EWCG** é o centro de gravidade do avião vazio. **BEW** é o peso básico vazio. **Carga útil disponível** = MTOW homologado - BEW.
- Em uma alteração, o item removido subtrai peso e momento; o item instalado acrescenta peso e momento. Mantenha sinal e unidade coerentes.

### Outras fórmulas aeronáuticas vistas em aula

- Pressão dinâmica: `q = 0,5 × ρ × V²`, em que `ρ` é a densidade e `V` é a velocidade.
- Gradiente ISA: `T = 15 - 0,0065 × h` quando `h` está em metros. Para altitude em pés, use a forma aproximada trabalhada no exercício: `T = 15 - 0,00198 × h`.
- Confirme sempre as unidades antes de substituir valores. Uma fórmula pode estar escrita corretamente e ainda produzir resultado errado se misturar unidades incompatíveis.

## 4. Lógica, condições e alertas

O Excel compara valores usando `=`, `>`, `<`, `>=`, `<=` e `<>` (diferente). Um teste lógico resulta em VERDADEIRO ou FALSO.

| Recurso | Sintaxe | Interpretação |
| --- | --- | --- |
| `SE` | `=SE(teste; valor_se_verdadeiro; valor_se_falso)` | Escolhe uma resposta conforme uma condição. |
| `E` | `=E(condição1; condição2; ...)` | Retorna VERDADEIRO somente quando todas as condições são verdadeiras. |
| `OU` | `=OU(condição1; condição2; ...)` | Retorna VERDADEIRO quando pelo menos uma condição é verdadeira. |
| `SEERRO` | `=SEERRO(cálculo; alternativa)` | Apresenta uma alternativa quando o cálculo retorna um erro. |

Um `SE` pode ser colocado dentro de outro `SE` para classificar mais de duas situações. Por exemplo, um controle pode classificar horas de inspeção como normal, em alerta ou vencido. Observe a ordem das condições para que cada faixa seja avaliada corretamente.

A **formatação condicional** muda a aparência de uma célula quando uma regra é satisfeita. Ela pode destacar visualmente um resultado como "LIBERADO" ou "VENCIDO"; não substitui a fórmula que calcula o status.

## 5. Contagens, somas e buscas

### Agregações condicionais

- `CONT.SE(intervalo; critério)` conta os registros que atendem a um critério, como a quantidade de ordens de serviço com status "ABERTA".
- `SOMASE(intervalo_critério; critério; intervalo_soma)` soma valores somente nas linhas que atendem ao critério, como o custo de peças de determinado sistema.
- O intervalo testado e o intervalo somado devem corresponder às mesmas linhas. O critério pode ser um texto, número, condição ou referência a outra célula.

### Busca de peças e dados

- **PROCX** procura uma chave em um intervalo e retorna o dado correspondente de outro intervalo. A coluna de retorno pode estar em qualquer posição em relação à coluna pesquisada.
- **PROCV** procura a chave na primeira coluna da matriz indicada e retorna um valor em uma coluna à direita, identificada pelo número do índice da coluna. `0` ou `FALSO` indica correspondência exata.
- Em buscas de Part Number (PN), a chave deve estar escrita de forma consistente. Um resultado `#N/D` normalmente indica que a correspondência não foi encontrada.
- Saiba explicar como uma busca preenche automaticamente descrição, localização ou preço a partir de um catálogo, evitando redigitação manual.

## 6. Gráficos e tabelas dinâmicas

### Escolha de gráfico

| Tipo | Uso principal | Exemplo aeronáutico |
| --- | --- | --- |
| Colunas ou barras | Comparar categorias | Falhas por sistema ATA ou horas por aeronave. |
| Linhas | Acompanhar mudanças ao longo do tempo | Custo mensal ou consumo ao longo dos meses. |
| Dispersão (`X, Y`) | Examinar a relação entre duas variáveis numéricas | Velocidade e consumo, ou altitude e temperatura. |

Um gráfico técnico deve ter título claro, eixos identificados com grandezas/unidades e escala que permita interpretar os dados. Uma linha de tendência ajuda a visualizar a tendência entre variáveis. Evite efeitos 3D e elementos que dificultem a leitura.

### Tabelas dinâmicas e segmentadores

Uma Tabela Dinâmica resume uma base organizada sem criar uma fórmula para cada agrupamento. Saiba explicar os quatro campos:

- **Linhas:** categorias listadas verticalmente, como prefixos.
- **Colunas:** categorias que cruzam os grupos, como tipos de serviço.
- **Valores:** medida resumida por soma, média ou contagem.
- **Filtros:** critérios que limitam os registros considerados.

Um **segmentador** (*slicer*) é um filtro visual interativo. Se a base de origem mudar, a Tabela Dinâmica precisa ser atualizada. Cabeçalhos consistentes e ausência de linhas totalmente vazias no meio da base ajudam o Excel a reconhecer todos os registros.

## 7. Perguntas de autoavaliação

Tente responder sem consultar o material:

1. Qual é a diferença entre hardware, software de sistema e software de aplicação? Qual é a diferença entre RAM e SSD?
2. O que representam as linhas, as colunas e as células de uma planilha?
3. O que muda quando uma célula recebe um formato de moeda? O valor usado no cálculo também muda?
4. Por que uma fórmula começa com `=` e qual a diferença entre referência relativa e absoluta?
5. Qual é a diferença entre média e mediana quando há um custo de manutenção muito acima dos demais?
6. Se peso líquido e braço são conhecidos, como se calcula o momento? Como os momentos e pesos totais determinam o CG?
7. Quando se usa `SE`, `E` ou `OU`? O que a formatação condicional acrescenta ao resultado?
8. Como distinguir o trabalho de `CONT.SE` do trabalho de `SOMASE`?
9. Qual é uma limitação importante do `PROCV` em comparação com `PROCX`? Por que a busca deve ser exata em um catálogo de peças?
10. Quando escolher um gráfico de linhas em vez de um gráfico de colunas? Quando um gráfico de dispersão é mais adequado?
11. Em uma Tabela Dinâmica, onde se colocam as categorias, as medidas e os filtros? Para que serve um segmentador?
12. Por que uma Tabela Dinâmica pode não refletir uma alteração feita na base imediatamente?

## 8. Roteiro final de revisão

1. **Aula 1:** fundamentos de informática e hardware.
2. **Aulas 5 a 9:** fórmulas, precedência, estatística básica, referências, conversões, peso e balanceamento, lógica e alertas.
3. **Aulas 10 a 13:** agregações condicionais, buscas, gráficos e Tabelas Dinâmicas.
4. **Aula 14:** use o simulado integrado como lista de verificação conceitual dos tópicos de Excel.
5. Finalize respondendo às perguntas de autoavaliação. Revise os temas que você não consegue explicar com clareza.

## Materiais de preparação

- [Simulado teórico da reavaliação](Simulado_Reava.md)

## Materiais do semestre

- [Plano de ensino e cronograma](../README.md)
- **Aula 1:** [Aula 1](../Aulas/Aula_01.md).
- **Aulas 5 a 9:** [Aula 5](../Aulas/Aula_05.md), [Aula 6](../Aulas/Aula_06.md), [Aula 7](../Aulas/Aula_07.md), [Aula 8](../Aulas/Aula_08.md), [Aula 9](../Aulas/Aula_09.md).
- **Aulas 10 a 14:** [Aula 10](../Aulas/Aula_10.md), [Aula 11](../Aulas/Aula_11.md), [Aula 12](../Aulas/Aula_12.md), [Aula 13](../Aulas/Aula_13.md), [Aula 14](../Aulas/Aula_14.md).
- [Exercícios de fixação](../Exercicios/Exercicios_Fixacao.xlsx)
- [Lista de exercícios de PROCV](../Exercicios/Lista_Exercicios_PROCV_Aeronautica.pdf)
- [Tabela Dinâmica aeronáutica](../Exercicios/Tabela_Dinamica_Aeronautica.xlsx)

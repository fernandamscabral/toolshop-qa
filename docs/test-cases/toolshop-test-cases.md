# 1.4 — Casos de teste orientados a dados

**Aplicação:** [Toolshop Web v4](https://v4.practicesoftwaretesting.com/#/) · **Perfil:** visitante sem autenticação

Cada linha de massa corresponde a uma execução independente. Restabeleça as pré-condições antes de cada linha e substitua os parâmetros entre `< >` pelos valores da tabela correspondente. Os valores em dólares americanos (US$) usam ponto decimal, como na loja.

## CT01 — Filtrar e ordenar produtos antes de uma nova pesquisa

**Objetivo:** verificar se a ordenação preserva os produtos da categoria e se uma nova pesquisa encontra um produto de outra categoria sem manter o filtro anterior.

**Riscos:** R01 e R02 (cobertura parcial por categoria).  
**Técnicas:** particionamento de equivalência e transição de estados.  
**Pré-condições:** catálogo na primeira página, sem pesquisa, filtros ou ordenação selecionados.

| Nº | Passo | Resultado esperado |
|---|---|---|
| 1 | Marcar a categoria `<categoria>` nos filtros. | A lista contém somente os produtos de `<sequencia_esperada>`, sem exigir ordem nesta etapa. |
| 2 | Selecionar `<ordenacao>` no controle de ordenação. | A categoria continua marcada. Os mesmos produtos aparecem na ordem e com os preços de `<sequencia_esperada>`. |
| 3 | Sem limpar o filtro, pesquisar por `<termo>`. | O filtro de categoria fica desmarcado. A lista apresenta apenas `<produto_esperado>`. |

### MT-CT01 — Categorias, ordenação e pesquisa

| ID | categoria | ordenacao | sequencia_esperada | termo | produto_esperado |
|---|---|---|---|---|---|
| CT01-01 | Sander | Price (High - Low) | Random Orbit Sander (100.79) → Belt Sander (73.59) → Sheet Sander (58.48) | Cut | Bolt Cutters |
| CT01-02 | Drill | Price (Low - High) | Cordless Drill 12V (46.50) → Cordless Drill 24V (66.54) → Cordless Drill 18V (119.24) → Cordless Drill 20V (125.23) | Combination | Combination Pliers |

**Base da expectativa:** os critérios AC4, AC5 e AC7 de *Product Overview* definem pesquisa de 3 a 40 caracteres, limpeza dos filtros após pesquisa válida, restrição por categoria e ordenação. As sequências derivam dos preços do catálogo. Os resultados específicos dependem dos nomes cadastrados e da pesquisa por nome da v4. Cada termo corresponde a um único produto na massa de referência. Se o catálogo mudar, reconfirme a massa antes de avaliar uma divergência.

## CT02 — Respeitar a quantidade mínima ao decrementar

**Objetivo:** verificar o decremento no limite inferior de uma unidade e no valor imediatamente acima dele.

**Risco:** R05.  
**Técnica:** análise de valor limite.  
**Pré-condições:** página de detalhes de `<produto>` aberta, com o produto disponível para compra e a quantidade padrão de uma unidade.

| Nº | Passo | Resultado esperado |
|---|---|---|
| 1 | Manter a quantidade padrão ou usar o botão de incremento até atingir `<quantidade_inicial>`. | O campo exibe `<quantidade_inicial>`. |
| 2 | Acionar o botão de decremento uma vez. | O campo exibe `<quantidade_esperada>`, respeitando o mínimo de uma unidade. |

### MT-CT02 — Fronteira inferior da quantidade

| ID | produto | quantidade_inicial | quantidade_esperada |
|---|---|---|---|
| CT02-01 | Combination Pliers | 1 | 1 |
| CT02-02 | Combination Pliers | 2 | 1 |

**Base da expectativa:** os critérios AC2 a AC5 de *Product Detail* definem a quantidade inicial e o comportamento dos controles de incremento e decremento.

## CT03 — Recalcular o carrinho após editar a quantidade

**Objetivo:** verificar se a edição preserva o preço unitário e atualiza o subtotal e o total da compra.

**Riscos:** R08 e R09.  
**Técnica:** transição de estados, com conferência independente dos valores em centavos.  
**Pré-condições:** partir de um carrinho vazio e adicionar somente `<produto>` com `<quantidade_inicial>` unidades.

| Nº | Passo | Resultado esperado |
|---|---|---|
| 1 | Abrir o carrinho e conferir o item. | A única linha apresenta `<produto>`, quantidade `<quantidade_inicial>` e preço unitário de US$ `<preco_unitario>`. O subtotal e o total são de US$ `<total_inicial>`. |
| 2 | Substituir a quantidade por `<nova_quantidade>` e sair do campo. | O carrinho mantém `<nova_quantidade>` e o preço unitário de US$ `<preco_unitario>`. |
| 3 | Conferir o subtotal da linha e o total do carrinho. | Ambos são de US$ `<total_esperado>`. |

### MT-CT03 — Alterações de quantidade e valores em US$

| ID | produto | preco_unitario | quantidade_inicial | total_inicial | nova_quantidade | total_esperado |
|---|---|---|---|---|---|---|
| CT03-01 | Combination Pliers | 14.15 | 1 | 14.15 | 2 | 28.30 |
| CT03-02 | Bolt Cutters | 48.41 | 2 | 96.82 | 3 | 145.23 |

**Base da expectativa:** o critério AC2 de *Checkout – Cart Review* prevê o recálculo após edição. Multiplique o preço unitário em centavos pela quantidade. Como há apenas um item, o total deve coincidir com o subtotal.

## Referências da versão 4

- [Histórias de usuário e critérios de aceitação](https://github.com/testsmith-io/practice-software-testing/blob/main/docs/user-stories/v4.md)
- [Categorias, nomes e preços de referência](https://github.com/testsmith-io/practice-software-testing/blob/main/sprint4/API/database/seeders/toolshop-data.sql)
- [Implementação da pesquisa por nome](https://github.com/testsmith-io/practice-software-testing/blob/main/sprint4/API/app/Http/Controllers/ProductController.php)
- [Matriz de riscos](../risk-matrix/toolshop-risk-matrix.xlsx)

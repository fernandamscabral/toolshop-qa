# language: pt

Funcionalidade: Integridade dos dados da compra no carrinho
  Como consumidor da loja de ferramentas
  Quero conferir os produtos, as quantidades e os valores do carrinho
  Para decidir se posso prosseguir com a compra

  Contexto:
    Dado que acesso o Toolshop Web v4 como visitante com o carrinho vazio

  @GH01 @R04 @R05 @R06 @R09
  Esquema do Cenário: <id> - Preservar o nome e o preço do produto até o carrinho
    Quando localizo "<produto>" no catálogo
    Então o cartão no catálogo deve exibir o nome "<produto>" e o preço de US$ <preco_unitario>
    Quando abro os detalhes desse produto
    Então os detalhes devem exibir o nome "<produto>" e o preço unitário de US$ <preco_unitario>
    Quando seleciono a quantidade <quantidade>
    E adiciono o produto ao carrinho
    E abro o carrinho
    Então a única linha do carrinho deve exibir o nome "<produto>" e o preço unitário de US$ <preco_unitario>
    E a quantidade deve ser <quantidade>
    E o subtotal deve ser US$ <total>
    E o total do carrinho deve ser US$ <total>

    Exemplos: MT-GH01
      | id      | produto            | preco_unitario | quantidade | total |
      | GH01-01 | Combination Pliers | 14.15          | 1          | 14.15 |
      | GH01-02 | Bolt Cutters       | 48.41          | 2          | 96.82 |

  @GH02 @R08 @R09
  Esquema do Cenário: <id> - Remover um produto e preservar o item restante
    Dado que adiciono 1 unidade de "Combination Pliers" a US$ 14.15
    E adiciono 2 unidades de "Bolt Cutters" a US$ 48.41 cada
    E o total inicial do carrinho é US$ 110.97
    Quando removo "<produto_removido>" do carrinho
    Então "<produto_removido>" não deve constar no carrinho
    E somente "<produto_restante>" deve permanecer no carrinho
    E sua quantidade deve ser <quantidade>
    E seu preço unitário deve ser US$ <preco_unitario>
    E seu subtotal deve ser US$ <total>
    E o total do carrinho deve ser US$ <total>

    Exemplos: MT-GH02
      | id      | produto_removido   | produto_restante   | quantidade | preco_unitario | total |
      | GH02-01 | Combination Pliers | Bolt Cutters       | 2          | 48.41          | 96.82 |
      | GH02-02 | Bolt Cutters       | Combination Pliers | 1          | 14.15          | 14.15 |

  # O agrupamento de inclusões repetidas em uma única linha
  # é um comportamento observado na v4, não especificado
  # nos critérios de aceitação oficiais.
  @GH03 @R07 @R09
  Esquema do Cenário: <id> - Acumular as quantidades do mesmo produto
    Dado que adiciono "<produto>" ao carrinho com a quantidade <quantidade_inicial>
    E o preço unitário é US$ <preco_unitario>
    Quando adiciono novamente "<produto>" com a quantidade <quantidade_adicional>
    E abro o carrinho
    Então a quantidade acumulada de "<produto>" deve ser <quantidade_final>
    E o preço unitário deve permanecer em US$ <preco_unitario>
    E o subtotal do produto deve ser US$ <total>
    E o total do carrinho deve ser US$ <total>
    E as inclusões de "<produto>" devem aparecer em uma única linha

    Exemplos: MT-GH03
      | id      | produto            | quantidade_inicial | quantidade_adicional | quantidade_final | preco_unitario | total  |
      | GH03-01 | Combination Pliers | 1                  | 1                    | 2                | 14.15          | 28.30  |
      | GH03-02 | Bolt Cutters       | 1                  | 2                    | 3                | 48.41          | 145.23 |

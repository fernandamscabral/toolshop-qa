# Registro de defeitos — Toolshop Web v4

## BUG-001

**Total do carrinho fica US$ 0,01 abaixo do subtotal ao alterar a quantidade de Bolt Cutters de 2 para 3**

| Campo | Informação |
|---|---|
| Status | Aberto — reprodução confirmada |
| Severidade | Média |
| Identificação | Fernanda Cabral em 31/12/2026 |
| Ambiente | [Toolshop Web v4](https://v4.practicesoftwaretesting.com/#/) em ambiente público, Google Chrome 159.0.8154.113 (Official Build) (arm64) no macOS Tahoe 26.6.2 |
| Funcionalidade | Carrinho de compras — recálculo do total após edição da quantidade |
| Risco relacionado | [R09 — Cálculo de subtotais e do total do carrinho](../risk-matrix/toolshop-risk-matrix.xlsx) |
| Origem | [CT03 — Recálculo do carrinho](../test-cases/toolshop-test-cases.md#ct03--recalcular-o-carrinho-após-editar-a-quantidade), massa MT-CT03, [execução CT03-02](../test-execution/toolshop-test-execution.md#sessão-1--casos-tradicionais) |

### Pré-condições

Visitante sem autenticação, carrinho vazio e produto Bolt Cutters disponível por US$ 48,41 a unidade.

### Passos para reprodução

1. Abrir os detalhes de Bolt Cutters e selecionar 2 unidades.
2. Adicionar o produto ao carrinho e abrir o carrinho.
3. Conferir que há somente uma linha e que o subtotal e o total são de US$ 96,82.
4. Alterar a quantidade de 2 para 3 no carrinho e sair do campo.
5. Comparar o subtotal da linha com o total do carrinho.

### Resultado esperado

O subtotal e o total devem ser iguais a US$ 145,23 (3 × US$ 48,41), pois o carrinho contém apenas esse produto.

### Resultado obtido

O carrinho manteve a quantidade de 3 unidades e o preço unitário de US$ 48,41. O subtotal exibido foi de **US$ 145,23**, mas o total do carrinho foi de **US$ 145,22**.

### Frequência de reprodução

**3 ocorrências em 3 tentativas** com a mesma massa de dados. A divergência ocorreu na execução gravada CT03-02 e em duas reproduções manuais independentes, realizadas sem gravação para confirmar o defeito.

### Impacto e justificativa da severidade

O consumidor vê dois valores diferentes para a mesma compra, o que dificulta a conferência do pedido. A severidade é média porque a inconsistência afeta um valor financeiro, mas a diferença observada foi de US$ 0,01 e a edição da quantidade permaneceu disponível. Não foram avaliados efeitos sobre o pagamento ou a emissão da fatura.

### Evidências

- [Gravação da sessão 1](https://drive.google.com/file/d/1dpKp6KPzLkDnOPBYocPQNWLWvk0oWgE9/view?usp=sharing) — CT03-02 a partir de 09:08, com a divergência visível em 10:12.
- [Captura de tela do subtotal e do total do carrinho](../evidence/BUG-001-cart-total-mismatch.png)

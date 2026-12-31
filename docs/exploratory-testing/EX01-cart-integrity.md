# 1.7 — EX01 — Integridade e recuperação do carrinho

## Carta de teste exploratório

**Aplicação:** [Toolshop Web v4](https://v4.practicesoftwaretesting.com/#/)  
**Duração planejada:** 30 a 40 minutos

**Missão:** Explorar como o carrinho preserva itens, quantidades e valores durante alterações sucessivas, combinações de produtos e interrupções da navegação.

**Perspectiva das [personas](../personas/toolshop-personas.pdf):** Robert Mitchell precisa retomar uma compra de materiais entre atendimentos sem perder itens ou alterar custos. Para Emily Carter, também importa conseguir corrigir a seleção e conferir o total antes de comprar.

**[Riscos associados](../risk-matrix/toolshop-risk-matrix.xlsx):** R05 (seleção de quantidade), R06 (inclusão), R07 (inclusão repetida), R08 (edição e remoção), R09 (valores monetários) e R10 (recuperação na mesma sessão).

**Escopo:** Seleção de quantidades, inclusão, edição, remoção, cálculos e recuperação do carrinho na mesma sessão.

**Fora de escopo:** Pagamento, confirmação do pedido, alterações de conta, testes de carga e mudanças permanentes em dados compartilhados.

## Checklist de heurísticas

Escolha as perguntas conforme o que surgir na sessão. Marque os temas explorados, independentemente do resultado. A ordem e a cobertura são livres.

- [ ] O indicador de quantidade corresponde ao conteúdo do carrinho após inclusões repetidas ou de itens diferentes?
- [ ] Ao editar ou excluir um item, os demais preservam seus dados?
- [ ] Como o campo de quantidade reage ao mínimo e a entradas manuais inválidas? É fácil corrigir a seleção?
- [ ] Os preços unitários, subtotais e o total conferem até o centavo?
- [ ] Caminhos diferentes para montar a mesma compra produzem os mesmos itens, quantidades e valores?
- [ ] O que permanece após voltar ao catálogo, usar o histórico ou recarregar a aba?
- [ ] O carrinho comunica claramente o resultado das alterações e a ausência de itens?

## Oportunidades de investigação

- Uma unidade de Combination Pliers e uma de Bolt Cutters somam US$ 62,56 pelos preços de referência de US$ 14,15 e US$ 48,41. Como esse total se comporta ao variar a ordem de inclusão?
- Três unidades de Bolt Cutters a US$ 48,41 somam US$ 145,23. Há diferença entre editar a quantidade e repetir a inclusão?
- Como o carrinho inicialmente vazio se compara ao estado após remover o último produto?
- Quais alterações permanecem ao atualizar a mesma aba e retomar a compra na mesma sessão?

## Registro da sessão

| Identificação | Preenchimento |
|---|---|
| Responsável pela execução e data | |
| Sistema operacional e versão | |
| Navegador e versão | |
| Início, término e duração efetiva | |
| Link da gravação | |

Registre as situações relevantes com IDs sequenciais a partir de `EX01-01`. Quando a expectativa for uma hipótese, identifique-a como tal. Use os [critérios da versão 4](https://github.com/testsmith-io/practice-software-testing/blob/main/docs/user-stories/v4.md) quando aplicáveis.

| ID | Tempo no vídeo | Situação e dados | Expectativa | Resultado obtido | Avaliação | Evidência |
|---|---|---|---|---|---|---|
| | | | | | | |

## Defeitos encontrados

Mantenha as observações na tabela da sessão. Relacione aqui apenas o ID da situação ao ID do defeito confirmado.

Use uma sequência única para testes estruturados e exploratórios (`BUG-001`, `BUG-002` etc.). Reutilize o mesmo ID para novas ocorrências do mesmo defeito. Centralize os relatos completos em `docs/defects/toolshop-defects.md`, criado somente após a confirmação do primeiro defeito.

## Conclusão

- Áreas exploradas e principais observações:
- Oportunidades de melhoria:
- Pontos pendentes ou não explorados:


# 1.7 — EX02 — Descoberta e consistência do catálogo

## Carta de teste exploratório

**Aplicação:** [Toolshop Web v4](https://v4.practicesoftwaretesting.com/#/)  
**Duração planejada:** 25 a 30 minutos

**Missão:** Explorar como o consumidor encontra, restringe, ordena e consulta produtos. Investigar a coerência entre os critérios selecionados, os resultados apresentados e as informações nos detalhes.

**Perspectiva das [personas](../personas/toolshop-personas.pdf):** Emily Carter procura uma ferramenta sem conhecer necessariamente o nome completo e precisa comparar alternativas. Robert Mitchell precisa localizar rapidamente produtos específicos para um serviço.

**[Riscos associados](../risk-matrix/toolshop-risk-matrix.xlsx):** R01 (pesquisa), R02 (filtros), R03 (ordenação durante a paginação) e R04 (informações no catálogo e nos detalhes).

**Escopo:** Pesquisa, categorias, filtros, ordenação, paginação, consulta de detalhes e retorno à listagem.

**Fora de escopo:** Autenticação, gestão de favoritos, aluguel de equipamentos e finalização da compra.

## Checklist de heurísticas

Escolha as perguntas conforme o que surgir na sessão. Marque os temas explorados, independentemente do resultado. A ordem e a cobertura são livres.

- [ ] É possível localizar uma ferramenta com nomes parciais, completos ou compostos?
- [ ] Como a busca orienta o consumidor diante de termos curtos ou sem correspondência?
- [ ] Os produtos refletem as categorias e marcas selecionadas, combinadas ou removidas?
- [ ] Depois de uma nova busca, os controles visíveis correspondem à lista apresentada?
- [ ] A ordem por nome ou preço se mantém entre páginas, sem repetições ou omissões?
- [ ] Nome, preço, marca e categoria são coerentes entre a listagem e os detalhes disponíveis?
- [ ] As descrições ajudam a distinguir opções semelhantes? É fácil retomar a comparação ao voltar à lista?

## Oportunidades de investigação

- Após filtrar por Hammer e pesquisar por `Cut`, que conjunto de produtos aparece ao ordenar por preço? O que os controles indicam?
- Ao mudar de página com a ordenação ativa, como se comparam os últimos produtos de uma página e os primeiros da seguinte?
- Que diferenças surgem entre as buscas por `Combination` e `Combination Pliers`? Distinguir relevância percebida de descumprimento de um critério documentado.
- Como a interface responde a `Cu` e `Cut`, imediatamente abaixo e no mínimo documentado de três caracteres?

## Registro da sessão

| Identificação | Preenchimento |
|---|---|
| Responsável pela execução e data | |
| Sistema operacional e versão | |
| Navegador e versão | |
| Início, término e duração efetiva | |
| Link da gravação | |

Registre as situações relevantes com IDs sequenciais a partir de `EX02-01`. Quando a expectativa for uma hipótese, identifique-a como tal. Use os [critérios da versão 4](https://github.com/testsmith-io/practice-software-testing/blob/main/docs/user-stories/v4.md) quando aplicáveis.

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


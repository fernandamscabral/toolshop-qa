# 1.6 — Registro de execução dos testes estruturados

**Aplicação:** [Toolshop Web v4](https://v4.practicesoftwaretesting.com/#/)

| Identificação | Sessão 1 — Casos tradicionais | Sessão 2 — Cenários Gherkin |
|---|---|---|
| Responsável pela execução | Fernanda Cabral | |
| Data | 31/12/2026 | |
| Início da gravação | 01h39 | |
| Vídeo | [Vídeo 1 — Casos tradicionais][video-1] | |
| Sistema operacional e versão | macOS Tahoe 26.6.2 | |
| Navegador e versão | Google Chrome 159.0.8154.113 (Official Build) (arm64)  | |
| Versão do repositório (commit) | [`f046714`](https://github.com/fernandamscabral/toolshop-qa/commit/f0467142b5904e424944773f9f58f2918f82dead) | |

## Execuções

Cada ID identifica uma execução independente e corresponde a uma linha da massa de dados dos [casos de teste tradicionais](../test-cases/toolshop-test-cases.md) ou dos [exemplos Gherkin](../gherkin/cart-integrity.feature). Cada execução parte das pré-condições da respectiva linha e compara o resultado obtido com o esperado na especificação.

Os status são **Não executado**, **Aprovado**, **Reprovado** ou **Bloqueado**. Em caso de bloqueio, o registro inclui o motivo. As evidências indicam o vídeo da sessão e o instante de início da execução. Capturas de tela complementam a gravação quando ajudam a demonstrar uma ocorrência.

### Sessão 1 — Casos tradicionais

Os tempos indicam o início aproximado de cada execução na gravação (min:seg).

| ID da execução | Resultado obtido | Status | Evidência e tempo no vídeo | Defeito relacionado |
|---|---|---|---|---|
| CT01-01 | Os três produtos de Sander foram ordenados por preço decrescente. A pesquisa por `Cut` desmarcou a categoria e retornou apenas Bolt Cutters. | Aprovado | [Vídeo 1][video-1] — 02:25 | — |
| CT01-02 | Os quatro produtos de Drill foram ordenados por preço crescente. A pesquisa por `Combination` desmarcou a categoria e retornou apenas Combination Pliers. | Aprovado | [Vídeo 1][video-1] — 03:50 | — |
| CT02-01 | A quantidade de Combination Pliers permaneceu em 1 após acionar o decremento. | Aprovado | [Vídeo 1][video-1] — 05:47 | — |
| CT02-02 | A quantidade de Combination Pliers passou de 2 para 1 após um decremento. | Aprovado | [Vídeo 1][video-1] — 06:35 | — |
| CT03-01 | Ao alterar a quantidade de Combination Pliers de 1 para 2, o preço unitário permaneceu em US$ 14,15. O subtotal e o total passaram de US$ 14,15 para US$ 28,30. | Aprovado | [Vídeo 1][video-1] — 07:54 | — |
| CT03-02 | Ao alterar a quantidade de Bolt Cutters de 2 para 3, o preço unitário permaneceu em US$ 48,41. O subtotal foi de US$ 145,23 e o total do carrinho foi de US$ 145,22. | Reprovado | [Vídeo 1][video-1] — 09:08 (início) e 10:12 (divergência) · [Captura de tela](../evidence/BUG-001-cart-total-mismatch.png) | [BUG-001](../defects/toolshop-defects.md#bug-001) |

### Sessão 2 — Cenários Gherkin

| ID da execução | Resultado obtido | Status | Evidência e tempo no vídeo | Defeito relacionado |
|---|---|---|---|---|
| GH01-01 | | Não executado | | |
| GH01-02 | | Não executado | | |
| GH02-01 | | Não executado | | |
| GH02-02 | | Não executado | | |
| GH03-01 | | Não executado | | |
| GH03-02 | | Não executado | | |

## Observações e defeitos

Cada observação identifica a execução de origem. Os IDs dos defeitos confirmados remetem aos relatos completos no [registro centralizado de defeitos](../defects/toolshop-defects.md).

**CT03-02** — Aos 10:12 do [Vídeo 1][video-1], o total do carrinho ficou US$ 0,01 abaixo do subtotal do único item (3 × US$ 48,41). A divergência foi confirmada e registrada como [BUG-001](../defects/toolshop-defects.md#bug-001).

[video-1]: https://drive.google.com/file/d/1dpKp6KPzLkDnOPBYocPQNWLWvk0oWgE9/view?usp=sharing


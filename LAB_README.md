---
id: __ID__
title: "__TITLE__"
status: planejado            # planejado | em-andamento | concluido | arquivado
concept: "TODO: uma frase com o conceito testado"
services: [TODO]
mcp_servers: [aws-documentation, aws-pricing]
region: us-east-1
iac: cloudformation          # cloudformation | cdk | nenhum
cost_estimate_usd: null      # preencher na fase 0, antes de qualquer deploy
cost_actual_usd: null        # preencher depois do teardown
created: __DATE__
last_run: null
tags: [TODO]
---

# Lab __NN__: __TITLE__

> TODO: uma linha que resume o lab para quem chega pelo índice.

## Brief

| | |
|---|---|
| **Pergunta** | TODO: o que queremos descobrir? |
| **Hipótese** | TODO: o que achamos que vai acontecer? |
| **Por que importa** | TODO: em que situação real isso ajuda? |
| **Critério de sucesso** | TODO: como saberemos que respondemos a pergunta? |
| **Fora do escopo** | TODO: o que o lab não vai testar |

## Casos de uso reais

Pelo menos 5 cenários de negócio concretos em que esta arquitetura resolve um problema real.

| # | Caso | Problema | Como este lab resolve | O que mudar no lab |
|---|---|---|---|---|
| 1 | TODO | TODO | TODO | TODO |
| 2 | TODO | TODO | TODO | TODO |
| 3 | TODO | TODO | TODO | TODO |
| 4 | TODO | TODO | TODO | TODO |
| 5 | TODO | TODO | TODO | TODO |

## Visão geral

![Arquitetura](docs/diagrams/architecture.png)

TODO: 2 ou 3 frases. Diagramas de arquitetura, sequência, estados e fluxo em [docs/architecture.md](docs/architecture.md).

## Fases

| Fase | O que faz | Cria recurso? | Detalhes |
|---|---|---|---|
| 0 | Preparação e estimativa | não | [steps](docs/steps.md#fase-0--preparação) |
| 1 | TODO (local, sem deploy) | não | [steps](docs/steps.md#fase-1--todo) |
| 2 | Agente Strands local | não | [steps](docs/steps.md#fase-2--agente-strands-local) |
| 3 | Infra + agente no AgentCore Runtime | sim | [steps](docs/steps.md#fase-3--infra--agente-no-agentcore-runtime) |
| — | Resultados | — | [results](docs/results.md) |
| — | Custo e teardown | remove | [cost](docs/cost.md) |

## Rodar rápido

```bash
git clone https://github.com/marciozampiron/aws-lab-__ID__.git && cd aws-lab-__ID__
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
source scripts/env.sh          # confira AWS_PROFILE e AWS_REGION
# siga docs/steps.md
```

## Custo

Estimativa: **US$ TODO**. Real: **a medir**. Detalhes e teardown em [docs/cost.md](docs/cost.md).

## Referências

- TODO: links para a documentação oficial usada

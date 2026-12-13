# Arquitetura: __TITLE__

Os quatro diagramas são obrigatórios (ver CONVENTIONS.md). As fontes ficam em [`diagrams/`](diagrams/)
e os PNGs e os blocos `mermaid` são gerados com `./tools/render_diagrams.sh`. Edite só as fontes.

## 1. Arquitetura (ícones oficiais da AWS)

![Arquitetura](diagrams/architecture.png)

Fonte: [`diagrams/architecture.py`](diagrams/architecture.py).

## 2. Sequência

![Diagrama de sequência](diagrams/sequence.png)

Fonte: [`diagrams/sequence.mmd`](diagrams/sequence.mmd).

<!-- mermaid:sequence (gerado por tools/render_diagrams.sh a partir do .mmd; não edite aqui) -->
```mermaid
sequenceDiagram
    autonumber
    actor U as Usuário
    participant RT as AgentCore Runtime<br/>Agente Strands
    participant LLM as Amazon Bedrock<br/>Nova 2 Lite
    participant SVC as TODO serviço em teste
    U->>RT: InvokeAgentRuntime {prompt}
    RT->>LLM: Converse (prompt + ferramentas)
    LLM-->>RT: toolUse TODO
    RT->>SVC: TODO chamada
    SVC-->>RT: TODO resposta
    RT->>LLM: Converse (toolResult)
    LLM-->>RT: resposta final
    RT-->>U: {answer, usage}
```
<!-- /mermaid:sequence -->

## 3. Estados

![Diagrama de estados](diagrams/state.png)

Fonte: [`diagrams/state.mmd`](diagrams/state.mmd).

<!-- mermaid:state (gerado por tools/render_diagrams.sh a partir do .mmd; não edite aqui) -->
```mermaid
stateDiagram-v2
    direction LR
    [*] --> Ocioso: Runtime publicado
    Ocioso --> Pensando: InvokeAgentRuntime
    Pensando --> UsandoFerramenta: toolUse
    UsandoFerramenta --> Pensando: toolResult
    Pensando --> Respondendo: end_turn
    Respondendo --> Ocioso
    note right of UsandoFerramenta: TODO estados do serviço em teste
```
<!-- /mermaid:state -->

## 4. Fluxograma

![Fluxograma](diagrams/flowchart.png)

Fonte: [`diagrams/flowchart.mmd`](diagrams/flowchart.mmd).

<!-- mermaid:flowchart (gerado por tools/render_diagrams.sh a partir do .mmd; não edite aqui) -->
```mermaid
flowchart TD
    A([Pergunta]) --> B[Agente Strands]
    B --> C{Precisa de ferramenta?}
    C -- não --> R([Resposta com fontes])
    C -- sim --> D[TODO ferramenta do lab] --> B
```
<!-- /mermaid:flowchart -->

## Componentes

| Componente | Serviço / tecnologia | Papel no lab | Onde está |
|---|---|---|---|
| Agente | Strands Agents + Bedrock, no AgentCore Runtime | TODO | `agent/agent.py`, `agent/app.py` |
| TODO | TODO | TODO | TODO |

## Fluxo

1. TODO: passo a passo de uma execução típica (resumo do diagrama de sequência).

## Decisões e alternativas

| Decisão | Por quê | Alternativa considerada |
|---|---|---|
| TODO | TODO | TODO |

## Segurança

- TODO: IAM (menor privilégio), rede, dados, autenticação.

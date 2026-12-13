# Passo a passo: __TITLE__

Todos os comandos rodam a partir da raiz do repositório com o venv ativo e `source scripts/env.sh`.

## Fase 0 — Preparação

- [ ] Brief preenchido no README
- [ ] Estimativa preenchida em [cost.md](cost.md) e `cost_estimate_usd` no front matter
- [ ] `aws sts get-caller-identity` mostra a conta de testes
- [ ] Modelo do Bedrock habilitado na região (`MODEL_ID`)

```bash
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
source scripts/env.sh
```

## Fase 1 — TODO

**Objetivo:** TODO

```bash
# TODO
```

**O que observar:** TODO

## Fase 2 — Agente Strands local

**Objetivo:** testar o agente com o mesmo código que vai para o Runtime.

```bash
python -m agent.agent "TODO: pergunta de exemplo"
```

**O que observar:** quais ferramentas o agente chamou, tokens e custo (`usage`).

## Fase 3 — Infra + agente no AgentCore Runtime

**Objetivo:** tudo rodando na AWS.

```bash
./scripts/01_deploy_base.sh
./scripts/02_build_push.sh
./scripts/03_deploy_agent.sh          # imprime export AGENT_RUNTIME_ARN=...
python client/invoke_agent.py "TODO: pergunta de exemplo"
```

**O que observar:** cold start, logs no CloudWatch, tokens e custo (`usage`).

## Fase final — Teardown

```bash
./scripts/99_teardown.sh
```

Depois registre o custo real em [cost.md](cost.md).

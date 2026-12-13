# Custo: __TITLE__

Método em [docs/guide/cost-method.md](guide/cost-method.md). Preços de TODO (mês/ano), região us-east-1.

## Estimativa

| Recurso | Preço unitário (fonte) | Uso previsto | Total |
|---|---|---|---|
| Amazon Bedrock (modelo do agente) | TODO | TODO tokens | US$ TODO |
| TODO | TODO | TODO | US$ TODO |
| **Total da execução** | | | **US$ TODO** |
| Custo parado (se não apagar) | | | US$ TODO / mês |

## Custo real

| Serviço | Valor (Cost Explorer) |
|---|---|
| TODO | US$ TODO |
| **Total** | **US$ TODO** |

Método: tag `lab=__ID__` / por serviço no período. Período: TODO.

```bash
./tools/cost_report.sh __ID__ AAAA-MM-DD AAAA-MM-DD
```

## Diferença

TODO: estimativa vs real e por quê.

## Teardown

```bash
./scripts/99_teardown.sh
aws resourcegroupstaggingapi get-resources --tag-filters Key=lab,Values=__ID__ \
  --query "ResourceTagMappingList[].ResourceARN" --output text
```

| Item | Removido? | Custo parado se ficar |
|---|---|---|
| TODO | sim | — |

## Dicas de economia

- TODO

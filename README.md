# AWS Labs: template

Template para criar um lab novo da série [AWS Labs](https://github.com/marciozampiron/aws-labs).
Cada lab vive no próprio repositório, criado a partir deste com **Use this template**, e segue as
mesmas regras: agente com [Strands Agents](https://strandsagents.com) rodando no Amazon Bedrock AgentCore Runtime,
servidores MCP da AWS, infraestrutura em CloudFormation, quatro diagramas, cinco casos de uso reais e
a seção de custo no fim (estimativa, custo real e teardown).

## Criar um lab novo

1. Clique em **Use this template** e crie o repositório `aws-lab-NN-slug` (ex.: `aws-lab-02-bedrock-knowledge-base`), público.
2. Clone e inicialize:

   ```bash
   git clone https://github.com/marciozampiron/aws-lab-02-bedrock-knowledge-base.git
   cd aws-lab-02-bedrock-knowledge-base
   ./tools/init_lab.sh 02 bedrock-knowledge-base "Knowledge Base gerenciada com S3 Vectors"
   python3 tools/check_lab.py
   ```

3. Preencha o brief, os 5 casos de uso e a estimativa em `docs/cost.md` antes do primeiro deploy.
4. Adicione a linha do lab no índice do [hub](https://github.com/marciozampiron/aws-labs).

O `init_lab.sh` troca os marcadores (`__ID__`, `__TITLE__`, ...), transforma o `LAB_README.md` no `README.md`
do lab e se apaga.

## O que vem no template

```
.
├── LAB_README.md          # vira o README do lab (front matter + brief + casos de uso + custo)
├── CONVENTIONS.md         # regras: nomes, tags, pastas, fases, custo, estilo de escrita
├── agent/                 # agente Strands: agent.py, app.py (AgentCore Runtime), Dockerfile ARM64
├── client/                # invoke_agent.py
├── infra/                 # CloudFormation: base.yaml (ECR + role), agent.yaml (Runtime)
├── scripts/               # env.sh, 01..03, 99_teardown.sh, clean_local.sh
├── docs/
│   ├── architecture.md, steps.md, results.md, cost.md
│   ├── diagrams/          # arquitetura (ícones oficiais), sequência, estados, fluxograma
│   └── guide/             # arquitetura padrão, MCPs, método de custo, guia de artigos
├── tools/
│   ├── init_lab.sh        # inicializa o lab (só no template)
│   ├── check_lab.py       # valida convenções e procura dados sensíveis (roda no GitHub Actions)
│   ├── render_diagrams.sh # gera os PNGs e os blocos mermaid
│   ├── add_aws_icon.sh    # adiciona ícones oficiais da AWS em assets/aws-icons
│   └── cost_report.sh     # custo real por tag lab=<id> no Cost Explorer
├── assets/aws-icons/      # ícones oficiais da AWS (PNG)
├── .labs.env.example      # perfil e região (copie para .labs.env, fora do git)
└── .mcp.json.example      # MCPs da AWS para Claude Code (copie para .mcp.json, fora do git)
```

## Repositório público: nada sensível

Número de conta, nome de perfil, ARNs, IDs de recursos, buckets com conta, tokens, e-mails, caminhos locais e
logs brutos não entram no git. Perfil e região ficam em `.labs.env` (ignorado pelo git). Use marcadores nos docs
(`<ACCOUNT_ID>`, `<ARN_CODIFICADO>`) e tarje prints do console. O `tools/check_lab.py` procura esses padrões em
todo push e falha o build se achar algum.

## Pré-requisitos

- AWS CLI v2 com um perfil configurado (`aws sts get-caller-identity`)
- Python 3.11+ e [`uv`](https://docs.astral.sh/uv/) (os MCPs da AWS rodam com `uvx`)
- Docker com `buildx` (agentes publicados como container ARM64)
- Para diagramas: `pip install -r requirements-docs.txt`, Graphviz e Node.js 18+
- Acesso a modelos no Amazon Bedrock na região do lab (padrão: Amazon Nova 2 Lite em `us-east-1`)
- Um [AWS Budget](https://docs.aws.amazon.com/cost-management/latest/userguide/budgets-create.html) com alerta na conta de testes

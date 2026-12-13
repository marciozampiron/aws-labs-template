"""Diagrama de arquitetura do lab __ID__ com os ícones oficiais da AWS.

Gera architecture.png nesta pasta. Rode da raiz: ./tools/render_diagrams.sh
Ícones em assets/aws-icons/ (adicione outros com tools/add_aws_icon.sh <NomeDoServiço>).
"""

from pathlib import Path

from diagrams import Cluster, Diagram, Edge
from diagrams.custom import Custom

HERE = Path(__file__).resolve().parent
ICONS = next(p for p in HERE.parents if (p / "assets" / "aws-icons").is_dir()) / "assets" / "aws-icons"


def icon(label: str, name: str) -> Custom:
    return Custom(label, str(ICONS / f"{name}.png"))


with Diagram("Lab __NN__ - __TITLE__", filename=str(HERE / "architecture"), outformat="png",
             show=False, direction="LR", graph_attr={"fontsize": "20", "pad": "0.4"}):
    user = icon("Usuário", "User")
    with Cluster("Conta AWS · tags project=aws-labs, lab=__ID__"):
        with Cluster("Amazon Bedrock AgentCore"):
            agent = icon("AgentCore Runtime\nAgente Strands", "AmazonBedrockAgentCore")
        model = icon("Amazon Bedrock\nAmazon Nova 2 Lite", "AmazonBedrock")
        svc = icon("TODO: serviço em teste", "AWSCloud")
        logs = icon("CloudWatch", "AmazonCloudWatch")

    user >> Edge(label="InvokeAgentRuntime") >> agent
    agent >> Edge(label="Converse") >> model
    agent >> Edge(label="TODO") >> svc
    agent >> Edge(style="dotted") >> logs

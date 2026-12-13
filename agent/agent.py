"""Agente Strands do lab __ID__.

O mesmo código roda local (teste) e no AgentCore Runtime (agent/app.py):
  python -m agent.agent "sua pergunta"
"""

from __future__ import annotations

import os
import sys

from strands import Agent, tool
from strands.models import BedrockModel
from strands.tools.mcp import MCPClient

MODEL_ID = os.getenv("MODEL_ID", "us.amazon.nova-2-lite-v1:0")  # Amazon Nova 2 Lite
PRICE_IN = float(os.getenv("MODEL_PRICE_IN", "0.33"))    # US$ por 1M tokens de entrada
PRICE_OUT = float(os.getenv("MODEL_PRICE_OUT", "2.75"))  # US$ por 1M tokens de saída
AWS_KNOWLEDGE_MCP_URL = os.getenv("AWS_KNOWLEDGE_MCP_URL", "https://knowledge-mcp.global.api.aws")

SYSTEM_PROMPT = """TODO: papel do agente neste lab.
Responda em português e cite as fontes."""


@tool
def exemplo(texto: str) -> str:
    """TODO: troque por uma ferramenta que usa o serviço em teste.

    Args:
        texto: entrada de exemplo
    """
    return texto.upper()


def build_agent() -> Agent:
    aws_kb = MCPClient(url=AWS_KNOWLEDGE_MCP_URL, prefix="aws_kb", continue_on_error=True)
    model = BedrockModel(model_id=MODEL_ID, region_name=os.getenv("AWS_REGION", "us-east-1"),
                         temperature=0.2, max_tokens=4000)
    return Agent(model=model, tools=[exemplo, aws_kb], system_prompt=SYSTEM_PROMPT,
                 callback_handler=None)


def usage_report(result) -> dict:
    u = result.metrics.accumulated_usage
    tin, tout = u.get("inputTokens", 0), u.get("outputTokens", 0)
    return {"model": MODEL_ID, "input_tokens": tin, "output_tokens": tout,
            "model_cost_usd": round(tin / 1e6 * PRICE_IN + tout / 1e6 * PRICE_OUT, 6)}


if __name__ == "__main__":
    res = build_agent()(" ".join(sys.argv[1:]) or "TODO: pergunta de exemplo")
    print(str(res), "\n---\n", usage_report(res))

"""Entrypoint do agente no AgentCore Runtime (POST /invocations, GET /ping, porta 8080).

Local: python -m agent.app  e  curl -s localhost:8080/invocations -d '{"prompt": "..."}'
"""

from bedrock_agentcore.runtime import BedrockAgentCoreApp

from agent.agent import build_agent, usage_report

app = BedrockAgentCoreApp()


@app.entrypoint
async def invoke(payload: dict) -> dict:
    prompt = (payload or {}).get("prompt")
    if not prompt or not isinstance(prompt, str):
        return {"error": "envie {\"prompt\": \"...\"}"}
    result = await build_agent().invoke_async(prompt[:4000])
    return {"answer": str(result), "usage": usage_report(result)}


if __name__ == "__main__":
    app.run()

"""Chama o agente no AgentCore Runtime (IAM/SigV4).
Uso: AGENT_RUNTIME_ARN=... python client/invoke_agent.py "pergunta"
"""
import json
import os
import sys
import uuid

import boto3

client = boto3.client("bedrock-agentcore", region_name=os.getenv("AWS_REGION", "us-east-1"))
resp = client.invoke_agent_runtime(
    agentRuntimeArn=os.environ["AGENT_RUNTIME_ARN"],
    runtimeSessionId=str(uuid.uuid4()),
    payload=json.dumps({"prompt": " ".join(sys.argv[1:]) or "Olá"}).encode(),
    contentType="application/json", accept="application/json",
)
body = json.loads(resp["response"].read())
print(body.get("answer", body), "\n---\n", body.get("usage"))

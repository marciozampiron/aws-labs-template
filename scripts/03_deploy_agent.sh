#!/usr/bin/env bash
# Publica o agente Strands no AgentCore Runtime (cobra só enquanto processa).
set -euo pipefail
cd "$(dirname "$0")/.." && source scripts/env.sh
aws cloudformation deploy --region "$AWS_REGION" \
  --stack-name "$AGENT_STACK" --template-file infra/agent.yaml \
  --parameter-overrides Prefix="$PREFIX" ImageUri="${IMAGE:-$(cat .last_image_agent)}" ModelId="$MODEL_ID" \
    ModelPriceIn="$MODEL_PRICE_IN" ModelPriceOut="$MODEL_PRICE_OUT" \
    RuntimeRoleArn="$(out "$BASE_STACK" RuntimeRoleArn)" \
  --tags project=aws-labs lab="$LAB_ID"
echo "export AGENT_RUNTIME_ARN=$(out "$AGENT_STACK" AgentRuntimeArn)"

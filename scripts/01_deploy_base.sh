#!/usr/bin/env bash
# Cria a infra base do lab. Confira a estimativa em docs/cost.md antes de rodar.
set -euo pipefail
cd "$(dirname "$0")/.." && source scripts/env.sh
echo "Conta: $(aws sts get-caller-identity --query Account --output text)  Região: $AWS_REGION"
aws cloudformation deploy --region "$AWS_REGION" \
  --stack-name "$BASE_STACK" --template-file infra/base.yaml \
  --capabilities CAPABILITY_NAMED_IAM \
  --parameter-overrides Prefix="$PREFIX" \
  --tags project=aws-labs lab="$LAB_ID"
aws cloudformation describe-stacks --stack-name "$BASE_STACK" --region "$AWS_REGION" \
  --query "Stacks[0].Outputs" --output table

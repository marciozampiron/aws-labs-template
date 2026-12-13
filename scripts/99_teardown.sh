#!/usr/bin/env bash
# Remove tudo do lab e lista o que sobrou com a tag lab=<id>.
set -euo pipefail
cd "$(dirname "$0")/.." && source scripts/env.sh
# TODO: esvaziar buckets / encerrar sessões antes de apagar os stacks, se houver
for STK in "$AGENT_STACK" "$BASE_STACK"; do
  echo "Apagando stack $STK (se existir)..."
  aws cloudformation delete-stack --stack-name "$STK" --region "$AWS_REGION"
  aws cloudformation wait stack-delete-complete --stack-name "$STK" --region "$AWS_REGION"
done
echo "Recursos que ainda têm a tag lab=$LAB_ID:"
aws resourcegroupstaggingapi get-resources --tag-filters Key=lab,Values="$LAB_ID" \
  --region "$AWS_REGION" --query "ResourceTagMappingList[].ResourceARN" --output text
echo "Apagando log groups dos Runtimes do lab (/aws/bedrock-agentcore/runtimes/${PREFIX}_*)..."
for G in $(aws logs describe-log-groups --log-group-name-prefix "/aws/bedrock-agentcore/runtimes/${PREFIX}_" \
           --region "$AWS_REGION" --query "logGroups[].logGroupName" --output text); do
  aws logs delete-log-group --log-group-name "$G" --region "$AWS_REGION" && echo "  apagado: $G"
done
./scripts/clean_local.sh

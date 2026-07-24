---
name: restassured-documentation-openapi-change-impact-report
description: Use quando o Codex precisar comparar dois contratos OpenAPI ou Swagger, identificar operações e esquemas adicionados, removidos ou alterados, e mapear o impacto de volta para a cobertura Rest Assured existente.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: change-impact-analysis, openapi-change-impact
  dispatcher-accepted-intents: analyze_openapi_change_impact
  dispatcher-input-artifacts: old_contract, new_contract, coverage_artifacts
  dispatcher-output-artifacts: change_impact_report, impacted_tests
  dispatcher-stack-tags: restassured, documentation, contract
  dispatcher-risk: low
  dispatcher-writes-files: false
---

# Gerar Relatório De Impacto De Mudanças Do OpenAPI

## 1. Reúna As Entradas

1. Exija uma fonte OpenAPI ou Swagger de referência (baseline).
2. Exija uma fonte OpenAPI ou Swagger atual.
3. Exija `docs/testing/test-mapping-report.md` quando o mapeamento de impacto nos testes for necessário.

## 2. Escolha Os Arquivos

1. Prefira `docs/testing/openapi-change-impact-report.md`.
2. Quando o usuário quiser um relatório amigável para humanos, gere também `docs/testing/html/openapi-change-impact-report.html`.

## 3. Construa A Comparação

1. Compare primeiro a existência das operações.
2. Compare em seguida os metadados da operação: tags, summary, security, parameters, request body e response codes.
3. Classifique cada diferença como `Added`, `Removed`, `Breaking change`, `Non-breaking change` ou `No change`.
4. Quando existir um relatório de rastreabilidade, mapeie as operações alteradas de volta para os testes e referências de documentação afetados.
5. Mantenha o relatório útil mesmo quando não houver mudanças.

## 4. Formato Da Saída

1. Parta de [openapi-change-impact-report-template.md](assets/openapi-change-impact-report-template.md).
2. Mantenha os títulos de seção exatamente estáveis.
3. Execute `python scripts/generate_openapi_change_impact_report.py --baseline <baseline> --current <current> --mapping <mapping-md> --output-md <impact-md> --output-html <impact-html>`.

## 5. Mantenha Acionável

1. Explique primeiro quais operações alteradas precisam de atualizações nos testes.
2. Separe as mudanças que quebram compatibilidade (breaking changes) das mudanças aditivas.
3. Atualize o artefato de session-state depois de gerar ou alterar o relatório.

## 6. Exemplos

1. Entrada: `Show what changed between these two OpenAPI files and which tests are affected.`
   Saída: Crie `docs/testing/openapi-change-impact-report.md` e o relatório HTML correspondente.
2. Entrada: `Compare the live contract to the repo contract.`
   Saída: Produza um relatório de impacto de mudanças, mesmo que o resultado final seja `No change`.

## 7. Solução De Problemas

1. Problema: As duas fontes usam formatos de arquivo diferentes.
   Correção: Normalize ambas as fontes antes da comparação; YAML vs JSON não é, por si só, uma mudança.
2. Problema: Não há mudanças de contrato.
   Correção: Ainda assim gere o relatório e declare `No change` explicitamente.
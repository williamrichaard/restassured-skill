---
name: restassured-reporter-testlink
description: Use quando o Codex precisar reportar os resultados de execução dos testes de API do Rest Assured de volta para o TestLink através de sua API, usando os mapeamentos de casos locais e evidências de execução.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: test-management-reporting, api-test-management-reporting
  dispatcher-accepted-intents: report_api_test_results
  dispatcher-input-artifacts: execution_results, test_management_config, mappings
  dispatcher-output-artifacts: published_results, reporting_summary
  dispatcher-stack-tags: restassured, reporting, test-management
  dispatcher-risk: medium
  dispatcher-writes-files: true
---

# Reportar Resultados Para o TestLink

## 1. Coletar Entradas

1. Colete a URL do TestLink e a chave de API de forma segura.
2. Colete o conjunto de resultados de execução mais recente.
3. Colete o mapeamento de casos local para externo.

## 2. Reportar

1. Mapeie cada resultado de teste para o ID externo alvo.
2. Envie o status passed, failed, blocked ou skipped conforme suportado.
3. Anexe evidências concisas de falha quando útil.

## 3. Solução de Problemas

1. Problema: O resultado não pode ser mapeado.
   Correção: Execute a skill de mapeamento antes de reportar.
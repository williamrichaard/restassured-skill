---
name: restassured-reporter-testrail
description: Use quando o Codex precisar reportar os resultados de execução dos testes de API do Rest Assured de volta para o TestRail através de sua API, usando os mapeamentos de casos locais e evidências de execução.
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

# Reportar Resultados Para o TestRail

## 1. Coletar Entradas

1. Colete a URL do TestRail e as credenciais de forma segura.
2. Colete os resultados de execução e os mapeamentos.

## 2. Reportar

1. Reporte os status por caso mapeado.
2. Anexe evidências concisas para as falhas.

## 3. Solução de Problemas

1. Problema: A run de destino está ausente.
   Correção: Crie ou confirme a run correta do TestRail antes de publicar.
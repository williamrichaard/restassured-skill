---
name: restassured-reporter-xray
description: Use quando o Codex precisar reportar os resultados de execução dos testes de API do Rest Assured de volta para o Xray através de sua API, usando os mapeamentos de casos locais e evidências de execução.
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

# Reportar Resultados Para o Xray

## 1. Coletar Entradas

1. Colete as credenciais do Xray ou do Jira de forma segura.
2. Colete os resultados de execução e os mapeamentos.

## 2. Reportar

1. Mapeie os resultados para as chaves de issue de teste.
2. Envie evidências concisas para falhas e estados blocked.

## 3. Solução de Problemas

1. Problema: O formato do arquivo de execução é rejeitado.
   Correção: Valide o formato do payload em relação à API do Xray selecionada.
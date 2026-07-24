---
name: restassured-documentation-root-cause
description: Use quando o Codex precisar analisar testes de API Rest Assured com falha, identificar a causa raiz mais provável e produzir um diagnóstico de falha voltado para desenvolvedores.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: failure-analysis, api-root-cause
  dispatcher-accepted-intents: analyze_api_test_failure
  dispatcher-input-artifacts: failure_output, repo_context, test_artifacts
  dispatcher-output-artifacts: root_cause_report, failure_summary
  dispatcher-stack-tags: restassured, diagnostics, failure-analysis
  dispatcher-risk: low
  dispatcher-writes-files: false
---

# Análise De Causa Raiz

## 1. Reúna As Evidências

1. Capture a request e a response com falha.
2. Capture a falha de asserção exata.
3. Capture detalhes do ambiente, detalhes de autenticação e o comportamento das dependências.
4. Capture logs de container ou de stub quando relevante.

## 2. Identifique A Classe Da Falha

1. Classifique a falha como ambiente, autenticação, desvio de contrato (contract drift), dados de teste, indisponibilidade de dependência, bug de asserção ou defeito da aplicação.
2. Declare primeiro a causa raiz mais provável.
3. Declare hipóteses concorrentes apenas quando a evidência estiver incompleta.

## 3. Produza O Diagnóstico

1. Declare o que falhou.
2. Declare por que provavelmente falhou.
3. Declare como confirmar isso.
4. Declare a correção recomendada.

## 4. Solução De Problemas

1. Problema: A evidência está incompleta.
   Correção: Declare a lacuna e solicite explicitamente o artefato ausente.
---
name: restassured-documentation-tests
description: Use quando o Codex precisar adicionar documentação legível por humanos ao código de automação Rest Assured, incluindo propósito da classe, limites de responsabilidade, specs compartilhadas e intenção do cenário.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: automation-documentation, api-test-documentation
  dispatcher-accepted-intents: document_api_tests
  dispatcher-input-artifacts: test_suite, repo_context, traceability_artifacts
  dispatcher-output-artifacts: automation_docs, documentation_update
  dispatcher-stack-tags: restassured, documentation, automation
  dispatcher-risk: low
  dispatcher-writes-files: true
---

# Documentar Código De Automação

## 1. Documente Apenas O Que Ajuda

1. Adicione comentários de nível de classe quando o papel do teste não for óbvio.
2. Adicione comentários curtos antes de configurações complexas ou filtros customizados.
3. Não adicione comentários que apenas repitam o código literalmente.

## 2. Explique Os Limites

1. Explique specs compartilhadas, helpers de autenticação, builders e pontos de virtualização.
2. Explique por que um teste está marcado como smoke, contract ou integration quando isso não for óbvio.

## 3. Solução De Problemas

1. Problema: O código já é claro por si só.
   Correção: Não adicione comentários desnecessários.

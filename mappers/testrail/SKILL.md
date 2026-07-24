---
name: restassured-mapper-testrail
description: Use quando o Codex precisar mapear IDs de casos do TestRail ou referências de execução de volta para a documentação local de API do Rest Assured ou arquivos de automação.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: test-management-mapping, api-test-management-mapping
  dispatcher-accepted-intents: map_api_test_management_ids
  dispatcher-input-artifacts: test_management_ids, local_artifacts, repo_context
  dispatcher-output-artifacts: mapped_traceability_artifacts, mapping_report
  dispatcher-stack-tags: restassured, mapping, test-management
  dispatcher-risk: low
  dispatcher-writes-files: true
---

# Mapear IDs do TestRail

## 1. Coletar Entradas

1. Colete os IDs externos do TestRail.
2. Leia os metadados dos casos locais.

## 2. Mapear

1. Prefira IDs locais estáveis e links de requisito.
2. Registre explicitamente os casos sem correspondência.
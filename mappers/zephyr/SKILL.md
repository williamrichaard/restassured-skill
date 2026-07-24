---
name: restassured-mapper-zephyr
description: Use quando o Codex precisar mapear IDs de casos do Zephyr ou referências de execução de volta para a documentação local de API do Rest Assured ou arquivos de automação.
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

# Mapear IDs do Zephyr

## 1. Coletar Entradas

1. Colete os IDs do Zephyr.
2. Leia os metadados locais de casos e automação.

## 2. Mapear

1. Prefira IDs estáveis à correspondência somente por título.
2. Marque explicitamente as colisões.
---
name: restassured-mapper-xray
description: Use quando o Codex precisar mapear chaves de issue do Xray ou referências de execução de volta para a documentação local de API do Rest Assured ou arquivos de automação.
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

# Mapear IDs do Xray

## 1. Coletar Entradas

1. Colete as chaves de issue do Xray.
2. Leia os IDs de casos locais, tags e documentos.

## 2. Mapear

1. Faça a correspondência pelo ID estável do cenário ou pelo link de requisito.
2. Preserve as lacunas não resolvidas para triagem manual.
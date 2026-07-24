---
name: restassured-mapper-testlink
description: Use quando o Codex precisar mapear IDs de casos do TestLink ou referências de execução de volta para a documentação local de API do Rest Assured ou arquivos de automação.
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

# Mapear IDs do TestLink

## 1. Coletar Entradas

1. Colete os IDs externos do TestLink.
2. Leia os documentos locais e os metadados de automação.

## 2. Mapear

1. Faça a correspondência primeiro pelo ID estável do cenário.
2. Faça a correspondência por título apenas quando os IDs estiverem ausentes.
3. Registre explicitamente as correspondências ambíguas.

## 3. Solução de Problemas

1. Problema: Múltiplos casos locais correspondem ao mesmo título.
   Correção: Use IDs de requisito ou paths de endpoint para desambiguar.
---
name: restassured-transformer-xray
description: Alias legado, específico do Rest Assured, para exportação de casos para o Xray. Prefira o skill independente `test-artifact-export-skill` para transformar casos de teste aprovados em artefatos prontos para o Xray, e use este apenas quando as convenções locais do Rest Assured precisarem ser preservadas explicitamente.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: test-artifact-formatting, api-legacy-export-transform
  dispatcher-accepted-intents: render_test_artifact, export_test_cases
  dispatcher-input-artifacts: approved_test_cases, normalized_test_case_model, destination_constraints
  dispatcher-output-artifacts: transformed_test_artifact, export_bundle
  dispatcher-stack-tags: restassured, transform, legacy-alias
  dispatcher-risk: low
  dispatcher-writes-files: true
---

# Transformar Casos Para o Xray

## 1. Coletar Entradas

1. Leia os casos aprovados.
2. Preserve IDs estáveis, tags e vínculos de requisitos.

## 2. Transformar

1. Converta cenários BDD em conteúdo de feature compatível com o Xray quando BDD for usado.
2. Converta casos estruturados em JSON ou CSV quando BDD não for usado.

## 3. Solução de Problemas

1. Problema: O conteúdo de origem mistura vários cenários em um único arquivo.
   Correção: Separe-os antes da exportação.
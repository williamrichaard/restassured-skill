---
name: restassured-transformer-testrail
description: Alias legado, específico do Rest Assured, para exportação de casos para o TestRail. Prefira o skill independente `test-artifact-export-skill` para transformar casos de teste aprovados em artefatos prontos para o TestRail, e use este apenas quando as convenções locais do Rest Assured precisarem ser preservadas explicitamente.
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

# Transformar Casos Para o TestRail

## 1. Coletar Entradas

1. Leia os casos aprovados.
2. Preserve as referências de requisitos e contratos.

## 2. Transformar

1. Mapeie títulos, seções, pré-condições, passos e resultados esperados para o formato do TestRail.
2. Mantenha tags ou labels para smoke, regression, contract e integration quando suportado.

## 3. Solução de Problemas

1. Problema: A hierarquia da suíte não está clara.
   Correção: Agrupe por funcionalidade ou família de endpoints antes da exportação.
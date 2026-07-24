---
name: restassured-transformer-testlink
description: Alias legado, específico do Rest Assured, para exportação de casos para o TestLink. Prefira o skill independente `test-artifact-export-skill` para transformar casos de teste aprovados em artefatos prontos para o TestLink, e use este apenas quando as convenções locais do Rest Assured precisarem ser preservadas explicitamente.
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

# Transformar Casos Para o TestLink

## 1. Coletar Entradas

1. Leia os casos aprovados em TDD, BDD ou texto simples.
2. Preserve IDs de cenário e títulos estáveis.

## 2. Transformar

1. Mapeie títulos, pré-condições, passos e resultados esperados para a estrutura de destino do TestLink.
2. Mantenha as referências de rastreabilidade na descrição ou em campos customizados.

## 3. Solução de Problemas

1. Problema: Os casos de origem não têm IDs estáveis.
   Correção: Gere IDs locais consistentes antes da exportação.
---
name: restassured-transformer-zephyr
description: Alias legado, específico do Rest Assured, para exportação de casos para o Zephyr. Prefira o skill independente `test-artifact-export-skill` para transformar casos de teste aprovados em artefatos prontos para o Zephyr, e use este apenas quando as convenções locais do Rest Assured precisarem ser preservadas explicitamente.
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

# Transformar Casos Para o Zephyr

## 1. Coletar Entradas

1. Leia os casos de origem aprovados.
2. Preserve títulos estáveis e referências de rastreabilidade.

## 2. Transformar

1. Mapeie os metadados do cenário para a estrutura de importação do Zephyr.
2. Preserve labels de execução quando o formato de destino as suportar.

## 3. Solução de Problemas

1. Problema: Os casos de origem estão sem resultados esperados.
   Correção: Preencha a lacuna antes da exportação.
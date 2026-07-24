---
name: restassured-coverage-plan-auto-sync
description: Use quando o Codex precisar manter planos de cobertura de testes de API Rest Assured, mapeamentos de requisitos e documentação de casos de teste sincronizados à medida que cenários são adicionados, removidos ou renomeados.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: coverage-maintenance, restassured-coverage-sync
  dispatcher-accepted-intents: sync_api_coverage_artifacts
  dispatcher-input-artifacts: coverage_plan, test_suite, traceability_artifacts
  dispatcher-output-artifacts: updated_coverage_artifacts, sync_report
  dispatcher-stack-tags: restassured, coverage, sync
  dispatcher-risk: low
  dispatcher-writes-files: true
---

# Sincronização Automática de Cobertura

## 1. Detectar Desvios

1. Compare a lista atual de cenários com o plano de cobertura aprovado.
2. Compare os arquivos de documentação atuais com o plano de cobertura aprovado.
3. Identifique cenários adicionados, removidos, renomeados e não correspondidos.

## 2. Corrigir a Rastreabilidade

1. Atualize os mapeamentos de requisitos e contratos.
2. Preserve identificadores estáveis sempre que possível.
3. Marque casos órfãos explicitamente em vez de excluí-los silenciosamente.

## 3. Recalcular a Cobertura

1. Reconte os requisitos cobertos e não cobertos.
2. Reconte as operações ou falhas cobertas e não cobertas.
3. Evidencie o risco residual após a sincronização.

## 4. Solução de Problemas

1. Problema: Os nomes dos cenários mudaram, mas os IDs não.
   Solução: Prefira IDs estáveis e atualize apenas os títulos de exibição.

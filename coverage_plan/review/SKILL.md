---
name: restassured-coverage-plan-review
description: Use quando o Codex precisar apresentar um plano de cobertura de API Rest Assured gerado ao usuário, solicitar aprovação explícita e bloquear a implementação até que o escopo seja confirmado.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: coverage-plan-review, api-coverage-review, restassured-coverage-review
  dispatcher-accepted-intents: review_api_test_coverage_plan, approve_api_test_scope
  dispatcher-input-artifacts: coverage_plan, scenario_matrix, approval_request
  dispatcher-output-artifacts: approved_coverage_plan, deferred_scope, review_decision
  dispatcher-stack-tags: restassured, coverage-planning, review
  dispatcher-risk: low
  dispatcher-writes-files: false
---

# Revisar Plano de Cobertura

## 1. Apresentar o Plano

1. Mostre a matriz de cenários agrupada por funcionalidade ou endpoint.
2. Mostre a origem de rastreabilidade de cada cenário.
3. Mostre exclusões explícitas e questões em aberto.

## 2. Solicitar Aprovação

1. Pergunte se o conjunto de cenários proposto está correto e completo.
2. Pergunte se algum cenário deve ser adicionado, removido ou repriorizado.
3. Aguarde até que o usuário aprove o plano.

## 3. Registrar Decisões

1. Registre o escopo aprovado.
2. Registre o escopo adiado.
3. Registre premissas das quais a implementação pode depender.

## 4. Solução de Problemas

1. Problema: O usuário quer implementação direta, sem revisão.
   Solução: Prossiga somente quando os cenários já estiverem claramente definidos ou quando o usuário aceitar explicitamente o risco.

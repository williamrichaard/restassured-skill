---
name: restassured-analysis-requirements
description: Use quando o Codex precisar extrair comportamento de API testável a partir de épicos, user stories, critérios de aceitação, tickets, documentos markdown ou outros requisitos em prosa, antes de gerar cenários Rest Assured.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: requirements-analysis, api-requirements-analysis, restassured-requirements-analysis
  dispatcher-accepted-intents: analyze_api_requirements, derive_api_testable_behaviors
  dispatcher-input-artifacts: requirements, user_story, acceptance_criteria, ticket, markdown_docs, repo_context
  dispatcher-output-artifacts: analysis_baseline, requirement_summary, open_questions, routing_request
  dispatcher-stack-tags: restassured, analysis, api-testing
  dispatcher-risk: low
  dispatcher-writes-files: false
---

# Analisar Requisitos

## 1. Encontrar as Fontes

1. Procure no repositório por stories, épicos, critérios de aceitação, ADRs, especificações e tickets.
2. Leia por completo a fonte de requisitos fornecida pelo usuário.
3. Extraia apenas o comportamento que afeta requisições e respostas de API, autorização, validação, estado de workflow, integrações ou observabilidade.

## 2. Normalizar os Requisitos

1. Converta a prosa em comportamentos testáveis.
2. Separe os comportamentos de caminho feliz, validação, autorização, negativos e de workflow.
3. Marque explicitamente os detalhes ausentes em vez de inventá-los.

## 3. Validar com o Usuário

1. Apresente os comportamentos resumidos.
2. Peça ao usuário que confirme se o resumo de requisitos está completo.
3. Interrompa antes da geração de cobertura enquanto o resumo não for aprovado.

## 4. Formato de Saída

1. Agrupe a saída por feature ou área de endpoint.
2. Inclua o identificador da fonte para cada comportamento, quando disponível.
3. Destaque as lacunas que precisam ser resolvidas por análise de contrato ou esclarecimento do usuário.

## 5. Exemplos

1. Entrada: `Derive tests from these checkout user stories.`
   Saída: Uma lista agrupada de comportamentos de API, validações, permissões e casos de borda vinculados aos IDs das stories.

## 6. Solução de Problemas

1. Problema: Os requisitos mencionam apenas comportamento de UI.
   Solução: Extraia apenas o comportamento de backend que a API deve impor ou expor.
2. Problema: Os requisitos entram em conflito com o contrato.
   Solução: Exponha a divergência e peça esclarecimento antes da implementação.

## 7. Repasse

Use o intent de dispatcher `plan_api_test_coverage` quando o próximo passo for o planejamento de cenários.

Se o roteamento por dispatcher não estiver disponível, repasse para `../coverage_plan/generation/SKILL.md`.

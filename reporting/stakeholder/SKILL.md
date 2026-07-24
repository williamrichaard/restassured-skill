---
name: restassured-reporting-stakeholder
description: Use quando o Codex precisar resumir a execução de testes de API do Rest Assured para stakeholders não técnicos em termos claros de negócio, em vez da saída bruta do executor de testes.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: stakeholder-reporting, api-stakeholder-reporting
  dispatcher-accepted-intents: summarize_api_test_results
  dispatcher-input-artifacts: execution_results, tested_scope, release_context
  dispatcher-output-artifacts: stakeholder_summary, release_health_report
  dispatcher-stack-tags: restassured, reporting, stakeholder
  dispatcher-risk: low
  dispatcher-writes-files: false
---

# Relatórios Para Stakeholders

## 1. Resuma o Impacto no Negócio

1. Informe qual área de funcionalidade foi testada.
2. Informe o resultado geral.
3. Informe o impacto de falhas no usuário ou no negócio.

## 2. Evite Detalhes de Baixo Sinal

1. Não despeje stack traces.
2. Não liste payloads JSON brutos, a menos que seja necessário.
3. Traduza falhas técnicas em risco compreensível para o negócio.

## 3. Inclua Próximas Ações

1. Informe se o escopo do release está bloqueado, degradado ou aceitável.
2. Informe o próximo responsável e a próxima ação, quando conhecidos.
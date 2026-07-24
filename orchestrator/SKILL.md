---
name: restassured-orchestrator
description: Use quando o Codex receber uma solicitação genérica de Rest Assured ou de teste de serviços e precisar rotear o trabalho para fluxos de planejamento, implementação, documentação, execução, CI, virtualização ou gestão de testes.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: api-test-orchestration, restassured-routing
  dispatcher-accepted-intents: route_api_testing_work, orchestrate_restassured_task
  dispatcher-input-artifacts: user_request, repo_context, api_requirements, api_contract, failure_output
  dispatcher-output-artifacts: routing_decision, routing_request, execution_plan
  dispatcher-stack-tags: restassured, orchestration, api-testing
  dispatcher-risk: medium
  dispatcher-writes-files: false
---

# Orquestrador Rest Assured

## 1. Esclareça O Objetivo

1. Pergunte pelo objetivo principal se a solicitação do usuário for ambígua.
2. Classifique a solicitação em uma destas categorias:
   1. Fazer o bootstrap de um módulo de teste.
   2. Analisar requisitos.
   3. Analisar contratos OpenAPI ou Swagger.
   4. Analisar contratos WSDL ou SOAP.
   5. Gerar ou revisar cobertura.
   6. Implementar ou corrigir testes.
   7. Simular (stub) ou virtualizar serviços downstream.
   8. Configurar CI.
   9. Documentar testes, rastreabilidade, qualidade ou falhas.
   10. Regenerar um conjunto de relatórios em lote.
   11. Transformar, mapear ou reportar resultados para uma ferramenta de gestão de testes.

## 2. Roteie

1. Use `../bootstrap/SKILL.md` para configuração ausente.
2. Use `../analysis/requirements/SKILL.md` para histórias, épicos e critérios de aceitação.
3. Use `../analysis/contracts/SKILL.md` para contratos REST.
4. Use `../analysis/contracts-soap/SKILL.md` para contratos SOAP.
5. Use `../coverage_plan/generation/SKILL.md` para geração de cenários.
6. Use `../coverage_plan/review/SKILL.md` para aprovação explícita.
7. Use `../core/SKILL.md` para implementação e correção de defeitos.
8. Use `../virtualization/SKILL.md` para WireMock e injeção de falhas.
9. Use `../ci/SKILL.md` para trabalho de pipeline.
10. Use `../documentation/report-bundle/SKILL.md` quando o objetivo for atualizar o conjunto de relatórios em uma única operação.
11. Use `../documentation/*/SKILL.md` para documentação e diagnóstico que não seja formatação de casos de teste.
12. Despache `render_test_artifact` via `skill-dispatcher` para formatação de casos de teste e artefatos de exportação. Use `C:\projects\skills\test-artifact-export-skill\SKILL.md` apenas como alternativa de compatibilidade.
13. Use `../mappers` ou `../reporters` para ferramentas de execução externas.
14. Ao rotear para documentação de casos de teste, trate `docs/tests/<feature>/` como o local canônico para documentos em nível de cenário e trate `docs/testing/` como espaço de índice e relatórios.

## 3. Garanta A Sequência

1. Exija requisitos aprovados antes de gerar um plano de cobertura.
2. Exija um plano de cobertura aprovado antes da implementação de testes em grande escala quando os cenários forem definidos pela IA.
3. Só pule a aprovação quando o usuário já tiver fornecido os casos de teste ou tiver pedido explicitamente a implementação direta.
4. Quando o usuário pedir documentação narrativa mas não um formato, escolha explicitamente TDD, BDD, texto simples ou modo misto antes de escrever os arquivos.

## 4. Leia Quando Necessário

1. Leia [routing-matrix.md](references/routing-matrix.md) para frases-gatilho e atalhos de roteamento.

## 5. Exemplos

1. Entrada: `Help me test this payments service.`
   Saída: Perguntar se o objetivo é configuração, planejamento, implementação, CI, documentação ou relatórios.
2. Entrada: `Create scenarios from this OpenAPI and then implement them.`
   Saída: Rotear para análise de contratos, geração de cobertura, revisão e depois core.
3. Entrada: `Rebuild the coverage and quality reports for this API module.`
   Saída: Rotear para `../documentation/report-bundle/SKILL.md`.
4. Entrada: `Check whether the narrative docs still match the API tests.`
   Saída: Rotear para `../documentation/documentation-sync/SKILL.md`.
5. Entrada: `Document these approved payment scenarios, but keep each scenario separate.`
   Saída: Rotear para a intent `render_test_artifact` do dispatcher e armazenar os arquivos canônicos em `docs/tests/payments/`.

## 6. Solução De Problemas

1. Problema: O usuário mistura configuração e implementação.
   Correção: Complete o bootstrap primeiro e depois avance para `core`.
2. Problema: O usuário pede implementação sem requisitos ou contratos.
   Correção: Prossiga apenas se os testes solicitados já estiverem enumerados ou forem restritos o suficiente para inferir com segurança.
3. Problema: As solicitações de documentação recaem por padrão em um único arquivo markdown gigante.
   Correção: Divida os documentos TDD e de texto simples em um arquivo de cenário por comportamento e use arquivos feature apenas onde o agrupamento BDD agregar valor.
4. Problema: A skill exportadora alvo muda ou está temporariamente indisponível.
   Correção: Passe primeiro pelo `skill-dispatcher` e trate o caminho direto do exportador apenas como alternativa.
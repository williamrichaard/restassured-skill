---
name: restassured-skill
description: Use quando o Codex precisar projetar, implementar, executar, documentar ou reportar testes de API com Rest Assured para serviços REST, testes de serviço orientados por contrato, automação com JUnit 5, pipelines de CI ou integrações com ferramentas de gestão de testes.
metadata:
  dispatcher-layer: information
  dispatcher-lifecycle: active
  author: jovd83
  version: "1.1"
  dispatcher-category: testing
  dispatcher-capabilities: api-automation, restassured, api-test-planning, api-test-reporting
  dispatcher-accepted-intents: implement_api_confirmation_test, plan_api_test_coverage, document_api_tests, report_api_test_results
  dispatcher-input-artifacts: repo_context, api_requirements, api_contract, approved_test_cases, failing_api_scenario
  dispatcher-output-artifacts: restassured_test, coverage_plan, api_test_docs, traceability_report, routing_request
  dispatcher-stack-tags: restassured, api-testing, junit5
  dispatcher-risk: high
  dispatcher-writes-files: true
---

# Rest Assured Skill

## 1. Início

1. Classifique a solicitação antes de escrever qualquer arquivo.
2. Use `bootstrap/SKILL.md` para novos módulos, dependências ausentes ou estrutura de testes ausente.
3. Use `orchestrator/SKILL.md` quando o usuário pedir ajuda genérica com testes e ainda não tiver escolhido entre planejamento, implementação, documentação ou relatório.
4. Use `core/SKILL.md` para implementação com Rest Assured, asserções, autenticação, specs, DTOs, estrutura JUnit 5 e execução.
5. Use `virtualization/SKILL.md` para WireMock, injeção de falhas ou simulação de APIs downstream.
6. Use `analysis/requirements/SKILL.md` para épicos, histórias, critérios de aceite ou requisitos em prosa.
7. Use `analysis/contracts/SKILL.md` para OpenAPI ou Swagger.
8. Use `analysis/contracts-soap/SKILL.md` para análise de contrato WSDL ou SOAP.
9. Use `coverage_plan/generation/SKILL.md` para transformar requisitos e contratos aprovados em cenários.
10. Use `coverage_plan/review/SKILL.md` para solicitar aprovação do usuário antes da implementação.
11. Use as skills de `documentation/` para TDD, BDD, texto simples, documentação narrativa mista ou ausente, sincronização de documentação, documentação de código, análises de causa raiz, relatórios de rastreabilidade, relatórios de lacunas de cobertura, relatórios de impacto de mudanças no OpenAPI, relatórios de força de asserção, regeneração de relatórios em lote, notas de divergência de contrato, acompanhamento de session-state ou handover.
12. Use `ci/SKILL.md` para GitHub Actions, GitLab, Docker, tagging, paralelização e artifacts.
13. Use `C:\projects\skills\test-artifact-export-skill\SKILL.md` para formatação narrativa de casos de teste e artefatos de exportação.
14. Use `mappers/`, `reporters/` e `reporting/stakeholder/` para relatório de execução e fluxos voltados a stakeholders.
15. Prefira documentos narrativos canônicos em `docs/tests/<feature>/`; mantenha `docs/testing/` para relatórios, índices e portais legíveis gerados.

## 1a. Integração com o Dispatcher

Use o `skill-dispatcher` como a camada de integração principal sempre que esta família de skills precisar de ajuda de outra skill, ou quando um orchestrator mais amplo estiver decidindo se o Rest Assured é a camada de execução correta.

1. Prefira o roteamento conduzido pelo dispatcher por intenção, especialmente para `implement_api_confirmation_test`, `plan_api_test_coverage`, `render_test_artifact` e `report_api_test_results`.
2. Prefira o stack de teste de API nativo do repositório em vez de introduzir o Rest Assured quando as evidências do repositório apontarem para outro caminho.
3. Trate caminhos diretos para skills irmãs como um fallback de compatibilidade, não como o contrato de integração principal.
4. Mantenha o uso de memória compartilhada limitado a políticas estáveis entre projetos fornecidas externamente, nunca a estado de roteamento local da tarefa.

## 2. Regras de Ouro

1. Inspecione `pom.xml`, `build.gradle`, `build.gradle.kts` e os arquivos de CI antes de escolher versões de dependências.
2. Use JUnit 5 por padrão para trabalho novo, a menos que o repositório já padronize em TestNG.
3. Prefira objetos `RequestSpecification` e `ResponseSpecification` reutilizáveis em vez de cadeias `given()` duplicadas.
4. Verifique status, headers, semântica do corpo e payloads de erro; não pare apenas na verificação do código de status.
5. Crie dados de teste por teste ou por fixture; não dependa da ordem de execução.
6. Registre logs em caso de falha e redija tokens, cookies, chaves de API e dados pessoais.
7. Use Testcontainers para dependências pertencentes ao sistema sob teste.
8. Use WireMock apenas para dependências de terceiros ou instáveis que precisem ser simuladas.
9. Combine os requisitos de negócio com os contratos de API antes de finalizar a cobertura de cenários.
10. Quando um serviço ativo estiver disponível, prefira asserções observadas em tempo de execução em vez de suposições de contrato, e registre explicitamente qualquer divergência.
11. Recuse testes placeholder, asserções falsas e suposições não documentadas.
12. Mantenha um artefato narrativo canônico por cenário executável sempre que o repositório usar casos TDD ou em texto simples.
13. Use arquivos agregados em `docs/testing/` apenas como índices ou pontos de entrada de relatório quando já existirem arquivos em nível de cenário.

## 3. Leia Somente o Que For Necessário

1. Leia [capability-map.md](references/capability-map.md) quando precisar de um atalho de roteamento.
2. Leia [version-compatibility.md](references/version-compatibility.md) quando a seleção de versão do Java ou do Rest Assured não estiver clara.
3. Leia [family-conventions.md](references/family-conventions.md) quando precisar de convenções de nomenclatura, diretórios ou tagging.
4. Leia [release-checklist.md](references/release-checklist.md) ao preparar a família de skills para publicação.

## 4. Exemplos

1. Entrada: `Create Rest Assured smoke tests for the order API from this OpenAPI file.`
   Saída: Use `analysis/contracts`, depois `coverage_plan/generation`, depois `core`.
2. Entrada: `Set up a Maven JUnit 5 Rest Assured module in this repo.`
   Saída: Use `bootstrap`.
3. Entrada: `Document the approved API scenarios as BDD and export them for Xray.`
   Saída: Despache `render_test_artifact` pelo `skill-dispatcher`, com fallback para `C:\projects\skills\test-artifact-export-skill\SKILL.md` quando necessário.
4. Entrada: `The suite fails in CI only when the payment provider is down.`
   Saída: Use `virtualization`, `ci` e `documentation/root_cause`.
5. Entrada: `Create a resumable checkpoint so another agent can continue tomorrow.`
   Saída: Use `documentation/session-state`.
6. Entrada: `The live API does not match OpenAPI. Document the gaps.`
   Saída: Use `documentation/contract-mismatches`.
7. Entrada: `Show which tests cover each endpoint and method.`
   Saída: Use `documentation/traceability-report`.
8. Entrada: `Show the biggest API coverage gaps.`
   Saída: Use `documentation/coverage-gap-report`.
9. Entrada: `Compare these two API contracts and tell me which tests are affected.`
   Saída: Use `documentation/openapi-change-impact-report`.
10. Entrada: `Tell me which Rest Assured tests are weak or only assert status codes.`
    Saída: Use `documentation/assertion-strength-report`.
11. Entrada: `Refresh the full human-readable reporting set for this API module.`
    Saída: Use `documentation/report-bundle`.
12. Entrada: `Check whether the TDD, BDD, or plain-text case files drifted away from the tests.`
    Saída: Use `documentation/documentation-sync`.
13. Entrada: `Document the approved owner API scenarios as TDD.`
    Saída: Despache `render_test_artifact` pelo `skill-dispatcher` e escreva um arquivo canônico por cenário em `docs/tests/owner/`.

## 5. Solução de Problemas

1. Problema: O usuário pede ajuda genérica com teste de API sem escopo definido.
   Correção: Use `orchestrator/SKILL.md` e force o objetivo do usuário para planejamento, implementação, execução, documentação ou relatório.
2. Problema: O repositório mistura módulos Java 11 e Java 17.
   Correção: Leia `references/version-compatibility.md` e escolha a compatibilidade por módulo em vez de forçar uma única versão global.
3. Problema: A solicitação mistura histórias de usuário e entrada OpenAPI.
   Correção: Execute as duas skills de análise e combine o resultado em `coverage_plan/generation`.
4. Problema: O serviço ativo contradiz o contrato.
   Correção: Mantenha os testes alinhados ao comportamento observado em tempo de execução e crie um artefato de divergência com `documentation/contract-mismatches`.
5. Problema: A família de skills precisa de uma verificação de prontidão para publicação antes do release.
   Correção: Execute `python scripts/validate_skill_family.py`.
6. Problema: O relatório de mapeamento aponta para arquivos de documentação agregados em vez de artefatos em nível de cenário.
   Correção: Mova os documentos narrativos canônicos para `docs/tests/<feature>/` e atualize a rastreabilidade para apontar para os arquivos de cenário, não apenas para o índice.

## 6. Pegadinhas

1. **Poluição Estática:** `RestAssured.baseURI`, `port` e `config` são estáticos e persistem entre os testes. Sempre os reinicie em `@AfterEach` ou use objetos `RequestSpecification` para evitar vazamento de estado entre classes de teste.
2. **Content-Type Ausente:** Passar um DTO (POJO) para `.body()` não define automaticamente `Content-Type: application/json`. Defina explicitamente o formato via `.contentType(ContentType.JSON)` para evitar erros `415 Unsupported Media Type`.
3. **Registro de Dados Sensíveis em Log:** `.log().all()` captura tudo, incluindo headers de Authorization e tokens. Use `.log().ifValidationFails()` ou filtros customizados para redigir informações sensíveis nos logs de CI/CD.
4. **Conflitos de Matchers do Hamcrest:** `org.hamcrest.Matchers` contém muitos nomes de método comuns. Tenha cuidado com imports estáticos ao usar outras bibliotecas de asserção como o AssertJ, para evitar erros de compilação ou sugestões confusas da IDE.
5. **JSON Path vs XML Path:** O Rest Assured usa sintaxes diferentes, no estilo GPath, para JSON e XML. Uma expressão JSON path válida pode não funcionar para XML e vice-versa.
6. **Ordem dos Path Parameters:** Ao usar path parameters não nomeados (por exemplo, `.get("/{id}/{name}", 123, "test")`), a ordem é estrita. Prefira path parameters nomeados para maior clareza e robustez.
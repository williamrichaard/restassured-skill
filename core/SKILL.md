---
name: restassured-core
description: Use quando o Codex precisar implementar, refatorar, depurar ou estender testes de API com Rest Assured usando JUnit 5, especificações de request e response reutilizáveis, helpers de autenticação, DTOs, verificações de contrato e boas práticas de service-test.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: api-automation, restassured-core, api-test-implementation
  dispatcher-accepted-intents: implement_api_confirmation_test, debug_api_test, review_api_test
  dispatcher-input-artifacts: repo_context, requirements, api_contract, failing_api_scenario
  dispatcher-output-artifacts: api_test, implementation_guidance, fix_plan
  dispatcher-stack-tags: restassured, api-testing, implementation
  dispatcher-risk: high
  dispatcher-writes-files: true
---

# Rest Assured Core

## 1. Preflight

1. Inspecione o arquivo de build, a versão do Java, o test engine e os limites dos módulos.
2. Inspecione a documentação da API, contratos existentes, o fluxo de autenticação e as variáveis de ambiente.
3. Leia [preflight.md](references/preflight.md) antes de mudanças relevantes.

## 2. Escolha o Formato do Teste

1. Use [service-test-types.md](references/service-test-types.md) para classificar o teste como smoke, regression, contract, integration, negative ou workflow.
2. Leia [project-structure.md](references/project-structure.md) antes de criar novos packages.
3. Use os padrões de JUnit 5 de [junit5-patterns.md](references/junit5-patterns.md).
4. Use as orientações de build de [maven-and-gradle.md](references/maven-and-gradle.md).
5. Decida se a suíte é `runtime-aligned`, `contract-enforcement` ou `mixed` antes de escrever as asserções.

## 3. Implemente a Base

1. Construa specs de request e response compartilhadas a partir de [request-response-specs.md](references/request-response-specs.md).
2. Centralize a lógica de autenticação com [authentication.md](references/authentication.md).
3. Adicione asserções semânticas usando [validation-and-assertions.md](references/validation-and-assertions.md).
4. Adicione verificações de schema ou contrato somente quando aumentarem o sinal; use [schema-and-contract-validation.md](references/schema-and-contract-validation.md).
5. Construa massa de dados determinística com [test-data-management.md](references/test-data-management.md).
6. No modo `runtime-aligned`, verifique o comportamento ao vivo em testes executáveis e encaminhe divergências para `../documentation/contract-mismatches/SKILL.md`.
7. No modo `contract-enforcement`, mantenha as asserções alinhadas à especificação e marque os testes para que o desvio apareça como uma falha explícita de contrato.
8. No modo `mixed`, mantenha os testes de regressão alinhados ao runtime separados das verificações de contract-enforcement por tag, package ou nomenclatura de classe.

## 4. Adicione Detalhes de Service-Test

1. Leia [testcontainers-and-wiremock.md](references/testcontainers-and-wiremock.md) antes de introduzir containers ou stubs.
2. Leia [observability-and-redaction.md](references/observability-and-redaction.md) antes de habilitar o log de request ou response.
3. Leia [security-negative-testing.md](references/security-negative-testing.md) para casos de authz, authn e abuso.
4. Leia [graphql-and-file-upload.md](references/graphql-and-file-upload.md) para endpoints GraphQL ou multipart.
5. Leia [xml-and-soap-payloads.md](references/xml-and-soap-payloads.md) para tratamento de payloads XML ou SOAP.
6. Leia a receita do framework que corresponde ao repositório: [framework-spring-boot.md](references/framework-spring-boot.md), [framework-quarkus.md](references/framework-quarkus.md) ou [framework-micronaut.md](references/framework-micronaut.md).

## 5. Execute e Depure

1. Execute primeiro o teste mais restrito e relevante.
2. Use [debugging.md](references/debugging.md) para triagem.
3. Use [error-index.md](references/error-index.md) quando surgir um padrão de falha comum.
4. Se uma falha revelar desvio de contrato, capture o request bruto, os metadados brutos do response e o caminho do contrato afetado antes de alterar as asserções.
5. Quando um teste de contract-enforcement falhar porque o desvio de runtime já é conhecido, preserve a evidência da falha e vincule-a ao artefato de divergência em vez de silenciar o teste.

## 6. Exemplos

1. Input: `Implement POST /orders negative tests from the approved coverage plan.`
   Output: Adicione `OrdersApiTest`, specs compartilhadas, data builders e asserções explícitas para `400`, `401`, `403`, `409` e `422`.
2. Input: `Refactor these duplicated given/when/then chains.`
   Output: Extraia specs de request e response e suporte de autenticação antes de alterar a intenção do teste.
3. Input: `The OpenAPI says JSON but the live 404 returns XML.`
   Output: Mantenha o teste executável alinhado à resposta XML ao vivo e documente a divergência de contrato separadamente.
4. Input: `Keep strict contract checks, but do not break the main regression suite.`
   Output: Coloque as asserções de contract-enforcement em uma fatia marcada separadamente e mantenha a suíte alinhada ao runtime estável.

## 7. Troubleshooting

1. Problema: A suíte usa `RestAssured.baseURI` estático em todo lugar.
   Correção: Mova a configuração para specs de request ou para o setup do ciclo de vida do JUnit.
2. Problema: Os testes só passam quando executados em ordem.
   Correção: Isole a preparação e a limpeza de dados por teste ou por fixture.
3. Problema: Os logs expõem segredos.
   Correção: Adicione filtros de redação e restrinja o log completo às falhas.
4. Problema: O contrato e o runtime divergem quanto a status, content type ou formato do payload.
   Correção: Trate o runtime ao vivo como a fonte para as asserções executáveis e crie um registro de divergência em vez de forçar o teste a corresponder ao contrato.
5. Problema: O usuário precisa tanto de estabilidade de regressão quanto de conformidade estrita com a especificação.
   Correção: Divida a suíte em fatias alinhadas ao runtime e de contract-enforcement em vez de forçar um único modo de asserção a cumprir as duas funções.
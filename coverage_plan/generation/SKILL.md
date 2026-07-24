---
name: restassured-coverage-plan-generation
description: Use quando o Codex precisar gerar um plano de cobertura de testes de API Rest Assured a partir de requisitos aprovados, contratos OpenAPI ou Swagger, análise de WSDL e restrições de escopo explícitas.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: coverage-planning, api-coverage-planning, restassured-coverage-planning
  dispatcher-accepted-intents: plan_api_test_coverage, generate_api_test_coverage_plan
  dispatcher-input-artifacts: analysis_baseline, approved_requirements, api_contract, scope_constraints, repo_context
  dispatcher-output-artifacts: coverage_plan, scenario_matrix, approval_request
  dispatcher-stack-tags: restassured, coverage-planning, api-testing
  dispatcher-risk: medium
  dispatcher-writes-files: false
---

# Gerar Plano de Cobertura

## 1. Confirmar as Entradas

1. Exija requisitos aprovados, análise de contrato aprovada, ou ambos.
2. Liste as funcionalidades, endpoints, papéis e ambientes dentro do escopo.
3. Liste explicitamente o escopo excluído.
4. Registre qualquer ordem de prioridade explícita para tags do OpenAPI, domínios de negócio ou grupos de endpoints antes de ordenar a matriz.

## 2. Construir a Matriz de Cenários

1. Crie cenários de caminho feliz.
2. Crie cenários de validação para campos obrigatórios, formatos, intervalos, enums e formato do corpo.
3. Crie cenários de autenticação e autorização.
4. Crie cenários negativos e de resposta de erro.
5. Crie cenários de fluxo de trabalho e transição de estado.
6. Crie cenários de integração ou virtualização quando as dependências forem relevantes.
7. Crie uma seção dedicada a divergências de contrato sempre que já existir um ambiente ativo ou houver desvios históricos conhecidos.
8. Quando o contrato usar tags, agrupe a matriz de cenários por tag, a menos que o usuário tenha pedido um agrupamento diferente.
9. Ordene os grupos de tags primeiro pela prioridade explícita do usuário, depois pela criticidade de negócio e, por fim, pela abrangência do contrato.

## 3. Adicionar Rastreabilidade

1. Mapeie cada cenário ao seu ID de requisito, caminho do contrato ou operação WSDL.
2. Mantenha uma linha por cenário.
3. Marque o tipo de execução pretendido, por exemplo smoke, regression, contract ou integration.
4. Marque as linhas de divergência explicitamente como `Divergência de contrato` em vez de escondê-las dentro da cobertura negativa genérica.
5. Mantenha o grupo de tag ou domínio visível em cada linha quando a priorização baseada em tags estiver ativa.

## 4. Saída

1. Produza uma matriz legível por humanos.
2. Comece a partir de [coverage-matrix-template.md](assets/coverage-matrix-template.md) quando o usuário não tiver especificado um formato diferente.
3. Mantenha as colunas estáveis para que trabalhos posteriores de sincronização e relatório possam reutilizar a matriz.
4. Encaminhe a matriz para a intenção de dispatcher `review_api_test_coverage_plan` para aprovação explícita.
5. Se existirem cenários de divergência, envie as linhas de divergência aprovadas para `../../documentation/contract-mismatches/SKILL.md`.

Se o routing do dispatcher não estiver disponível, use `../review/SKILL.md` para aprovação.

## 5. Exemplos

1. Entrada: `Generate coverage for Orders from AUTH-US02 and openapi/orders.yaml.`
   Saída: Uma matriz que combina a cobertura da história com validações e erros derivados do contrato.
2. Entrada: `Generate coverage for the live Petstore API and capture known drift from OpenAPI.`
   Saída: Uma matriz com linhas separadas para caminho feliz, negativo e divergência de contrato.
3. Entrada: `Generate coverage for the billing API, but prioritize the Payments and Refunds tags first.`
   Saída: Uma matriz agrupada por tag, com Payments e Refunds ordenadas antes dos demais grupos de tags.

## 6. Solução de Problemas

1. Problema: O contrato contém endpoints fora do escopo do usuário.
   Solução: Exclua-os explicitamente em vez de descartá-los silenciosamente.
2. Problema: A API em produção já se comporta de forma diferente do contrato.
   Solução: Adicione linhas dedicadas de `Divergência de contrato` e mantenha-as rastreáveis tanto ao caminho do contrato quanto à evidência observada em tempo de execução.
3. Problema: O contrato tem muitas tags e a matriz fica poluída.
   Solução: Mantenha apenas as tags dentro do escopo, ordene-as explicitamente e agrupe as linhas sob os títulos de tag restantes.

---
name: restassured-documentation-bdd
description: Alias legado específico do Rest Assured para formatação de casos em BDD. Prefira a skill independente `test-artifact-export-skill` para Gherkin, BDD e renderização de casos prontos para exportação, e use esta apenas quando as convenções locais do Rest Assured precisarem ser preservadas explicitamente.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: test-artifact-formatting, restassured-legacy-test-case-formatting
  dispatcher-accepted-intents: render_test_artifact, export_test_cases
  dispatcher-input-artifacts: approved_test_cases, normalized_test_case_model, scenario_list
  dispatcher-output-artifacts: formatted_test_artifact, export_ready_case_set
  dispatcher-stack-tags: restassured, documentation, legacy-alias
  dispatcher-risk: low
  dispatcher-writes-files: true
---

# Documentar Casos De Teste Em BDD

## 1. Armazene E Organize Os Arquivos

1. Armazene os arquivos de feature em `docs/features/` ou `docs/tests/features/`.
2. Crie um arquivo `.feature` por capacidade de API, feature ou grupo de recursos.
3. Agrupe os cenários por requisito ou regra de negócio, não apenas pelo método HTTP bruto.
4. Mantenha arquivos de índice agregados em `docs/testing/` como opcionais; trate os próprios arquivos `.feature` como os artefatos narrativos canônicos.
5. Para requisitos não triviais, documente ao menos três cenários:
   1. `MSS` para o caminho de sucesso principal.
   2. `EXT` para variações válidas relevantes.
   3. `ERR` para comportamento de validação, autenticação, não encontrado, conflito ou desvio de contrato.
6. Para leituras triviais de baixo risco, um cenário `MSS` é suficiente.

## 2. Use A Estrutura Gherkin Padrão

1. Comece com uma declaração `Feature:` que nomeie a capacidade de API.
2. Use `Background:` apenas para configuração compartilhada, como ambiente base, estado de autenticação, dados semeados ou versão do contrato.
3. Use `Scenario:` para casos únicos e `Scenario Outline:` apenas quando o mesmo comportamento realmente variar por dado.
4. Use tabelas `Examples:` para variações de dados compactas.
5. Adicione tags acima dos cenários para ids de requisito, ids de operação e escopo, como `@smoke`, `@regression`, `@contract`, `@negative` ou `@US-123`.

## 3. Escreva Passos Focados Em API

1. Coloque ambiente, estado de autenticação ou dados semeados em `Given`.
2. Coloque as ações de requisição em `When`.
3. Coloque status, content type, cabeçalhos críticos, semântica do corpo e efeitos colaterais em `Then`.
4. Use `And` e `But` apenas para estender claramente a cláusula atual.
5. Mantenha a redação legível para o negócio e específica da API.
6. Não transforme o cenário em uma transcrição de baixo valor da sintaxe HTTP bruta.

## 4. Comece A Partir Do Template

1. Comece a partir de [feature-template.feature](assets/feature-template.feature) para novos arquivos de capacidade.
2. Mantenha os títulos dos cenários estáveis, pois os relatórios de rastreabilidade linkam para eles.
3. Mantenha um arquivo de feature por capacidade ou grupo de recursos; não colapse o serviço inteiro em um único arquivo gigante.

## 5. Regras De Profundidade

1. Sempre inclua um cenário `MSS` padrão para a requisição válida principal.
2. Adicione cobertura `EXT` para campos opcionais, filtros alternativos, paginação, ordenação ou variantes específicas de papel válidas.
3. Adicione cobertura `ERR` para entrada inválida, acesso não autorizado, recursos ausentes, requisições duplicadas ou desvio de contrato.
4. Adicione um cenário de desvio dedicado quando o comportamento em tempo de execução não corresponder ao contrato documentado.

## 6. Exemplo

```gherkin
@SPC-OWN-003 @addOwner @workflow
Feature: Owner management

  Scenario: Create an owner with required fields
    Given the Spring Petclinic API is available
    And no owner exists for the generated last name
    When a client submits a valid owner payload to POST /api/owners
    Then the response status is 201
    And the response body contains the created owner id
    And the created owner can be retrieved by id
```

## 7. Exemplos

1. Entrada: `Write BDD for GET /orders/{id} unauthorized access.`
   Saída: Um cenário `ERR` marcado com passos `Given`, `When` e `Then` para o comportamento `401`.
2. Entrada: `Document the create-order requirement in BDD.`
   Saída: Cenários `MSS`, `EXT` e `ERR` separados, a menos que o requisito seja trivial.

## 8. Solução De Problemas

1. Problema: O cenário lê como uma transcrição de comando curl.
   Correção: Mantenha os passos comportamentais e mova o detalhe de payload bruto para tabelas de dados ou examples apenas quando necessário.
2. Problema: Um arquivo de feature mistura capacidades não relacionadas.
   Correção: Divida por recurso ou capacidade de negócio.
3. Problema: Um requisito complexo tem apenas um cenário.
   Correção: Adicione os cenários `EXT` e `ERR` ausentes antes de considerar a documentação completa.

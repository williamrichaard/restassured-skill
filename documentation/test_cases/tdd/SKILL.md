---
name: restassured-documentation-tdd
description: Alias legado específico do Rest Assured para documentação de casos no estilo TDD. Prefira a skill independente `test-artifact-export-skill` para formatar casos de teste aprovados ou construir artefatos prontos para exportação, e use esta apenas quando as convenções locais do Rest Assured precisarem ser preservadas explicitamente.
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

# Documentar Casos De Teste Em TDD

## 1. Armazene E Organize Os Arquivos

1. Armazene os documentos TDD em `docs/tests/`.
2. Espelhe a estrutura da automação ou do domínio de negócio com pastas de feature como `docs/tests/orders/` ou `docs/tests/auth/`.
3. Crie um arquivo `.md` por cenário executável, não um arquivo por épico.
4. Nomeie os arquivos com um propósito de cenário estável e uma classificação, como `create-order-mss.md`, `create-order-optional-fields-ext.md` ou `create-order-missing-customer-err.md`.
5. Para requisitos não triviais ou de alto risco, documente múltiplos cenários:
   1. `MSS` para o caminho de sucesso principal.
   2. `EXT` para variantes válidas, como campos opcionais ou filtros alternativos.
   3. `ERR` para comportamento de validação, autenticação, não encontrado, conflito ou desvio de contrato.
6. Para leituras triviais de baixo risco, um cenário `MSS` é suficiente.
7. Não force cenários redundantes quando o requisito não tiver variação significativa.

## 2. Use Exatamente Esta Estrutura De Caso

1. Escreva os campos nesta ordem:
   1. `title`
   2. `description`
   3. `test_suite`
   4. `Covered requirement`
   5. `preconditions`
   6. `steps`
   7. `execution_type`
   8. `design_status`
   9. `test_engineer`
   10. `test_level`
   11. `jira`
   12. `Test script`
2. Mantenha `title` informativo e único. Inclua a referência do requisito ou contrato, a classificação do cenário e um nome de comportamento conciso.
3. Mantenha `preconditions` como uma lista com letras: `A)`, `B)`, `C)`.
4. Mantenha `steps` como uma tabela markdown com as colunas `Step`, `Action` e `Expected result`.
5. Mantenha `execution_type` como `Automated`, a menos que o usuário queira explicitamente casos manuais.
6. Use `design_status` como `Draft`, `Ready` ou `Obsolete`.
7. Mantenha `Test script` granular. Link para o arquivo de teste Java exato e para o método de teste ou nome de exibição específico, não apenas para o arquivo.

## 3. Torne O Conteúdo Específico Da API

1. Descreva o comportamento da API, não o comportamento da UI.
2. Coloque o estado de autenticação, os dados semeados, as feature flags ou os detalhes da versão do contrato em `preconditions`.
3. Em `steps`, descreva a ação de requisição em um nível alto e coloque status, content type, cabeçalhos, semântica do corpo e efeitos colaterais em `Expected result`.
4. Inclua caminhos de contrato, ids de operação, ids de requisito ou ids de critério de aceitação em `Covered requirement`.
5. Quando o comportamento em tempo de execução diferir do contrato documentado, documente a expectativa executável real e referencie o artefato de divergência separadamente.

## 4. Comece A Partir Do Template

1. Comece a partir de [tdd-case-template.md](assets/tdd-case-template.md) para novos arquivos de caso.
2. Mantenha a ordem dos campos inalterada para que o trabalho posterior de sincronização e rastreabilidade permaneça determinístico.
3. Use arquivos de índice agregados em `docs/testing/tdd/` apenas como auxílio de navegação quando o repositório quiser isso.

## 5. Template

```markdown
title: [ORD-POST-001] MSS: Create order with required fields
description: Validates successful order creation for the standard required-field payload.
test_suite: Orders
Covered requirement: US-123, POST /api/orders, operationId=createOrder
preconditions:
A) The API is running.
B) Authentication is configured for a valid user.
C) No conflicting order id is pre-seeded.
steps:
| Step | Action | Expected result |
|---|---|---|
| 1 | Send `POST /api/orders` with a valid required-field payload | Status `201` is returned with JSON content. |
| 2 | Inspect the response body | The response includes the created order id and submitted business fields. |
| 3 | Retrieve the new order through `GET /api/orders/{id}` | The order is persisted and matches the creation response. |
execution_type: Automated
design_status: Ready
test_engineer: Codex
test_level: 1
jira: N/A
Test script: [OrderApiTest.java](C:/repo/tests/src/test/java/com/example/orders/OrderApiTest.java)#createOrderWithRequiredFields
```

## 6. Decisão De Profundidade Do Cenário

1. Use `MSS`, `EXT` e `ERR` para requisitos de CRUD, autenticação, validação intensiva, workflow ou sensíveis à integração.
2. Use apenas `MSS` para leituras estáveis de baixo risco quando dados opcionais e caminhos de erro agregam pouco valor.
3. Adicione um cenário dedicado de desvio ou compatibilidade quando o comportamento real em tempo de execução contradisser o contrato ou o requisito.

## 7. Exemplos

1. Entrada: `Document POST /orders missing-customer-id as TDD.`
   Saída: Um caso markdown `ERR` dedicado, com precondições com letras, uma tabela de passos e um link direto para o método de teste Rest Assured negativo.
2. Entrada: `Document the owner create flow as TDD.`
   Saída: Um caso `MSS` para a criação bem-sucedida e casos `EXT` ou `ERR` separados apenas quando o requisito variar de forma significativa.

## 8. Solução De Problemas

1. Problema: O arquivo de automação contém múltiplos métodos de teste.
   Correção: Aponte `Test script` para o método exato, não apenas para o arquivo.
2. Problema: O caso lê como uma transcrição HTTP bruta.
   Correção: Mantenha a ação concisa e mova os detalhes de protocolo para o resultado esperado apenas onde forem relevantes.
3. Problema: Um único documento mistura comportamento de sucesso, variação e erro.
   Correção: Divida em arquivos de cenário separados e classifique-os como `MSS`, `EXT` ou `ERR`.

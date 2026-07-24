---
name: restassured-documentation-plaintext
description: Alias legado específico do Rest Assured para formatação de casos em texto simples. Prefira a skill independente `test-artifact-export-skill` para saída narrativa leve de casos, e use esta apenas quando as convenções locais do Rest Assured precisarem ser preservadas explicitamente.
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

# Documentar Casos De Teste Em Texto Simples

## 1. Armazene E Organize Os Arquivos

1. Armazene os casos em texto simples em `docs/tests/<feature>/`.
2. Crie um arquivo `.md` ou `.txt` por cenário, mesmo neste modo leve.
3. Nomeie os arquivos com o propósito do cenário e a classificação, por exemplo `list-vets-mss.md` ou `missing-owner-err.txt`.
4. Para requisitos não triviais, mantenha arquivos separados para `MSS`, `EXT` e `ERR` em vez de misturá-los em uma única narrativa.
5. Use arquivos agregados em `docs/testing/` apenas como índices quando o repositório quiser um resumo.

## 2. Use Esta Estrutura Leve

1. Comece com `Title`.
2. Adicione `Purpose`.
3. Adicione `Covered requirement`.
4. Adicione `Preconditions`.
5. Adicione `Flow`.
6. Adicione `Expected outcome`.
7. Adicione `Test script`.
8. Mantenha a redação concisa, legível e ainda rastreável.

## 3. Regras De Conteúdo

1. Declare o objetivo do teste claramente na primeira frase.
2. Mencione qualquer configuração ou estado de autenticação antes de o fluxo começar.
3. Descreva o fluxo de requisição em uma sequência lógica.
4. Declare o status esperado, os cabeçalhos importantes, os campos de negócio e os efeitos colaterais.
5. Link para o método de teste Java exato em `Test script`.
6. Mantenha o conteúdo específico da API. Não use linguagem de UI.

## 4. Comece A Partir Do Template

1. Comece a partir de [plain-text-case-template.md](assets/plain-text-case-template.md) para novos documentos de cenário leves.
2. Mantenha os títulos estáveis para que a rastreabilidade e o trabalho de sincronização de documentação reconheçam a forma do arquivo de maneira consistente.

## 5. Exemplo

```markdown
Title: [SPC-OWN-002] ERR: Missing owner lookup
Purpose: Capture the runtime behavior when a client requests an owner id that does not exist.
Covered requirement: GET /api/owners/{ownerId}, operationId=getOwner, SPC-OWN-002
Preconditions:
- The API is running.
- Owner id `999999` does not exist.
Flow:
- Send `GET /api/owners/999999`.
- Observe the returned status and payload behavior.
Expected outcome:
- The runtime returns status `404`.
- The mismatch report records that the documented problem-detail payload is not returned.
Test script: [OwnerReadApiTest.java](C:/repo/src/test/java/com/example/owner/OwnerReadApiTest.java)#missingOwnerReturnsBare404AtRuntime
```

## 6. Casos De Uso

1. Use este formato para revisões rápidas ou alinhamento leve com stakeholders.
2. Use este formato quando o usuário rejeitar estruturas formais de TDD ou BDD.
3. Use este formato quando a equipe quiser notas legíveis sem perder a rastreabilidade.

## 7. Solução De Problemas

1. Problema: Detalhes importantes da resposta estão ausentes.
   Correção: Adicione explicitamente o status esperado, os cabeçalhos críticos, os campos de negócio e os efeitos colaterais.
2. Problema: O documento vira um parágrafo vago sem rastreabilidade.
   Correção: Reintroduza `Covered requirement` e `Test script` explicitamente.
3. Problema: Um único documento cobre comportamentos demais.
   Correção: Divida em um arquivo de cenário por comportamento, mesmo no modo texto simples.

---
name: restassured-documentation-assertion-strength-report
description: Use quando o Codex precisar avaliar se os testes Rest Assured são fracos, moderados ou fortes com base nas asserções que fazem, na quantidade de comportamento da API que verificam e se vão além das checagens de status code.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: assertion-review, api-assertion-strength-review
  dispatcher-accepted-intents: assess_api_assertion_strength
  dispatcher-input-artifacts: api_test_suite, repo_context
  dispatcher-output-artifacts: assertion_strength_report, review_findings
  dispatcher-stack-tags: restassured, documentation, review
  dispatcher-risk: low
  dispatcher-writes-files: false
---

# Gerar Relatório de Força de Asserções

## 1. Reúna As Entradas

1. Exija as fontes dos testes Rest Assured.
2. Exija `docs/testing/test-mapping-report.md` quando o contexto do endpoint for necessário.

## 2. Escolha Os Arquivos

1. Prefira `docs/testing/assertion-strength-report.md`.
2. Quando o usuário quiser um relatório amigável para humanos, gere também `docs/testing/html/assertion-strength-report.html`.

## 3. Construa A Avaliação

1. Pontue cada método de teste a partir do código, não de suposições.
2. Detecte asserções de status, header, content-type, body, schema e estilo workflow.
3. Classifique cada método de teste como `Weak`, `Moderate` ou `Strong`.
4. Aponte testes que só verificam status codes ou apenas comportamento em nível de transporte.
5. Recomende onde asserções semânticas devem ser adicionadas em seguida.

## 4. Formato De Saída

1. Comece a partir de [assertion-strength-report-template.md](assets/assertion-strength-report-template.md).
2. Mantenha os títulos de seção exatamente estáveis.
3. Execute `python scripts/generate_assertion_strength_report.py --tests-root <tests-root> --mapping <mapping-md> --output-md <report-md> --output-html <report-html>`.

## 5. Mantenha Acionável

1. Destaque primeiro os testes mais fracos.
2. Explique por que um teste é fraco ou forte.
3. Atualize o artefato de session-state depois de gerar ou alterar o relatório.

## 6. Exemplos

1. Entrada: `Which tests only assert status codes?`
   Saída: Crie um relatório de força de asserções que classifique os testes e isole os fracos.
2. Entrada: `Assess the quality of these Rest Assured assertions.`
   Saída: Produza um relatório markdown e HTML com pontos fortes, fracos e as próximas asserções recomendadas.

## 7. Solução De Problemas

1. Problema: O mesmo método de teste mistura várias requisições.
   Correção: Pontue o método inteiro e classifique-o como orientado a workflow quando houver múltiplas chamadas HTTP.
2. Problema: O repositório usa métodos auxiliares para asserções.
   Correção: Marque o resultado como aproximado e recomende revisão manual para os testes afetados.
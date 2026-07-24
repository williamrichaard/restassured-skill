title: [API-XXX-001] MSS: Descreva o comportamento do cenário
description: Resuma a intenção do cenário em uma frase.
test_suite: <Feature or resource>
Covered requirement: <Story ID>, <Contract path>, operationId=<operationId>
preconditions:
A) A API está em execução.
B) A autenticação e os dados de teste estão preparados.
C) Qualquer configuração específica do cenário está completa.
steps:
| Step | Action | Expected result |
|---|---|---|
| 1 | Execute a ação principal da API. | O status e o content type esperados são retornados. |
| 2 | Inspecione os dados retornados. | Os campos de negócio e cabeçalhos obrigatórios estão corretos. |
| 3 | Verifique qualquer leitura de acompanhamento ou efeito colateral. | O estado do sistema corresponde ao resultado esperado. |
execution_type: Automated
design_status: Draft
test_engineer: Codex
test_level: 1
jira: N/A
Test script: [ExampleApiTest.java](C:/repo/src/test/java/com/example/api/ExampleApiTest.java)#exampleScenario

Title: [API-XXX-001] MSS: Descreva o comportamento do cenário
Purpose: Explique o objetivo do cenário em uma frase.
Covered requirement: <Story ID>, <Contract path>, operationId=<operationId>
Preconditions:
- A API está em execução.
- A autenticação e os dados de teste estão preparados.
- Qualquer configuração específica do cenário está completa.
Flow:
- Execute a ação principal da API.
- Observe a resposta e quaisquer efeitos colaterais.
Expected outcome:
- O status e o content type esperados são retornados.
- Os campos de negócio, cabeçalhos e efeitos colaterais obrigatórios estão corretos.
Test script: [ExampleApiTest.java](C:/repo/src/test/java/com/example/api/ExampleApiTest.java)#exampleScenario

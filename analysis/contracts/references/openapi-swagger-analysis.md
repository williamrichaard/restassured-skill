# Análise de OpenAPI e Swagger

1. Use `operationId` quando presente; caso contrário, use o método mais o path.
2. Trate os campos de requisição `required` como candidatos de validação obrigatórios.
3. Trate enums, patterns, restrições de min/max e formats como candidatos de limite (boundary).
4. Trate os blocos `security` como direcionadores de cenário de autenticação.
5. Trate cada código de resposta documentado como um candidato de cenário explícito.
6. Sinalize comportamento de erro não documentado em vez de supô-lo.
7. Use `tags` como metadado de planejamento, não apenas como rótulos. Elas costumam ser a forma mais limpa de priorizar grupos de cenários quando o usuário pensa em termos de domínios de negócio.
8. Quando as tags forem amplas demais ou inconsistentes, volte a usar os requisitos de negócio ou os agrupamentos por path em vez de forçar a ordenação por tag.

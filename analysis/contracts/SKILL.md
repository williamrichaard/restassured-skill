---
name: restassured-analysis-contracts
description: Use quando o Codex precisar derivar cenários de teste Rest Assured a partir de contratos OpenAPI ou Swagger, incluindo endpoints, métodos, schemas, regras de autenticação, códigos de status e condições de erro.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: contract-analysis, restassured-contract-analysis
  dispatcher-accepted-intents: analyze_api_contract
  dispatcher-input-artifacts: api_contract, openapi_spec, repo_context
  dispatcher-output-artifacts: contract_analysis, api_test_candidates, open_questions
  dispatcher-stack-tags: restassured, analysis, contract
  dispatcher-risk: low
  dispatcher-writes-files: false
---

# Analisar Contratos REST

## 1. Carregar o Contrato

1. Prefira arquivos OpenAPI ou Swagger já presentes no repositório.
2. Execute `python scripts/extract_openapi_summary.py --input <path-or-url>` para produzir um resumo normalizado.
3. Leia [openapi-swagger-analysis.md](references/openapi-swagger-analysis.md) quando o contrato contiver recursos avançados.

## 2. Extrair a Superfície Testável

1. Liste paths, métodos, tags e operation IDs.
2. Liste os esquemas de autenticação e quais operações os exigem.
3. Liste os parâmetros de path, query, header e body.
4. Liste os campos de requisição obrigatórios versus opcionais.
5. Liste os códigos de status documentados, schemas de resposta e payloads de erro.
6. Use a saída do script como o resumo base e leia o contrato bruto apenas para detalhes não resolvidos.

## 3. Escolher o Modo de Asserção

1. Use o modo `runtime-aligned` quando a suíte existir para comprovar o comportamento real do serviço em produção que os consumidores efetivamente recebem.
2. Use o modo `contract-enforcement` quando o objetivo for conformidade estrita com a especificação, detecção de desvio (drift) ou reforço do contrato.
3. Use o modo `mixed` quando ambos importarem: mantenha os testes de regressão alinhados ao runtime separados das verificações de enforcement de contrato.
4. Registre o modo escolhido no plano de cobertura para que a implementação e o relato permaneçam consistentes.
5. Registre as tags predominantes do OpenAPI e qualquer prioridade explícita do usuário para as tags, de modo que o planejamento de cobertura possa ordenar o trabalho de forma intencional.

## 4. Converter em Candidatos de Teste

1. Crie candidatos de caminho feliz para cada operação dentro do escopo.
2. Crie candidatos de validação para campos obrigatórios, formatos, enums e limites (boundaries).
3. Crie candidatos de autorização a partir dos requisitos de segurança.
4. Crie candidatos negativos a partir das respostas `4xx` e `5xx` documentadas.
5. No modo `contract-enforcement` ou `mixed`, adicione candidatos explícitos de detecção de desvio para status, content type, autenticação, campos obrigatórios e formato do schema.
6. Sinalize comportamento não documentado em vez de inventar resultados esperados.
7. Agrupe os candidatos por tag antes de repassá-los ao planejamento de cobertura quando o contrato for rico em tags ou o usuário tiver pedido ordenação por prioridade de domínio.

## 5. Combinar com os Requisitos de Negócio

1. Prefira os requisitos de negócio quando forem mais específicos do que o contrato.
2. Sinalize conflitos em vez de escolher uma fonte silenciosamente.
3. Repasse o resultado combinado para `../../coverage_plan/generation/SKILL.md`.

## 5. Exemplos

1. Entrada: `Derive tests from openapi/orders.yaml.`
   Saída: Uma matriz normalizada de operações, validações, regras de autenticação e respostas de erro, pronta para o planejamento de cobertura.

## 6. Solução de Problemas

1. Problema: O contrato está em YAML e o parsing falha.
   Solução: Instale `PyYAML` ou converta o arquivo para JSON e execute o script novamente.
2. Problema: O contrato omite regras de negócio, como efeitos colaterais de estoque.
   Solução: Combine com as user stories antes de finalizar a lista de cenários.
3. Problema: O runtime real já diverge do contrato.
   Solução: Escolha o modo `mixed`, a menos que o usuário tenha pedido enforcement puro do contrato.

---
name: restassured-virtualization
description: Use quando o Codex precisar simular serviços HTTP downstream para suítes do Rest Assured com WireMock, mapeamentos de stub, latência, retries, injeção de falhas ou isolamento de dependências de terceiros instáveis.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: service-virtualization, api-dependency-virtualization
  dispatcher-accepted-intents: virtualize_api_dependencies
  dispatcher-input-artifacts: dependency_contract, virtualization_scope, repo_context
  dispatcher-output-artifacts: virtualization_config, test_stubs, guidance
  dispatcher-stack-tags: restassured, virtualization, api-testing
  dispatcher-risk: medium
  dispatcher-writes-files: true
---

# Virtualização de Serviços

## 1. Decida Se Deve Usar Mock

1. Faça mock apenas de dependências de terceiros ou instáveis.
2. Mantenha dependências reais para o sistema sob teste sempre que for prático.
3. Leia [when-to-mock-vs-real.md](references/when-to-mock-vs-real.md) antes de adicionar stubs.

## 2. Crie a Camada de Stub

1. Use o WireMock para dependências HTTP downstream.
2. Modele primeiro os stubs estáveis de caminho feliz.
3. Adicione comportamento negativo apenas quando o cenário exigir.
4. Leia [wiremock-patterns.md](references/wiremock-patterns.md) para a estrutura dos stubs.

## 3. Injete Modos de Falha

1. Adicione latência, resets, payloads malformados e status de erro deliberadamente.
2. Leia [fault-injection.md](references/fault-injection.md) antes de escrever testes de resiliência.

## 4. Verifique a Intenção

1. Assegure que o sistema sob teste tratou corretamente o comportamento da dependência.
2. Assegure que o stub foi chamado apenas quando a verificação de interação importar.

## 5. Exemplos

1. Entrada: `Simulate the shipping provider timing out.`
   Saída: Adicione uma resposta com atraso no WireMock e assegure que a API retorna o erro de fallback documentado.
2. Entrada: `Stub the tax provider for local CI.`
   Saída: Adicione stubs determinísticos de sucesso e de falha de validação, depois direcione os testes para a base URL do stub.

## 6. Solução de Problemas

1. Problema: A suíte ainda chama a dependência real.
   Correção: Verifique se o serviço sob teste aponta para a base URL do stub.
2. Problema: Desvio de contrato quebra o stub.
   Correção: Reconstrua o stub a partir do contrato mais recente ou de amostras de resposta.
---
name: restassured-analysis-contracts-soap
description: Use quando o Codex precisar derivar cenários de teste de serviço a partir de contratos WSDL ou SOAP e traduzi-los em verificações HTTP e XML que ainda possam ser implementadas com Rest Assured quando apropriado.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: soap-contract-analysis, restassured-soap-contract-analysis
  dispatcher-accepted-intents: analyze_soap_contract
  dispatcher-input-artifacts: wsdl_contract, repo_context
  dispatcher-output-artifacts: contract_analysis, api_test_candidates, open_questions
  dispatcher-stack-tags: restassured, analysis, soap
  dispatcher-risk: low
  dispatcher-writes-files: false
---

# Analisar Contratos SOAP

## 1. Confirmar o Escopo

1. Confirme que SOAP ou WSDL está realmente no escopo.
2. Mantenha esta skill para análise de contrato e desenho de cenários.
3. Escale se o usuário espera um framework SOAP dedicado em vez de verificações HTTP e XML baseadas em Rest Assured.

## 2. Carregar o Contrato

1. Execute `python scripts/extract_wsdl_summary.py --input <path>` para extrair services, ports e operations.
2. Leia [wsdl-analysis.md](references/wsdl-analysis.md) quando namespaces ou bindings forem complexos.

## 3. Extrair a Superfície Testável

1. Liste services, ports, operations e SOAP actions.
2. Liste os elementos obrigatórios da requisição e os elementos esperados da resposta, quando visíveis.
3. Liste os contratos de fault e os códigos de fault, quando declarados.

## 4. Converter em Candidatos de Teste

1. Crie candidatos de caminho feliz para cada operation.
2. Crie candidatos de validação XML para campos obrigatórios e namespaces.
3. Crie candidatos de caminho de falha a partir dos SOAP faults declarados.
4. Sinalize explicitamente os casos de WS-Security e de anexos complexos.

## 5. Exemplos

1. Entrada: `Derive tests from legacy/customer.wsdl.`
   Saída: Uma matriz de operações SOAP com os elementos XML obrigatórios, faults e questões de autenticação.

## 6. Solução de Problemas

1. Problema: O WSDL importa esquemas externos que estão ausentes.
   Solução: Resolva o conjunto de esquemas antes de finalizar a lista de cenários.
2. Problema: O alvo usa WS-Security pesado ou anexos.
   Solução: Deixe claro que o Rest Assured pode não ser a melhor ferramenta de implementação principal para essa vertente.

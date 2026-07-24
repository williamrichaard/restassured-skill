@API_XXX_001 @operationId @resource @smoke
Feature: Descreva a capacidade da API

  Background:
    Given a API está disponível
    And uma autenticação válida está configurada

  Scenario: MSS - Comportamento principal de sucesso
    Given os dados de domínio necessários estão preparados
    When o cliente executa a ação principal da API
    Then o status da resposta é o código de sucesso esperado
    And o corpo da resposta contém os dados de negócio esperados

  @regression
  Scenario: EXT - Comportamento de variante válida
    Given a API está disponível
    When o cliente executa a ação de variante da API
    Then o status da resposta é o código de sucesso esperado
    And as regras de negócio específicas da variante são satisfeitas

  @negative
  Scenario: ERR - Comportamento de validação ou desvio de contrato
    Given a API está disponível
    When o cliente executa a ação inválida ou conflitante da API
    Then o status da resposta reflete o comportamento em tempo de execução
    And o corpo da resposta ou as notas de divergência explicam o resultado

# Matriz de Cobertura

| ID do Cenário | Funcionalidade | Endpoint ou Operação | Cenário | Tipo | Prioridade | Origem | Tag de Execução | Status |
|---|---|---|---|---|---|---|---|---|
| ORD-001 | Pedidos | `POST /orders` | Criar pedido com payload válido | Caminho feliz | Alta | `ORD-US01`, `createOrder` | `smoke`, `regression` | Proposto |

## Regras das Colunas

1. `ID do Cenário`: Use um identificador local estável.
2. `Funcionalidade`: Use a funcionalidade de negócio ou a família de endpoints.
3. `Endpoint ou Operação`: Use o caminho REST mais o método, ou o nome da operação WSDL.
4. `Cenário`: Descreva apenas um comportamento testável.
5. `Tipo`: Use valores como `Caminho feliz`, `Validação`, `Autenticação`, `Negativo`, `Fluxo de trabalho`, `Integração` ou `Contrato`.
6. `Prioridade`: Use `Alta`, `Média` ou `Baixa`.
7. `Origem`: Inclua IDs de requisitos, IDs de operação do contrato ou operações WSDL.
8. `Tag de Execução`: Liste os grupos de execução pretendidos, como `smoke`, `regression`, `contract` ou `integration`.
9. `Status`: Use `Proposto`, `Aprovado`, `Adiado`, `Bloqueado` ou `Implementado`.

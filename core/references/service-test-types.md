# Tipos De Teste De Serviço

| Tipo | Objetivo | Tag JUnit típica |
|---|---|---|
| Smoke | Confirmar a saúde do sistema e um caminho crítico | `smoke` |
| Regressão | Validar comportamento de negócio estável | `regression` |
| Contrato | Validar a estabilidade do schema e do contrato em nível de campo | `contract` |
| Integração | Validar o comportamento com dependências reais | `integration` |
| Negativo | Validar falhas e tratamento de abuso | `negative` |
| Fluxo de trabalho | Validar mudanças de estado em múltiplas etapas | `workflow` |

# Quando Usar Mock Ou Real

| Situação | Usar Dependência Real | Usar Stub |
|---|---|---|
| Banco de dados ou fila própria | Sim | Não |
| API de faturamento de terceiros | Não | Sim |
| Sandbox instável | Talvez | Frequentemente sim |
| Verificação de contrato com o provedor | Prefira verificações reais ou de contrato do provedor | Não |

# Índice de Erros

| Erro | Causa Provável | Correção |
|---|---|---|
| `Connection refused` | Serviço não está em execução ou `BASE_URL` incorreta | Inicie o serviço ou corrija a URL |
| `SSLHandshakeException` | Divergência de TLS ou certificado autoassinado | Corrija a configuração de trust; não use SSL relaxado como padrão |
| `No tests found` | Runner ou filtro incorretos | Verifique a configuração do JUnit 5 e a task de teste |
| `JsonPathException` | Path do body incorreto ou response não é JSON | Inspecione o content type e o corpo do response |
| `401 Unauthorized` | Autenticação ausente ou inválida | Corrija a geração do token ou os headers |

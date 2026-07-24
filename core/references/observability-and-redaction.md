# Observabilidade E Redação De Dados

1. Prefira `log().ifValidationFails()` em vez de `log().all()`.
2. Oculte `Authorization`, `Cookie`, `Set-Cookie`, `X-Api-Key` e identificadores pessoais.
3. Anexe IDs de correlação para facilitar a triagem.

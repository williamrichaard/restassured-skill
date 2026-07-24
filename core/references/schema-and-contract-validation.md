# Validação De Schema E Contrato

1. Use validação de JSON schema para garantias estruturais estáveis.
2. Mantenha as asserções de negócio mesmo quando existir validação de schema.
3. Valide os campos obrigatórios e opcionais a partir dos artefatos OpenAPI ou Swagger.
4. Falhe de forma explícita em status codes não documentados.

## Exemplo

```java
then()
    .body(matchesJsonSchemaInClasspath("schemas/orders/create-order-response.json"));
```

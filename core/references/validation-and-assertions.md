# Validação E Asserções

1. Verifique o status primeiro.
2. Em seguida, verifique o `Content-Type`.
3. Em seguida, verifique os headers obrigatórios.
4. Em seguida, verifique os campos semânticos do body.
5. Por último, verifique efeitos colaterais ou limpeza.

## Exemplo

```java
then()
    .statusCode(201)
    .contentType(ContentType.JSON)
    .body("id", notNullValue())
    .body("status", equalTo("CREATED"));
```

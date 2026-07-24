# Specs De Request E Response

## Regras Da Request Spec

1. Coloque a URI base, os headers comuns, os filtros de autenticação e o content type em uma request spec compartilhada.
2. Mantenha path params, query params e bodies específicos do cenário no teste.

## Regras Da Response Spec

1. Reutilize response specs apenas para expectativas estáveis, como `200 + JSON`.
2. Mantenha as asserções de negócio no cenário.

## Exemplo

```java
RequestSpecification api = new RequestSpecBuilder()
        .setBaseUri(baseUrl)
        .setContentType(ContentType.JSON)
        .build();
```

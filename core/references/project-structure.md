# Estrutura Do Projeto

```text
src/test/java/com/example/api/
  clients/
  models/
  support/
  tests/
src/test/resources/
```

## Regras

1. Coloque as specs de request e response compartilhadas em `support/`.
2. Coloque wrappers de endpoint em `clients/` somente quando a repetição justificar.
3. Coloque os DTOs em `models/`.
4. Coloque as classes de cenário em `tests/`.

# Convenções da Família

## Layout de Diretórios

```text
src/test/java/<package>/
  clients/
  models/
  support/
  tests/
src/test/resources/
```

## Layout de Documentação

```text
docs/
  tests/
    <feature>/
      <scenario>-mss.md
      <scenario>-ext.md
      <scenario>-err.md
    features/
      <capability>.feature
  testing/
    test-mapping-report.md
    contract-mismatches.md
    coverage-gap-report.md
    documentation-sync-report.md
    html/
```

1. Mantenha os arquivos de caso TDD e em texto simples em `docs/tests/<feature>/`.
2. Mantenha um único arquivo TDD ou em texto simples canônico por cenário executável.
3. Mantenha os arquivos de feature BDD em `docs/features/` ou `docs/tests/features/`.
4. Mantenha `docs/testing/` para relatórios, índices e HTML gerado, e não como o local principal para o conteúdo de casos em nível de cenário.

## Nomenclatura

1. Nomeie as classes de teste por recurso ou fluxo de trabalho, por exemplo `OrdersApiTest`.
2. Nomeie as specs auxiliares por função, por exemplo `Specifications`, `AuthSupport` ou `ResponseChecks`.
3. Nomeie as tags do JUnit a partir da intenção de execução, por exemplo `smoke`, `regression`, `contract`, `integration`, `negative`.
4. Nomeie os documentos de cenário com um propósito estável e um sufixo de profundidade, como `create-order-mss.md` ou `missing-owner-err.md`.

## Convenções de Asserção

1. Verifique o status primeiro.
2. Em seguida, verifique o content type e os headers críticos.
3. Depois, verifique os campos semânticos.
4. Por último, verifique a limpeza ou os efeitos colaterais quando o cenário alterar dados.

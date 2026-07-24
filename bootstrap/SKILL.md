---
name: restassured-bootstrap
description: Use quando o Codex precisar criar, retrofitar ou normalizar um módulo de teste Java Rest Assured com JUnit 5, Maven ou Gradle, especificações compartilhadas e um smoke test inicial executável.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: test-bootstrap, restassured-bootstrap
  dispatcher-accepted-intents: bootstrap_api_test_module
  dispatcher-input-artifacts: repo_context, build_tool, target_module
  dispatcher-output-artifacts: bootstrap_changes, smoke_test, setup_guidance
  dispatcher-stack-tags: restassured, bootstrap, api-testing
  dispatcher-risk: high
  dispatcher-writes-files: true
---

# Bootstrap do Rest Assured

## 1. Inspecionar

1. Detecte a build tool a partir de `pom.xml`, `build.gradle` ou `build.gradle.kts`.
2. Detecte a versão do Java a partir das configurações do compilador, toolchains ou CI.
3. Detecte o test engine ativo a partir das dependências e dos testes existentes.
4. Detecte bibliotecas de teste HTTP existentes antes de adicionar o Rest Assured.

## 2. Escolher uma Base

1. Use JUnit 5 para trabalho novo, a menos que o repositório claramente padronize em TestNG.
2. Use Rest Assured `6.x` somente quando Java `17+` estiver disponível.
3. Use Rest Assured `5.5.x` para compatibilidade com Java `11`.
4. Adicione `json-schema-validator`, Testcontainers ou WireMock apenas quando a solicitação exigir.

## 3. Fazer o Scaffold

1. Execute `python bootstrap/scripts/init_restassured_module.py --help` para inspecionar as opções.
2. Execute o script com o path alvo, o package, a build tool e a versão do Java.
3. Passe um endpoint de smoke estável e conhecido com `--smoke-path` quando a API alvo não expuser `/health`.
4. Deixe o script derivar um nome de classe de smoke test específico do endpoint a partir de `--smoke-path`, ou sobrescreva-o explicitamente com `--smoke-class-name`.
5. Gere:
   1. As adições ao arquivo de build.
   2. `src/test/java/<package>/support/Specifications.java`.
   3. `src/test/java/<package>/tests/<DerivedSmokeClass>.java`.
   4. `src/test/resources/test.properties`.
6. Não sobrescreva arquivos do usuário, a menos que a solicitação permita explicitamente a substituição.

## 4. Verificar

1. Execute primeiro o comando de teste mais restrito.
2. Use o nome da classe de smoke test gerada para a primeira execução direcionada, por exemplo `mvn -Dtest=OpenapiSmokeTest test`.
3. Use o nome da classe de smoke test gerada para Gradle, por exemplo `./gradlew test --tests '*OpenapiSmokeTest'`.
4. Corrija variáveis de ambiente ausentes, base URLs ou configurações de TLS antes de escrever mais testes.

## 5. Ler Quando Necessário

1. Leia [bootstrap-checklist.md](references/bootstrap-checklist.md) antes de fazer o scaffold de um novo módulo.
2. Leia [dependency-matrix.md](references/dependency-matrix.md) ao escolher dependências ou a configuração de plugins.

## 6. Exemplos

1. Entrada: `Set up Maven JUnit 5 Rest Assured tests under services/orders.`
   Saída:
   ```bash
   python bootstrap/scripts/init_restassured_module.py --path services/orders --build maven --package com.example.orders --java-version 17
   ```
2. Entrada: `Retrofit this Gradle Java 11 repo without forcing a Java upgrade.`
   Saída:
   ```bash
   python bootstrap/scripts/init_restassured_module.py --path . --build gradle --package com.example.api --java-version 11 --restassured-version 5.5.7
   ```
3. Entrada: `Bootstrap tests for Swagger Petstore, using the OpenAPI endpoint as smoke check.`
   Saída:
   ```bash
   python bootstrap/scripts/init_restassured_module.py --path dry-run/petstore-tests --build maven --package com.example.petstore --java-version 17 --smoke-path /api/v3/openapi.json
   ```
4. Entrada: `Bootstrap tests for /store/inventory and force a specific smoke class name.`
   Saída:
   ```bash
   python bootstrap/scripts/init_restassured_module.py --path services/store-tests --build maven --package com.example.store --java-version 17 --smoke-path /store/inventory --smoke-class-name StoreInventorySmokeTest
   ```

## 7. Solução de Problemas

1. Problema: O repositório já tem apenas JUnit 4.
   Solução: Adicione o JUnit Jupiter com cuidado e atualize a task de teste selecionada ou a versão do Surefire.
2. Problema: O smoke test falha com `Connection refused`.
   Solução: Confirme o `BASE_URL` e a ordem de inicialização do servidor antes de alterar o teste.
3. Problema: O repositório alvo usa scripts Gradle em Kotlin.
   Solução: Gere a saída Gradle para a sintaxe `.kts` e mantenha o estilo existente do repositório.
4. Problema: O smoke test gerado usa o endpoint errado.
   Solução: Execute novamente o script de bootstrap com `--smoke-path` apontando para um endpoint estável exposto pela API alvo.
5. Problema: O nome da classe de smoke test gerada é genérico ou estranho demais.
   Solução: Execute novamente o script de bootstrap com `--smoke-class-name` e mantenha o path específico do endpoint.

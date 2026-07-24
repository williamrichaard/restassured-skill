# Maven e Gradle

## Maven

1. Use o Surefire para a execução normal dos testes.
2. Use o Failsafe somente quando o repositório já separar os testes de integração por fase.
3. Execute um escopo restrito com `mvn -Dtest=OrdersApiTest test`.

## Gradle

1. Use `useJUnitPlatform()`.
2. Execute um escopo restrito com `./gradlew test --tests '*OrdersApiTest'`.
3. Separe tasks customizadas somente quando o repositório já usar segmentação baseada em tags.

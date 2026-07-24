# Matriz de Dependências

## Maven

```xml
<dependencyManagement>
  <dependencies>
    <dependency>
      <groupId>io.rest-assured</groupId>
      <artifactId>rest-assured-bom</artifactId>
      <version>${restassured.version}</version>
      <type>pom</type>
      <scope>import</scope>
    </dependency>
  </dependencies>
</dependencyManagement>
```

## Dependências de Teste Comuns

| Necessidade | Dependência |
|---|---|
| Teste HTTP principal | `io.rest-assured:rest-assured` |
| Validação de JSON schema | `io.rest-assured:json-schema-validator` |
| JUnit 5 | `org.junit.jupiter:junit-jupiter` |
| Testes de integração em contêineres | `org.testcontainers:junit-jupiter` |
| Stub de serviço HTTP | `org.wiremock:wiremock` |

## Gradle

```kotlin
dependencies {
    testImplementation(platform("io.rest-assured:rest-assured-bom:$restAssuredVersion"))
    testImplementation("io.rest-assured:rest-assured")
    testImplementation("org.junit.jupiter:junit-jupiter")
}
```

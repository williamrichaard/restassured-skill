# Padrões de JUnit 5

## Anotações Preferidas

1. Use `@Test` para cenários únicos.
2. Use `@ParameterizedTest` para matrizes de validação e matrizes de status idempotentes.
3. Use `@Nested` para agrupar o comportamento de endpoints.
4. Use `@Tag` para smoke, regression, contract, integration e negative.
5. Use `@BeforeEach` apenas para setup leve.

## Exemplo

```java
@Tag("regression")
class OrdersApiTest {

    @Nested
    class CreateOrder {

        @Test
        void rejectsMissingCustomerId() {
        }
    }
}
```

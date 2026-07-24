# Padrões do WireMock

1. Faça correspondência por método, path, query params críticos e headers críticos.
2. Mantenha corpos de resposta em arquivos de recurso quando forem reutilizados.
3. Adicione estado de cenário apenas quando a ordem das chamadas importar.
4. Verifique chamadas com moderação; não acople demais os testes a ruído de implementação.

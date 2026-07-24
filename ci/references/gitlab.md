# GitLab CI

1. Use uma imagem Java compatível com a versão do módulo.
2. Inicie as dependências como services somente quando isso for mais simples do que usar Testcontainers.
3. Publique o JUnit XML via `artifacts:reports:junit`.

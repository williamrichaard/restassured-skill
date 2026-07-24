# Autenticação

## Regras

1. Centralize a obtenção do token.
2. Armazene tokens em cache somente quando forem estáveis e seguros para a suíte.
3. Prefira filters de request ou helpers de suporte em vez de headers copiados e colados.
4. Separe os papéis de usuário explicitamente.

## Padrões Comuns

1. Client credentials para APIs de serviço para serviço.
2. Tokens de endpoint de login para testes por papel de usuário.
3. Chaves estáticas de sandbox somente quando o ambiente exigir.

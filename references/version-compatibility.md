# Compatibilidade de Versões

| Java | Orientação para o Rest Assured | Ação |
|---|---|---|
| 17+ | Prefira `6.x` | Use a última versão 6.x compatível presente no repositório ou no padrão da organização |
| 11 | Prefira `5.5.x`, a menos que o repositório já tenha feito upgrade | Mantenha a linha 5.x para evitar um uplift forçado do Java |
| 8 | Trate como legado | Não adicione dependências modernas até que o usuário aprove um caminho de compatibilidade |

## Regras de Seleção

1. Leia o arquivo de build antes de escolher uma versão.
2. Combine com a versão já usada em outros pontos do mono-repo sempre que possível.
3. Prefira atualizar apenas o módulo alvo, não módulos não relacionados.
4. Mantenha o JUnit 5 como motor de teste padrão para trabalho novo.

# Receita Micronaut

1. Mantenha a ativação do ambiente Micronaut em test resources ou nas configurações de build.
2. Isole a configuração do cliente HTTP da lógica de asserção.
3. Reutilize o bootstrap de teste do Micronaut somente quando o repositório já o padronizar.

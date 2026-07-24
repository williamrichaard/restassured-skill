# Paralelização

1. Paralelize somente quando os testes forem isolados em termos de dados.
2. Mantenha dados de teste exclusivos entre os workers.
3. Evite estado global mutável compartilhado na configuração do Rest Assured.

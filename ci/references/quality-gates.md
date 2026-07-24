# Quality Gates

## Use Estes Gates Somente Quando A Equipe Pedir

1. Mantenha os quality gates baseados em relatório como opt-in.
2. Comece em modo apenas-aviso antes de mudar o pipeline para fail-fast.
3. Mantenha os gates alinhados em tempo de execução separados dos gates de contract-enforcement quando ambas as suítes existirem.

## Tipos De Gate Recomendados

1. Gate de cobertura
   - Falhe quando `Not covered > 0` para operações dentro do escopo.
   - Falhe quando `Contract drift > 0`, a menos que cada linha de desvio (drift) seja explicitamente aceita.
2. Gate de força das asserções
   - Falhe quando `Weak > 0` em suítes críticas.
   - Avise quando `Transport-only` ultrapassar o limite acordado.
3. Gate de contract-enforcement
   - Falhe apenas a esteira de contrato quando uma verificação estrita de conformidade com a especificação regredir.
4. Gate de atualidade do relatório
   - Regenere o pacote primeiro, para que o gate avalie os artifacts atuais.
5. Gate de avaliação determinística
   - Use `python scripts/evaluate_quality_gates.py` para que a lógica de limites não seja duplicada entre jobs de CI.

## Mantenha Os Gates Práticos

1. Não faça a esteira principal de regressão falhar apenas porque existe um teste de contrato com desvio conhecido (known-drift) em uma esteira de contrato separada.
2. Não use o formato da documentação narrativa como critério de gate. Documentação narrativa em BDD, TDD, texto simples, mista ou ausente deve permanecer válida.
3. Torne os limites explícitos em variáveis de CI ou parâmetros de build, em vez de fixá-los diretamente nos scripts.

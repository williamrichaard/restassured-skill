---
name: restassured-documentation-coverage-gap-report
description: Use quando o Codex precisar destacar áreas da API não cobertas, parcialmente cobertas, cobertas apenas por desvio (drift) ou com cobertura fraca, para que humanos possam priorizar o próximo trabalho no Rest Assured sem ler o relatório de rastreabilidade completo.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: coverage-gap-analysis, api-coverage-gap-reporting
  dispatcher-accepted-intents: report_api_coverage_gaps
  dispatcher-input-artifacts: coverage_plan, test_suite, traceability_artifacts
  dispatcher-output-artifacts: coverage_gap_report, risk_summary
  dispatcher-stack-tags: restassured, documentation, coverage
  dispatcher-risk: low
  dispatcher-writes-files: false
---

# Gerar Relatório De Lacunas De Cobertura

## 1. Reúna As Entradas

1. Exija o `docs/testing/test-mapping-report.md` atual.
2. Exija `docs/testing/contract-mismatches.md` quando existir.
3. Exija as matrizes de cobertura ativas quando contiverem lacunas ainda não refletidas na rastreabilidade.

## 2. Escolha Os Arquivos

1. Prefira `docs/testing/coverage-gap-report.md`.
2. Quando o usuário quiser navegação amigável para humanos, gere também `docs/testing/html/coverage-gap-report.html`.

## 3. Construa O Relatório

1. Trate as operações `Not covered`, `Partial` e `Contract drift` como lacunas primárias.
2. Inclua os bullets de lacuna explícitos do relatório de rastreabilidade.
3. Separe o relatório em resumo, lacunas de operação e recomendações de planejamento.
4. Mantenha uma linha de operação por endpoint e método em markdown.
5. Em HTML, agrupe as lacunas de operação por recurso e deixe a próxima ação evidente.

## 4. Formato De Saída

1. Comece a partir de [coverage-gap-report-template.md](assets/coverage-gap-report-template.md).
2. Mantenha os títulos de seção exatamente iguais para que o gerador possa atualizar o arquivo de forma determinística.
3. Execute `python scripts/generate_coverage_gap_report.py --mapping <mapping-md> --output-md <gap-md> --output-html <gap-html>`.

## 5. Mantenha Acionável

1. Explique por que cada lacuna importa.
2. Recomende a próxima fatia a implementar.
3. Atualize o artefato de session-state depois de gerar ou alterar o relatório.

## 6. Exemplos

1. Entrada: `Show me the biggest API coverage gaps.`
   Saída: Crie `docs/testing/coverage-gap-report.md` e o relatório HTML pareado.
2. Entrada: `Which endpoints are only covered through drift assertions?`
   Saída: Produza um relatório de lacunas que isole as operações `Contract drift` e sugira próximas ações.

## 7. Solução De Problemas

1. Problema: O relatório de rastreabilidade diz que tudo está coberto.
   Correção: Ainda assim, evidencie as linhas `Contract drift` e os bullets de lacuna explícitos, pois são lacunas de planejamento.
2. Problema: O markdown e o HTML divergem entre si.
   Correção: Regenere o HTML a partir das entradas markdown canônicas e não edite o HTML manualmente.
---
name: restassured-documentation-report-bundle
description: Use quando o Codex precisar gerar ou atualizar um conjunto agrupado de relatórios Rest Assured, incluindo rastreabilidade, divergências de contrato, lacunas de cobertura, impacto de mudanças do OpenAPI, força das asserções e o portal HTML amigável para humanos, com suporte para documentação narrativa BDD, TDD, texto simples, mista ou ausente.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: report-bundling, api-report-bundle
  dispatcher-accepted-intents: generate_api_report_bundle
  dispatcher-input-artifacts: coverage_artifacts, test_suite, narrative_docs
  dispatcher-output-artifacts: report_bundle, html_portal, summary_report
  dispatcher-stack-tags: restassured, documentation, reporting
  dispatcher-risk: medium
  dispatcher-writes-files: true
---

# Gerar Pacote De Relatórios

## 1. Reúna As Entradas

1. Exija `docs/testing/test-mapping-report.md`.
2. Exija `docs/testing/contract-mismatches.md`.
3. Exija a raiz de testes Java usada pela suíte Rest Assured.
4. Exija o diretório de saída HTML, ou use `docs/testing/html/` como padrão.
5. Exija fontes OpenAPI de referência (baseline) e atual apenas quando o relatório de impacto de mudanças for necessário.
6. Trate a documentação narrativa como opcional. Aceite BDD, TDD, texto simples, documentação mista ou nenhuma documentação narrativa.

## 2. Escolha As Saídas

1. Gere ou atualize estes artefatos markdown quando suas entradas existirem:
   1. `docs/testing/coverage-gap-report.md`
   2. `docs/testing/assertion-strength-report.md`
   3. `docs/testing/openapi-change-impact-report.md` quando ambas as fontes de contrato estiverem disponíveis
2. Gere ou atualize estes artefatos HTML:
   1. `docs/testing/html/index.html`
   2. `docs/testing/html/test-mapping-report.html`
   3. `docs/testing/html/contract-mismatches.html`
   4. `docs/testing/html/coverage-gap-report.html`
   5. `docs/testing/html/assertion-strength-report.html`
   6. `docs/testing/html/openapi-change-impact-report.html` quando ambas as fontes de contrato estiverem disponíveis
3. Prefira `docs/testing/report-bundle-manifest.md` para o manifesto do pacote.

## 3. Execute O Pacote

1. Execute `python scripts/generate_report_bundle.py --mapping <mapping-md> --mismatches <mismatch-md> --tests-root <tests-root> --html-dir <html-dir>`.
2. Adicione `--baseline <baseline-openapi>` e `--current <current-openapi>` quando a saída de impacto de mudanças for necessária.
3. Adicione `--output-manifest <manifest-md>` quando o chamador quiser um manifesto de pacote explícito.
4. Mantenha o markdown de rastreabilidade e o markdown de mismatch como canônicos. Trate o HTML gerado e os relatórios markdown auxiliares como projeções determinísticas.

## 4. Mantenha O Pacote Agnóstico De Formato

1. Use `documentation references` como o conceito genérico de relatório.
2. Aceite arquivos de feature BDD, documentos de caso TDD, casos em texto simples, conjuntos mistos, ou nenhuma documentação narrativa.
3. Não force seções Gherkin ou rótulos BDD em relatórios que podem ser neutros quanto ao tipo de documentação.
4. Quando o markdown de rastreabilidade ainda usar cabeçalhos ou colunas BDD legados, preserve a compatibilidade e regenere o pacote sem reescrever o histórico, a menos que o usuário tenha pedido normalização.

## 5. Mantenha Acionável

1. Regenere o portal HTML de entrada depois de atualizar qualquer relatório irmão.
2. Exponha automaticamente os relatórios irmãos a partir do portal de entrada quando eles existirem.
3. Atualize o artefato de session-state depois de executar o pacote.
4. Use o relatório de lacunas de cobertura (coverage-gap report) para direcionar o planejamento da próxima fatia de trabalho.
5. Use o relatório de força das asserções (assertion-strength report) para direcionar o trabalho de fortalecimento dos testes.
6. Use o relatório de impacto de mudanças para direcionar o trabalho de regressão por diff de contrato.

## 6. Exemplos

1. Entrada: `Refresh the full API reporting bundle for this module.`
   Saída: Regenere o HTML de rastreabilidade, o HTML de mismatch, o coverage-gap, o assertion-strength e o portal de entrada.
2. Entrada: `Rebuild all reports after the OpenAPI changed.`
   Saída: Regenere o pacote completo e inclua `openapi-change-impact-report`.
3. Entrada: `Update the human-readable reports, but this repo uses TDD case docs, not BDD.`
   Saída: Regenere o pacote usando referências de documentação genéricas, sem forçar rótulos específicos de BDD.

## 7. Solução De Problemas

1. Problema: O pacote falha porque as fontes de impacto de mudanças estão ausentes.
   Correção: Pule `openapi-change-impact-report` a menos que `--baseline` e `--current` estejam ambos disponíveis.
2. Problema: O markdown de rastreabilidade usa `BDD References` legado.
   Correção: Mantenha o markdown legado como entrada e deixe o pacote regenerar saídas compatíveis.
3. Problema: O portal HTML não mostra um relatório irmão.
   Correção: Verifique se o artefato markdown existe em `docs/testing/` e se o artefato HTML correspondente existe em `docs/testing/html/`, depois execute o pacote novamente.
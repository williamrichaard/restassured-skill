---
name: restassured-ci
description: Use quando o Codex precisar configurar ou solucionar problemas de testes de API Rest Assured em pipelines de CI, incluindo execução com JUnit 5, tags, Docker, containers, artifacts, quality gates e exemplos de pipeline específicos de cada provedor.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: ci-configuration, restassured-ci
  dispatcher-accepted-intents: configure_api_test_ci, optimize_api_test_execution
  dispatcher-input-artifacts: repo_context, ci_pipeline, test_module
  dispatcher-output-artifacts: ci_guidance, execution_plan, pipeline_update
  dispatcher-stack-tags: restassured, ci, api-testing
  dispatcher-risk: medium
  dispatcher-writes-files: true
---

# Rest Assured CI

## 1. Escolha O Formato Do Pipeline

1. Detecte o sistema de CI primeiro.
2. Execute as tags de smoke antes da regressão completa quando o tempo de pipeline for importante.
3. Use containers ou serviços descartáveis para testes de integração.

## 2. Configure A Execução

1. Use as orientações do provedor em [github-actions.md](references/github-actions.md), [gitlab.md](references/gitlab.md) ou [other-ci.md](references/other-ci.md).
2. Use [junit5-tagging-and-suites.md](references/junit5-tagging-and-suites.md) para seleção com JUnit 5.
3. Use [docker-and-containers.md](references/docker-and-containers.md) para execução em containers.
4. Use [parallelization.md](references/parallelization.md) para sharding ou execução dividida por tag.
5. Use [reporting-and-artifacts.md](references/reporting-and-artifacts.md) para JUnit XML e logs.
6. Use [quality-gates.md](references/quality-gates.md) quando o pipeline precisar falhar por limites de cobertura, desvio (drift) ou asserções fracas.
7. Use `python scripts/evaluate_quality_gates.py` quando a avaliação do quality gate precisar ser determinística e reutilizável entre jobs de CI.

## 3. Adicione Quality Gates

1. Faça o pipeline falhar por regressões de contract-enforcement somente quando o repositório tiver optado explicitamente por gates estritos.
2. Use o relatório de coverage-gap para impor `no uncovered operations` ou `no unreviewed drift-only operations` quando a equipe quiser reforçar a cobertura.
3. Use o relatório de assertion-strength para impor limites como `no weak tests` ou `max transport-only tests`.
4. Mantenha os quality gates separados para suítes alinhadas em tempo de execução e suítes de contract-enforcement quando ambas existirem.
5. Regenere o pacote de relatórios antes de aplicar gates baseados em relatório.
6. Prefira `python scripts/evaluate_quality_gates.py --coverage-gap <gap-md> --assertion-strength <strength-md> --contract-mismatches <mismatch-md>` em vez de reescrever a lógica de limites diretamente no YAML de CI.

## 4. Solução De Problemas

1. Problema: o CI não consegue alcançar o serviço sob teste.
   Correção: verifique a rede, a ordem de inicialização e as variáveis de ambiente antes de alterar os testes.
2. Problema: a seleção baseada em tags executa zero testes.
   Correção: verifique a configuração de tags do JUnit 5 e as flags da task de teste.
3. Problema: o pipeline falha porque os gates baseados em relatório estão desatualizados.
   Correção: regenere os relatórios do pacote antes de avaliar os limites do gate.
4. Problema: o CI duplica a lógica de limites em vários jobs.
   Correção: mova a avaliação para `scripts/evaluate_quality_gates.py`.
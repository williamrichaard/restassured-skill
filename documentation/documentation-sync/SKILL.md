---
name: restassured-documentation-sync
description: Use quando o Codex precisar manter a documentação narrativa do Rest Assured sincronizada com a rastreabilidade de endpoints, as linhas de cobertura e os testes executáveis, em suítes de API documentadas em BDD, TDD, texto simples, mistas ou parcialmente documentadas.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: documentation-sync, api-documentation-sync
  dispatcher-accepted-intents: sync_api_test_docs
  dispatcher-input-artifacts: test_suite, narrative_docs, traceability_artifacts
  dispatcher-output-artifacts: documentation_sync_report, updated_docs
  dispatcher-stack-tags: restassured, documentation, sync
  dispatcher-risk: low
  dispatcher-writes-files: true
---

# Sincronizar Documentação Narrativa

## 1. Reúna As Entradas

1. Exija `docs/testing/test-mapping-report.md`.
2. Exija as raízes de documentação narrativa, quando conhecidas.
3. Aceite arquivos de feature BDD, arquivos de caso TDD, arquivos de caso em texto simples, conjuntos mistos ou suítes parcialmente documentadas.
4. Aceite a ausência de documentação narrativa e reporte isso explicitamente em vez de inventá-la.
5. Prefira `docs/tests/` como raiz padrão de documentação narrativa para documentação por cenário em TDD, texto simples e mista.
6. Trate arquivos agregados sob `docs/testing/` como índices ou relatórios secundários, não como a raiz principal de documentação narrativa.

## 2. Audite Antes De Editar

1. Execute `python scripts/audit_documentation_sync.py --mapping <mapping-md> --output <sync-report-md>`.
2. Adicione `--docs-root <path>` para cada raiz de documentação narrativa quando o repositório armazenar múltiplos conjuntos de documentação.
3. Quando o repositório seguir a convenção da família e `docs/tests/` existir, permita que o script descubra essa raiz automaticamente.
4. Use o relatório de auditoria para identificar:
   1. Referências de documentação ausentes no relatório de rastreabilidade
   2. Documentos narrativos órfãos sem vínculo de rastreabilidade
   3. Modos de documentação detectados
5. Não reescreva a documentação antes que a auditoria identifique o desvio.

## 3. Corrija O Desvio

1. Adicione as referências ausentes ao relatório de rastreabilidade.
2. Atualize títulos de cenário ou caso desatualizados para que a documentação continue batendo com os testes executáveis.
3. Preserve IDs de cobertura estáveis e vínculos de teste.
4. Marque explicitamente as fatias intencionalmente não documentadas, em vez de fingir que estão documentadas.
5. Mantenha o modelo de relatório neutro quanto ao formato de documentação, a menos que o repositório já tenha padronizado deliberadamente um formato narrativo.

## 4. Mantenha A Compatibilidade

1. Prefira `Documentation References` para novos relatórios de mapeamento.
2. Aceite `BDD References` legado e seções reverse-BDD legadas ao manter artefatos mais antigos.
3. Não force rótulos de BDD em documentos TDD ou de texto simples.
4. Atualize o artefato de session-state depois de corrigir o desvio de documentação.
5. Quando existirem tanto um documento por cenário quanto um índice agregado, mantenha o documento por cenário como canônico e trate o índice apenas como navegação opcional.

## 5. Formato De Saída

1. Prefira `docs/testing/documentation-sync-report.md` para o relatório de auditoria.
2. Comece a partir de [documentation-sync-report-template.md](assets/documentation-sync-report-template.md).
3. Mantenha o relatório de auditoria factual: resuma o que está ausente, órfão ou intencionalmente ausente.
4. Mantenha a lista de raízes auditadas explícita, para que agentes futuros saibam quais árvores de documentação foram verificadas.

## 6. Exemplos

1. Entrada: `Sync the TDD case files with the latest API tests.`
   Saída: Audite `docs/tests/`, identifique referências desatualizadas ou ausentes e então atualize a rastreabilidade e os documentos de caso.
2. Entrada: `This repo mixes BDD and plain-text cases. Check what drifted.`
   Saída: Gere `docs/testing/documentation-sync-report.md` e corrija as divergências sem forçar um único formato.

## 7. Solução De Problemas

1. Problema: O relatório de rastreabilidade ainda usa `BDD References`.
   Correção: Trate-o como uma entrada compatível com o formato legado e só normalize se o usuário pedir essa reescrita.
2. Problema: Existe documentação narrativa, mas nenhuma é referenciada no relatório de mapeamento.
   Correção: Audite as raízes de documentação e então adicione os links ausentes ao relatório de mapeamento.
3. Problema: Alguns endpoints intencionalmente não têm documentação narrativa.
   Correção: Marque isso explicitamente no relatório de sincronização e mantenha a lacuna visível.
4. Problema: A auditoria de sincronização reporta apenas um arquivo de índice agregado como documentado.
   Correção: Adicione a raiz de documentos por cenário à auditoria e então redirecione o relatório de rastreabilidade para os arquivos de cenário canônicos.
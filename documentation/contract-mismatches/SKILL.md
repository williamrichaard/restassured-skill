---
name: restassured-documentation-contract-mismatches
description: Use quando o Codex precisar documentar diferenças entre um contrato de API e o comportamento observado em tempo de execução (runtime) do Rest Assured, para que humanos e agentes futuros possam implementar testes com segurança e rastrear o desvio explicitamente.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: contract-mismatch-analysis, api-contract-mismatch-analysis
  dispatcher-accepted-intents: analyze_api_contract_mismatches
  dispatcher-input-artifacts: api_contract, runtime_evidence, mismatch_rows
  dispatcher-output-artifacts: contract_mismatch_report, drift_summary
  dispatcher-stack-tags: restassured, documentation, contract
  dispatcher-risk: low
  dispatcher-writes-files: false
---

# Documentar Divergências De Contrato

## 1. Confirme As Entradas

1. Exija a fonte do contrato, o ambiente ao vivo ou evidências de runtime registradas, e a lista de endpoints ou operações afetadas.
2. Confirme se a divergência foi observada em execução, logs, sondagem manual ou artefatos de CI.
3. Recuse criar um registro de divergência a partir de suposições ou hipóteses não verificadas.

## 2. Escolha O Arquivo

1. Prefira `docs/testing/contract-mismatches.md` no repositório alvo.
2. Use um arquivo de divergências específico do projeto já existente, quando houver.
3. Mantenha um documento canônico de divergências por serviço, a menos que o repositório já divida por domínio.

## 3. Comece A Partir Do Template

1. Copie a estrutura de [contract-mismatch-template.md](assets/contract-mismatch-template.md).
2. Preserve todos os títulos de seção.
3. Mantenha uma entrada de divergência por endpoint, operação ou discrepância distinta.

## 4. Registre Cada Divergência

1. Registre o endpoint, método, ID da operação e ambiente.
2. Registre a expectativa do contrato com o caminho de origem ou a referência de schema.
3. Registre o comportamento observado em runtime com status code, content type, formato do payload e uma nota de evidência curta.
4. Classifique a divergência como status, content type, schema, tratamento de campo obrigatório, auth, header ou comportamento semântico.
5. Declare se os testes executáveis devem seguir o comportamento de runtime ou ficar bloqueados aguardando esclarecimento.
6. Vincule a divergência à classe de teste afetada, à linha de cobertura e ao arquivo de session-state, quando existirem.

## 5. Decida A Postura Do Teste

1. Mantenha os testes executáveis alinhados ao comportamento de runtime verificado, a menos que o usuário queira explicitamente testes de contract-enforcement.
2. Marque a divergência como `Known drift` quando o comportamento de runtime for estável e tolerado intencionalmente.
3. Marque a divergência como `Potential defect` quando o comportamento de runtime parecer não intencional ou inseguro.
4. Marque a divergência como `Needs product decision` quando o comportamento correto não estiver claro.

## 6. Mantenha O Artefato Acionável

1. Finalize cada entrada de divergência com a próxima ação, o responsável e a verificação necessária.
2. Atualize o artefato de session-state depois de adicionar ou alterar registros de divergência.
3. Atualize a matriz de cobertura quando uma divergência adicionar ou remover cenários executáveis.
4. Quando o repositório também tiver um relatório de rastreabilidade, gere os relatórios HTML pareados com `../traceability-report/scripts/generate_html_reports.py`.
5. Em HTML, renderize as entradas de divergência como cartões de evidência agrupados, com busca, filtros de status, agrupamento por recurso e links de volta ao markdown canônico.
6. Mantenha o arquivo markdown de divergências como canônico e regenere o HTML após toda alteração relevante.

## 7. Exemplos

1. Entrada: `The live login endpoint returns plain text with application/json. Document it.`
   Saída: Crie `docs/testing/contract-mismatches.md` com a expectativa do contrato, a evidência de runtime, os testes afetados e a próxima ação.
2. Entrada: `POST /pet accepts missing required fields in the live environment.`
   Saída: Adicione uma entrada de divergência que classifique o desvio como tratamento de campo obrigatório e vincule-a ao teste negativo ou de contrato executado.

## 8. Solução De Problemas

1. Problema: O agente só tem uma asserção falhando e nenhum metadado bruto de resposta.
   Correção: Reexecute a chamada mais restrita possível e capture status, content type e evidência de body antes de documentar a divergência.
2. Problema: O contrato e o runtime diferem de várias formas para o mesmo endpoint.
   Correção: Divida-os em entradas de divergência separadas quando precisarem de responsáveis ou próximas ações diferentes.
3. Problema: A equipe quer tanto cobertura de regressão de runtime quanto cobertura de contract-enforcement.
   Correção: Documente a divergência, mantenha a suíte executável padrão alinhada ao runtime e crie uma fatia de contract-enforcement claramente marcada apenas se o usuário pedir.
4. Problema: A visão em HTML está desatualizada ou não bate mais com o artefato markdown.
   Correção: Reexecute `../traceability-report/scripts/generate_html_reports.py` após atualizar `contract-mismatches.md`.
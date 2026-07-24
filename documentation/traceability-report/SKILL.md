---
name: restassured-documentation-traceability-report
description: Use quando o Codex precisar produzir um relatório de rastreabilidade que mapeia endpoints de API, métodos, operações, linhas de cobertura, testes Rest Assured e referências de documentação narrativa, para que humanos e agentes futuros vejam exatamente o que está coberto entre documentação BDD, TDD, texto simples, mista ou ausente.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: traceability-reporting, api-traceability-reporting
  dispatcher-accepted-intents: generate_api_traceability_report
  dispatcher-input-artifacts: coverage_plan, test_suite, narrative_docs
  dispatcher-output-artifacts: traceability_report, coverage_map
  dispatcher-stack-tags: restassured, documentation, traceability
  dispatcher-risk: low
  dispatcher-writes-files: false
---

# Criar Relatório de Rastreabilidade

## 1. Reúna As Entradas

1. Exija a lista de contrato ou de endpoints relevante.
2. Exija a matriz ou matrizes de cobertura atuais, quando existirem.
3. Exija os arquivos de teste Rest Assured executáveis.
4. Exija os arquivos de documentação narrativa quando existirem. Aceite BDD, TDD, texto simples, documentação mista ou nenhuma documentação narrativa.
5. Trate os artefatos narrativos em nível de cenário como canônicos quando existirem. Trate os arquivos de índice agregados em `docs/testing/` como contexto secundário.

## 2. Escolha O Arquivo

1. Prefira `docs/testing/test-mapping-report.md` no repositório alvo.
2. Use um relatório de rastreabilidade ou mapeamento já existente, quando houver um.
3. Mantenha um relatório de mapeamento canônico por serviço ou módulo de teste, a menos que o repositório já divida por domínio.
4. Quando o usuário quiser um site de relatório amigável para humanos, gere também HTML em `docs/testing/html/`.

## 3. Construa O Mapeamento

1. Crie uma linha por combinação de endpoint e método.
2. Inclua o operation ID quando disponível.
3. Vincule cada linha aos IDs de cenário de cobertura.
4. Vincule cada linha aos nomes da classe de teste executável e do método de teste.
5. Vincule cada linha ao artefato de documentação narrativa canônico e à referência de cenário ou caso, quando a documentação existir.
6. Prefira documentos em nível de cenário como `docs/tests/<feature>/<scenario>-mss.md` ou âncoras de cenário em `.feature` em vez de arquivos de índice agregados.
7. Use arquivos de índice agregados apenas quando o repositório não tiver artefatos narrativos por cenário ou quando o índice agregar contexto de resumo necessário.
8. Marque o status de execução como coberto, parcialmente coberto, desvio de contrato (contract drift) ou não coberto.
9. Quando o relatório for usado por humanos em uma IDE, adicione seções reversas por classe de teste e por artefato de documentação.
10. Mantenha exatamente os títulos de seção `## Summary`, `## Endpoint Mapping`, `## Reverse Mapping By Test Class`, `## Reverse Mapping By Documentation Artifact` e `## Gaps` para relatórios novos. Aceite o legado `## Reverse Mapping By BDD Feature` ao manter artefatos mais antigos.
11. Mantenha as colunas do mapeamento de endpoints exatamente como `Method | Path | Operation ID | Coverage Rows | Test References | Documentation References | Status | Notes` para relatórios novos. Aceite o legado `BDD References` ao manter artefatos mais antigos.
12. Quando uma linha tiver múltiplas linhas de cobertura, referências de teste ou referências de documentação, mantenha a ordem intencional, pois o portal HTML projeta cada uma delas em uma linha de cobertura executável por referência de teste.

## 4. Mantenha O Relatório Acionável

1. Adicione um resumo com o total de endpoints, endpoints cobertos, endpoints cobertos apenas por desvio e endpoints não cobertos.
2. Adicione uma breve seção de lacunas listando qualquer coisa que ainda esteja faltando ou coberta apenas por asserções de desvio.
3. Atualize o artefato de estado de sessão (session-state) após criar ou alterar o relatório.
4. Prefira referências clicáveis de arquivo e linha quando o ambiente suportar.
5. Se `contract-mismatches.md` também existir, gere o relatório HTML pareado com `scripts/generate_html_reports.py`.
6. Para a saída HTML, gere um portal de relatório, não um despejo de tabela simples.
7. No HTML, agrupe as operações por recurso, adicione filtros de busca e de status, preserve o mapeamento reverso por classe de teste e por artefato de documentação, e mantenha links de volta para os arquivos markdown canônicos.
8. No HTML, renderize a cobertura executável como uma linha visível por referência de teste, em vez de um bloco separado por vírgulas.
9. Quando relatórios irmãos como `coverage-gap-report`, `openapi-change-impact-report` ou `assertion-strength-report` existirem na mesma pasta `docs/testing/`, exiba-os no portal HTML de entrada e vincule suas fontes markdown canônicas.
10. Quando quem solicitar quiser todas as superfícies de relatório atualizadas juntas, roteie para `../report-bundle/SKILL.md`.

## 5. Formato Da Saída

1. Comece a partir de [traceability-report-template.md](assets/traceability-report-template.md).
2. Mantenha as colunas estáveis para que trabalhos de sincronização futuros possam atualizar o relatório de forma determinística.
3. Use os caminhos de endpoint e nomes de método exatos do contrato.
4. Para saída HTML, execute `python scripts/generate_html_reports.py --mapping <mapping-md> --mismatches <mismatch-md> --outdir <html-dir>`.
5. Trate o relatório markdown como canônico e o relatório HTML como uma projeção determinística desse markdown.
6. Quando existirem tanto documentos por cenário quanto um índice agregado, coloque o documento por cenário em `Documentation References` e mencione o índice apenas em `Notes` quando isso agregar valor.

## 6. Exemplos

1. Entrada: `Map the Orders API coverage to tests and TDD case files.`
   Saída: Criar `docs/testing/test-mapping-report.md` com uma linha por operação do contrato e links para o código e a documentação relevantes.
2. Entrada: `Show which Rest Assured tests cover each Petstore endpoint.`
   Saída: Produzir um relatório de mapeamento que conecta operações OpenAPI a linhas de cobertura, métodos de teste e referências de documentação.

## 7. Solução De Problemas

1. Problema: Vários testes tocam o mesmo endpoint para propósitos diferentes.
   Correção: Mantenha uma linha por endpoint e método, depois liste todos os métodos de teste relevantes nessa linha.
2. Problema: O endpoint só é coberto por um teste de divergência (mismatch) ou negativo.
   Correção: Marque a linha como `Contract drift` ou `Partial` em vez de `Covered`.
3. Problema: A matriz de cobertura e os testes divergem entre si.
   Correção: Use os testes executáveis como fonte da verdade e liste a discrepância da matriz em `Gaps`.
4. Problema: O relatório HTML perde colunas ou colapsa em uma única coluna.
   Correção: Restaure os títulos de seção exatos e as colunas exatas do mapeamento de endpoints a partir do template antes de regenerar o portal HTML.
5. Problema: O relatório aponta apenas para um arquivo de índice TDD ou uma página de resumo de documentação.
   Correção: Substitua as referências de mapeamento pelos documentos canônicos em nível de cenário e mantenha o índice apenas como contexto de apoio opcional.
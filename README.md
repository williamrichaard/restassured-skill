# Guias da Skill Rest Assured

[![Validate Skills](https://github.com/jovd83/restassured-skill/actions/workflows/ci.yml/badge.svg)](https://github.com/jovd83/restassured-skill/actions/workflows/ci.yml)
[![version](https://img.shields.io/badge/version-1.0-blue)](CHANGELOG.md)
[![license](https://img.shields.io/badge/license-MIT-green)](LICENSE)
[![Buy Me a Coffee](https://img.shields.io/badge/Buy%20Me%20a%20Coffee-ffdd00?style=flat&logo=buy-me-a-coffee&logoColor=black)](https://buymeacoffee.com/jovd83)

Skills testadas em batalha para Rest Assured e testes de serviço, cobrindo APIs REST, análise de contrato, documentação, CI e relatórios. **41 skills** cobrindo bootstrap, execução, planejamento, virtualização, rastreabilidade e integrações com ferramentas de gestão de testes.

## O que são Agent Skills?
[Agent Skills](https://github.com/agentskills/agentskills) são um formato simples e aberto para dar a agentes de IA capacidades e conhecimento especializado. São pastas de instruções, scripts e recursos que os agentes podem descobrir e usar para se sair melhor em tarefas específicas. Escreva uma vez, use em qualquer lugar.

## Manual de Instalação

Este repositório fornece skills de Rest Assured projetadas para assistentes de codificação com IA, como OpenAI Codex, Junie, e outros agentes que suportam o formato Agent Skills.

### Passo 1: Instalação Base
Adicione a família de skills completa e deixe o agente rotear para a sub-skill correta:

```bash
npx skills add jovd83/restassured-skill
```

### Passo 2: Personalizando Sua Configuração
Se você só precisa de pacotes específicos, adicione apenas essas pastas.

**Entrega Principal**

```bash
npx skills add jovd83/restassured-skill/orchestrator
npx skills add jovd83/restassured-skill/bootstrap
npx skills add jovd83/restassured-skill/core
npx skills add jovd83/restassured-skill/virtualization
npx skills add jovd83/restassured-skill/ci
```

**Planejamento, Contratos e Documentação**

```bash
npx skills add jovd83/restassured-skill/analysis/requirements
npx skills add jovd83/restassured-skill/analysis/contracts
npx skills add jovd83/restassured-skill/analysis/contracts-soap
npx skills add jovd83/restassured-skill/coverage_plan/generation
npx skills add jovd83/restassured-skill/coverage_plan/review
npx skills add jovd83/restassured-skill/coverage_plan/auto-sync
npx skills add jovd83/restassured-skill/documentation/report-bundle
npx skills add jovd83/restassured-skill/documentation/traceability-report
npx skills add jovd83/restassured-skill/documentation/documentation-sync
npx skills add jovd83/restassured-skill/documentation/test_cases/tdd
npx skills add jovd83/restassured-skill/documentation/test_cases/bdd
npx skills add jovd83/restassured-skill/documentation/test_cases/plain_text
```

**Relatórios e Integrações**

```bash
npx skills add jovd83/restassured-skill/reporting/stakeholder
npx skills add jovd83/restassured-skill/transformers/xray
npx skills add jovd83/restassured-skill/mappers/xray
npx skills add jovd83/restassured-skill/reporters/xray
npx skills add jovd83/restassured-skill/installers/vscode-codex
npx skills add jovd83/restassured-skill/installers/intellij-junie
```

### Instalação Manual (Alternativa)
Se preferir não usar `npx skills`, clone o repositório e coloque-o onde seu agente procura por skills locais:

```bash
git clone https://github.com/jovd83/restassured-skill.git
```

Locais típicos:

- `~/.agents/skills/`
- `~/.cursor/skills/`
- Diretórios de skills locais específicos da IDE suportados pela sua ferramenta de agente

Como a raiz deste repositório é a raiz da skill, copie o conteúdo do repositório diretamente para o local de skills de destino ou mantenha a pasta clonada como `restassured-skill`.

## Visão Geral das Skills

| Pacote de Skills | Escopo | O Que É Coberto |
|---|---|---|
| **bootstrap** | Configuração | Configuração de Maven e Gradle, conexão de dependências, scaffolding de módulo inicial, geração de smoke test |
| **core** | Implementação | Padrões Rest Assured, estrutura JUnit 5, specs de request e response, autenticação, dados, verificações de schema, receitas de framework |
| **analysis** | Entradas | Extração de requisitos, análise de OpenAPI e Swagger, análise de SOAP e WSDL |
| **coverage_plan** | Planejamento | Geração de matriz de cenários, revisão e auto-sync |
| **documentation** | Documentação e relatórios | TDD, BDD, texto simples, rastreabilidade, relatórios de divergência, lacunas de cobertura, força de asserção, pacotes de relatório, session state |
| **virtualization** | Dependências | Padrões de WireMock, injeção de falhas, orientação sobre mock vs. real |
| **ci** | Entrega | GitHub Actions, GitLab, containers, paralelização, quality gates |
| **reporting / transformers / mappers / reporters** | Integração corporativa | Relatórios para stakeholders e fluxos com ferramentas de gestão de testes para TestLink, TestRail, Xray e Zephyr |
| **installers** | Configuração de IDE | Orientação para VS Code + Codex e IntelliJ + Junie |

## Destaques

- Automação de API com foco em Rest Assured e padrões JUnit 5
- Geração de cobertura orientada por requisitos e por contrato
- Suporte a documentação narrativa em TDD, BDD, texto simples, mista ou ausente
- Pacotes de relatório em markdown e HTML legíveis por humanos
- Relatórios de divergência de contrato, lacunas de cobertura, força de asserção e impacto de mudanças no OpenAPI
- Fluxos de session-state e handover para trabalho com humano no loop
- Scripts auxiliares determinísticos para extração, relatórios, validação e empacotamento de release

## Estrutura do Repositório

```text
SKILL.md
bootstrap/
core/
analysis/
coverage_plan/
documentation/
virtualization/
ci/
reporting/
transformers/
mappers/
reporters/
installers/
scripts/
references/
```

## Validação

Execute o validador de família integrado:

```powershell
python .\scripts\validate_skill_family.py --root .
```

Gere um manifesto de release para revisões de empacotamento:

```powershell
python .\scripts\generate_release_manifest.py --root . --output .\release-manifest.md
```

## Padrões Usados Neste Repositório

- Prefira JUnit 5 para trabalho novo com Rest Assured, a menos que o repositório alvo já padronize de forma diferente.
- Prefira especificações de request e response reutilizáveis em vez de cadeias `given()` duplicadas.
- Prefira documentos narrativos em nível de cenário em `docs/tests/<feature>/`.
- Mantenha `docs/testing/` para relatórios, índices e portais HTML gerados.
- Prefira asserções observadas em tempo de execução em vez de suposições de contrato, uma vez que um serviço ativo esteja disponível.

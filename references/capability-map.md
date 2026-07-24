# Mapa de Capacidades

## Convenção de Documentação

- Mantenha os documentos narrativos canônicos em `docs/tests/<feature>/`.
- Mantenha `docs/testing/` para relatórios, índices, artefatos de sincronização e portais HTML.
- Mantenha um arquivo TDD ou em texto simples por cenário executável.
- Use arquivos de feature BDD por capacidade ou grupo de recursos e depois mapeie os cenários individuais a partir desses arquivos.

| Necessidade | Skill |
|---|---|
| Criar ou adaptar um módulo Rest Assured | `bootstrap/SKILL.md` |
| Rotear uma solicitação de teste genérica | `orchestrator/SKILL.md` |
| Implementar testes Rest Assured | `core/SKILL.md` |
| Simular APIs downstream | `virtualization/SKILL.md` |
| Extrair requisitos de épicos ou histórias | `analysis/requirements/SKILL.md` |
| Extrair testes a partir de OpenAPI ou Swagger | `analysis/contracts/SKILL.md` |
| Extrair testes a partir de contratos WSDL ou SOAP | `analysis/contracts-soap/SKILL.md` |
| Gerar uma matriz de cenários | `coverage_plan/generation/SKILL.md` |
| Solicitar ao usuário a aprovação de uma matriz de cenários | `coverage_plan/review/SKILL.md` |
| Manter documentação e cobertura alinhadas | `coverage_plan/auto-sync/SKILL.md` |
| Escrever casos de teste em formato TDD com um arquivo de cenário canônico por caso | `documentation/test_cases/tdd/SKILL.md` |
| Escrever casos de teste em formato BDD agrupados por capacidade ou recurso | `documentation/test_cases/bdd/SKILL.md` |
| Escrever casos concisos em texto simples com um arquivo de cenário canônico por caso | `documentation/test_cases/plain_text/SKILL.md` |
| Manter a documentação narrativa alinhada com os testes e a rastreabilidade | `documentation/documentation-sync/SKILL.md` |
| Documentar código de automação | `documentation/tests/SKILL.md` |
| Explicar uma falha | `documentation/root_cause/SKILL.md` |
| Mapear endpoints para testes e documentação | `documentation/traceability-report/SKILL.md` |
| Resumir as maiores lacunas de cobertura de API | `documentation/coverage-gap-report/SKILL.md` |
| Comparar dois contratos OpenAPI e mapear o impacto nos testes | `documentation/openapi-change-impact-report/SKILL.md` |
| Avaliar a força das asserções Rest Assured atuais | `documentation/assertion-strength-report/SKILL.md` |
| Atualizar o conjunto completo de relatórios em HTML e markdown | `documentation/report-bundle/SKILL.md` |
| Registrar divergências entre contrato e comportamento em tempo de execução | `documentation/contract-mismatches/SKILL.md` |
| Persistir o estado de retomada para transferência entre humanos ou agentes | `documentation/session-state/SKILL.md` |
| Produzir uma nota de handover | `documentation/handover/SKILL.md` |
| Configurar pipelines | `ci/SKILL.md` |
| Produzir relatórios para stakeholders | `reporting/stakeholder/SKILL.md` |
| Transformar casos para ferramentas de teste | `transformers/*/SKILL.md` |
| Mapear IDs externos para documentação local | `mappers/*/SKILL.md` |
| Reportar resultados de volta para uma ferramenta de teste | `reporters/*/SKILL.md` |

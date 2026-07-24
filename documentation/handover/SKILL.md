---
name: restassured-documentation-handover
description: Use quando o Codex precisar produzir um handover conciso de um trabalho de testes de API Rest Assured concluído, incluindo o que mudou, o que permanece em aberto e como continuar com segurança.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: handover, api-test-handover
  dispatcher-accepted-intents: create_api_test_handover
  dispatcher-input-artifacts: work_summary, validation_status, blockers
  dispatcher-output-artifacts: handover_document, resume_steps
  dispatcher-stack-tags: restassured, handover, operations
  dispatcher-risk: low
  dispatcher-writes-files: true
---

# Handover

## 1. Resuma O Trabalho

1. Liste os testes implementados ou atualizados.
2. Liste os ambientes ou contratos usados.
3. Liste os comandos usados para verificação.
4. Atualize o artefato de session-state antes de finalizar o handover.
5. Se foi observado desvio de contrato (contract drift), aponte o leitor para o artefato de contract-mismatch.

## 2. Registre O Risco Remanescente

1. Liste as questões em aberto.
2. Liste os cenários bloqueados.
3. Liste as suposições não verificadas.

## 3. Aponte Para As Próximas Ações

1. Declare o que deve acontecer em seguida.
2. Declare quem ou qual entrada é necessária a seguir.
3. Aponte o leitor para o arquivo de session-state persistido.
4. Aponte o leitor para o artefato de mismatch quando os testes executáveis tiverem que divergir do contrato.
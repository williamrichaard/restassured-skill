---
name: restassured-documentation-session-state
description: Use quando o Codex precisar persistir um checkpoint durável de retomada para o trabalho de testes de API com Rest Assured, de forma que um humano ou um agente posterior consiga ver o que já foi feito, o que está bloqueado e exatamente como continuar.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: session-state, api-test-session-state
  dispatcher-accepted-intents: record_api_test_session_state
  dispatcher-input-artifacts: work_state, touched_files, blockers
  dispatcher-output-artifacts: session_state_record, resume_pointer
  dispatcher-stack-tags: restassured, session-state, operations
  dispatcher-risk: low
  dispatcher-writes-files: true
---

# Persistir o Estado da Sessão

## 1. Escolha O Arquivo

1. Prefira `docs/testing/session-state.md` no repositório de destino.
2. Use `.ai/session-state.md` apenas quando o repositório já armazenar artefatos de agentes em `.ai/`.
3. Mantenha um único arquivo de estado de sessão ativo por linha de trabalho.

## 2. Comece A Partir Do Template

1. Copie a estrutura de [session-state-template.md](assets/session-state-template.md).
2. Preserve todos os títulos de seção.
3. Substitua o texto de placeholder por estado concreto e específico do repositório.

## 3. Registre O Estado Atual

1. Declare o objetivo em uma frase.
2. Declare o status atual, o horário da última atualização, o responsável ativo e o próximo responsável pretendido.
3. Declare o escopo aprovado e as exclusões.
4. Liste os insumos usados, incluindo requisitos, contratos, tickets e ambientes.
5. Liste os arquivos criados ou alterados.
6. Liste os comandos já executados e seus resultados.
7. Liste o trabalho concluído.
8. Liste o trabalho restante em ordem de execução.
9. Liste bloqueios e questões em aberto separadamente.
10. Declare premissas e riscos explicitamente.

## 4. Torne O Arquivo Retomável

1. Adicione o próximo comando exato ou o primeiro próximo passo.
2. Adicione o arquivo ou classe exata que deve ser aberta em seguida.
3. Adicione o passo de verificação exato que ainda é necessário.
4. Adicione uma seção curta `Retomar Aqui` que outro agente consiga seguir sem reler a thread inteira.

## 5. Atualize Nos Momentos Certos

1. Atualize o arquivo após etapas importantes de implementação.
2. Atualize o arquivo após cada nova fatia de testes, artefato de cobertura ou expansão de análise de contrato.
3. Atualize o arquivo antes de devolver o trabalho a um humano.
4. Atualize o arquivo antes de parar com bloqueios ou falhas não resolvidas.
5. Atualize o arquivo após alterar escopo, premissas ou contratos.
6. Atualize o arquivo após toda execução de verificação que mude o resultado conhecido, mesmo quando a execução falhar.

## 6. Mantenha-O Honesto

1. Não marque um trabalho como concluído a menos que os arquivos relevantes existam.
2. Não afirme uma verificação a menos que o comando tenha sido realmente executado.
3. Não esconda bloqueios dentro das premissas.
4. Não exclua questões não resolvidas; mova-as para a seção de questões em aberto.
5. Não deixe o estado da sessão atrasado em relação ao escopo real por mais de um item de trabalho importante.

## 7. Exemplos

1. Entrada: `Leave a checkpoint so another agent can resume the payments API work.`
   Saída: Crie ou atualize `docs/testing/session-state.md` com arquivos concluídos, comandos com falha e pendentes, bloqueios e o próximo passo exato.
2. Entrada: `Summarize where you left off after this contract-analysis pass.`
   Saída: Atualize o artefato de estado de sessão com os contratos analisados, as divergências não resolvidas e o próximo passo de planejamento de cobertura.

## 8. Solução De Problemas

1. Problema: O repositório já tem vários arquivos de status ad hoc.
   Correção: Consolide o estado ativo em um único arquivo canônico de estado de sessão e vincule notas antigas em `Insumos Utilizados` ou `Histórico`.
2. Problema: O próximo agente não consegue saber o que foi verificado.
   Correção: Adicione comandos e resultados exatos em `Verificação Executada`.
3. Problema: O trabalho parou por causa de uma decisão humana.
   Correção: Coloque o pedido de decisão em `Bloqueios` e repita-o em `Retomar Aqui`.
4. Problema: O estado da sessão ainda reflete uma fatia anterior depois que novos testes ou documentos foram adicionados.
   Correção: Reconcilie `Escopo`, `Arquivos Criados Ou Alterados`, `Verificação Executada` e `Trabalho Restante` imediatamente antes de parar.

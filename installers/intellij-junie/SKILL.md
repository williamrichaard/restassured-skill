---
name: restassured-installer-intellij-junie
description: Use quando o Codex precisar configurar o IntelliJ IDEA para testes de API com Rest Assured usando Java, Maven ou Gradle, JUnit 5 e suporte a fluxo de trabalho no estilo Junie.
metadata:
  author: jovd83
  version: '1.0'
  dispatcher-category: testing
  dispatcher-capabilities: editor-setup, api-test-editor-setup
  dispatcher-accepted-intents: setup_api_test_editor
  dispatcher-input-artifacts: editor_choice, repo_context, local_environment
  dispatcher-output-artifacts: editor_setup_steps, configuration_guidance
  dispatcher-stack-tags: restassured, setup, editor
  dispatcher-risk: low
  dispatcher-writes-files: false
---

# Instalar O Rest Assured No IntelliJ

## 1. Configure A IDE

1. Importe o projeto com o JDK correto.
2. Habilite a sincronização do Maven ou Gradle.
3. Confirme que a descoberta de testes do JUnit 5 funciona na IDE.

## 2. Configure O Projeto

1. Use `../../bootstrap/SKILL.md` quando o repositório não tiver a estrutura de teste necessária.
2. Confirme que a configuração de execução alvo usa as variáveis de ambiente corretas.

## 3. Solução De Problemas

1. Problema: O IntelliJ executa um JDK diferente do usado na CI.
   Correção: Alinhe o SDK do projeto, a JVM do Gradle e o runtime de teste.
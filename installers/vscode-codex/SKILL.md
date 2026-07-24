---
name: restassured-installer-vscode-codex
description: Use quando o Codex precisar configurar o VS Code para testes de API com Rest Assured usando Java, Maven ou Gradle, JUnit 5 e suporte a fluxo de trabalho orientado pelo Codex.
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

# Instalar O Rest Assured No VS Code

## 1. Configure A IDE

1. Instale as extensões de suporte a Java.
2. Instale o suporte a Maven ou Gradle.
3. Confirme que o runtime Java corresponde ao do repositório alvo.

## 2. Configure O Projeto

1. Use `../../bootstrap/SKILL.md` se o projeto não tiver um módulo de teste Rest Assured.
2. Confirme que os comandos de teste são executados a partir do terminal integrado.

## 3. Solução De Problemas

1. Problema: A descoberta de testes falha.
   Correção: Verifique o suporte ao JUnit 5 e o runtime Java selecionado.
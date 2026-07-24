# Checklist de Release

## Antes de Publicar

1. Execute `python scripts/validate_skill_family.py --root restassured-skill`.
2. Execute o validador externo na skill raiz, se o ambiente disponibilizar um.
3. Verifique se cada pasta de skill possui:
   - `SKILL.md`
   - `agents/openai.yaml`
4. Verifique se os scripts determinísticos ainda compilam com `python -m py_compile`.
5. Reexecute pelo menos um dry run representativo após mudanças relevantes em routing ou scripts.

## Empacotamento

1. Gere um manifesto de release com `python scripts/generate_release_manifest.py --root restassured-skill --output <manifest-md>`.
2. Revise o manifesto em busca de display names ou descrições desatualizados.
3. Confirme que o mapa de capacidades ainda corresponde à superfície real de skills.

## Verificação Final

1. Garanta que nenhum trabalho crítico para a publicação esteja escondido apenas em artefatos de session-state.
2. Garanta que os exemplos no `SKILL.md` raiz ainda direcionam para skills reais.
3. Prefira publicar somente depois que o validador raiz e pelo menos um dry run real estiverem limpos.

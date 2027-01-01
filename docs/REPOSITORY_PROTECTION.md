# Proteção do repositório GitHub

Este documento descreve a configuração recomendada para reduzir alterações acidentais ou não autorizadas no repositório. **A documentação não ativa as proteções automaticamente.** As regras precisam ser configuradas nas opções do GitHub e verificadas depois de salvas.

## Objetivo

Manter a branch padrão `main` protegida, permitindo que o desenvolvimento continue em branches de trabalho e por Pull Requests.

## Regras recomendadas para `main`

Criar um ruleset de branch direcionado exatamente à branch `main`:

- exigir Pull Request antes de mesclar alterações;
- bloquear force pushes;
- bloquear exclusão da branch;
- exigir que a branch esteja atualizada antes do merge, se isso não causar bloqueios desnecessários;
- exigir verificações de CI somente depois que os workflows relevantes estiverem estáveis e com nomes de checks confirmados;
- não exigir aprovação obrigatória enquanto o projeto não tiver um processo de revisão que consiga atender a essa exigência.

Não habilitar restrições que impeçam o mantenedor e os colaboradores autorizados de criar ou atualizar branches de trabalho.

## Fluxo de desenvolvimento

1. Desenvolver em uma branch de trabalho, nunca diretamente em `main`.
2. Abrir um Pull Request para `main`.
3. Revisar alterações, logs e verificações disponíveis.
4. Mesclar somente quando o conteúdo estiver pronto.
5. Manter cópias de segurança e histórico de alterações.

## Limites da proteção

- Um ruleset protege as referências cobertas pela regra; não substitui controle de acesso à conta, autenticação multifator ou revisão de código.
- Pessoas com permissões administrativas podem alterar configurações, conforme o nível de acesso e as regras do GitHub.
- Branches que não correspondam ao padrão da regra não ficam protegidas por ela.
- Issues e Pull Requests públicos ainda podem receber propostas externas; isso não concede ao autor permissão para mesclar na branch principal.
- A proteção da branch não impede bugs introduzidos por alterações aprovadas e mescladas.

## Verificação

Depois de configurar, confirme na página de regras do repositório que o ruleset está ativo, direcionado a `main`, e que os requisitos acima aparecem como aplicados. Não anuncie a branch como protegida antes dessa confirmação.

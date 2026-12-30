# .github — 0xHackerSpace

Repositório especial da organização [0xHackerSpace](https://github.com/0xHackerSpace). O GitHub usa o que está aqui como padrão para todos os repositórios da org que não têm arquivos próprios.

## O que tem aqui

| Caminho | Para quê |
|---|---|
| `profile/README.md` | Página de perfil da organização no GitHub |
| `.github/ISSUE_TEMPLATE/` | Modelos de issue padrão (`feature_request`, `new-project`) herdados pelos repos da org |
| `.github/workflows/` | Workflows de release, versionamento semântico e gestão de issues |
| `.github/actions/tf-config/` | Action composta de configuração do Terraform |
| `.github/copilot-instructions.md`, `.github/instructions/` | Instruções para o Copilot |
| `.github/prompts/`, `prompts/` | Prompts reutilizáveis (commits, policies, planejamento) |
| `code-style.md` | Guia de estilo de código da org |

## O que saiu daqui

A infraestrutura como código da org (Terraform dos repositórios, times e projetos do HCP Terraform), antes em `state/`, `policy/` e `state-arch.md`, passa a ficar no repositório [`0xHackerSpace/state`](https://github.com/0xHackerSpace/state). Este repo fica só com os arquivos de comunidade e de perfil da org.

# Arquitetura de Recursos Terraform - 0xHackerSpace

## Visão Geral

Este documento descreve a arquitetura gerenciada pelo Terraform na organização **0xHackerSpace**, incluindo GitHub, HCP Terraform (TFE), Cloudflare e integrações externas.

```
┌────────────────────────────────────────────────────────────────────────────────┐
│                         Terraform Cloud (HCP Terraform)                        │
│                          app.terraform.io - 0xHackerSpace                      │
├────────────────────────────────────────────────────────────────────────────────┤
│                                                                                 │
│  ┌─────────────────────────────────────────────────────────────────────────┐   │
│  │ Organization: 0xHackerSpace                                             │   │
│  ├─────────────────────────────────────────────────────────────────────────┤   │
│  │                                                                         │   │
│  │  ┌──────────────────────────────────────────────────────────────────┐  │   │
│  │  │ Project: config                                                │  │   │
│  │  ├──────────────────────────────────────────────────────────────────┤  │   │
│  │  │                                                                │  │   │
│  │  │  Variable Sets:                                             │  │   │
│  │  │  ├─ github_app (GH_APP_ID, GH_APP_INSTALLATION_ORG_ID, etc) │  │   │
│  │  │  ├─ tfe (TFE_TOKEN)                                         │  │   │
│  │  │  ├─ cloudflare (CLOUDFLARE_API_TOKEN)                       │  │   │
│  │  │  └─ vercel (VERCEL_API_TOKEN)                               │  │   │
│  │  │                                                                │  │   │
│  │  └──────────────────────────────────────────────────────────────────┘  │   │
│  │                                                                         │   │
│  │  ┌──────────────────────────────────────────────────────────────────┐  │   │
│  │  │ Workspace: github                                              │  │   │
│  │  ├──────────────────────────────────────────────────────────────────┤  │   │
│  │  │ Manages GitHub organization configuration                    │  │   │
│  │  │ • Repository definitions                                    │  │   │
│  │  │ • Team management                                           │  │   │
│  │  │ • GitHub Actions secrets & variables                        │  │   │
│  │  │ • GitHub App configuration                                  │  │   │
│  │  │                                                                │  │   │
│  │  │ Notifications:                                               │  │   │
│  │  │ └─ Discord Webhook (my-worker.0xhackerspace.workers.dev)     │  │   │
│  │  └──────────────────────────────────────────────────────────────────┘  │   │
│  │                                                                         │   │
│  │  ┌──────────────────────────────────────────────────────────────────┐  │   │
│  │  │ Workspace: wrapper-api                                         │  │   │
│  │  ├──────────────────────────────────────────────────────────────────┤  │   │
│  │  │ • Cloudflare API Token                                       │  │   │
│  │  └──────────────────────────────────────────────────────────────────┘  │   │
│  │                                                                         │   │
│  │  ┌──────────────────────────────────────────────────────────────────┐  │   │
│  │  │ Workspace: voice-agent                                         │  │   │
│  │  ├──────────────────────────────────────────────────────────────────┤  │   │
│  │  │ • Cloudflare API Token                                       │  │   │
│  │  │ • Twilio Account SID                                         │  │   │
│  │  │ • Twilio API Key                                             │  │   │
│  │  └──────────────────────────────────────────────────────────────────┘  │   │
│  │                                                                         │   │
│  └─────────────────────────────────────────────────────────────────────────┘   │
│                                                                                 │
│  ┌─────────────────────────────────────────────────────────────────────────┐   │
│  │ Organization: aRabbitHole                                              │   │
│  ├─────────────────────────────────────────────────────────────────────────┤   │
│  │ • Project: config (mirror de 0xHackerSpace)                          │   │
│  └─────────────────────────────────────────────────────────────────────────┘   │
│                                                                                 │
│  ┌─────────────────────────────────────────────────────────────────────────┐   │
│  │ Organization: IanOliv (desabilitado)                                   │   │
│  ├─────────────────────────────────────────────────────────────────────────┤   │
│  │ • Project: config (comentado)                                         │   │
│  └─────────────────────────────────────────────────────────────────────────┘   │
│                                                                                 │
└────────────────────────────────────────────────────────────────────────────────┘
```

---

## 1. GitHub (Organização 0xHackerSpace)

### 1.1 Provedores

- **Provider**: GitHub Terraform Provider (~> 6.0)
  - **Autenticação**: GitHub App (app_auth)
  - **Múltiplas instâncias**: 
    - Principal: organização 0xHackerSpace
    - Alias "ianoliv": para conta pessoal IanOliv

### 1.2 Repositórios Gerenciados (25+)

Os repositórios são definidos em `locals.tf` e criados via módulo `repo`:

#### **Infraestrutura & DevOps**
- `wrapper` - Gerenciamento central de infraestrutura
- `wrapper-api` - API para wrapper (Cloudflare)
- `terraform-service` - Serviço Terraform (Go)
- `terraformGithubRepo` - Módulo Terraform para GitHub
- `terraform-module-no-code` - Módulo Terraform sem código
- `customTfProvider` - Custom Terraform Provider
- `myTfProvider` - Custom Terraform Provider (alternativo)
- `ingredient` - Template de infraestrutura
- `dr-brainstorm` - Estratégias de Disaster Recovery
- `digital-ocean` - Exploração Digital Ocean

#### **HCP & Terraform Enterprise**
- `hcp` - Exploração plataforma HCP
- `vault` - Exploração HashiCorp Vault
- `hcl-utils` - Utilitários HCL (Python)

#### **IA & ML**
- `aep` - AEP POC
- `aep_harness` - AEP Harness para AI Agent
- `myracle` - Centralizado para AI (modelos, prompts, RAGs, MCPs)
- `squadAgents` - Squad Agents development
- `ponte-llm` - "Ponte" para LLM (Python)

#### **MCP (Model Context Protocol)**
- `mcpTemplate` - Template para MCP (public, template=true)
- `mcpHCPTerraform` - MCP para HCP Terraform (cria a partir de mcpTemplate)

#### **Políticas & Segurança**
- `opa` - Open Policy Agent (template público)
- `featureFlag` - Feature Flag management

#### **CLI & Ferramentas**
- `hackerspaceClientGo` - Cliente Go para Hackerspace
- `gh-xeb` - Extensão gh CLI
- `gh-copilot-extension` - Extensão gh Copilot

#### **Plataforma & IDP**
- `MyOwnBackstage` - Centralizado para Backstage (plugins, templates, configs)

### 1.3 Configuração de Repositórios

Cada repositório é criado com:
- **Visibilidade**: private ou public
- **Merge options**: merge commit, squash, rebase habilitados
- **Features**: issues, wiki, projects, downloads
- **Auto cleanup**: delete_branch_on_merge = true
- **Template**: alguns repositórios são templates para outros

### 1.4 Equipes (Teams)

Definidas em `teams.tf`:

```
admins
  └─ Description: Organization administrators
     Privacy: secret

maintainers
  └─ Description: Repository maintainers
     Privacy: closed

contributors
  └─ Description: General contributors
     Privacy: closed

wxyz-contributors
  └─ Description: General contributors
     Privacy: closed
```

### 1.5 GitHub Actions - Secrets & Variables

#### Secrets (plaintext_value - criptografado)
- `GH_APP_PRIVATE_KEY` - Chave privada da GitHub App
- `TF_TOKEN_APP_TERRAFORM_IO` - Token HCP Terraform
- `GH_TOKEN_AI_MODELS` - Token para repositório de modelos IA

#### Variables (acesso público)
- `GH_APP_ID` - ID da GitHub App
- `GH_APP_INSTALLATION_ORGANIZATION_ID` - ID da instalação
- `GH_URL_AI_MODELS` - URL do repositório de modelos
- `GH_AI_MODEL` - Modelo IA em uso
- `MAIN_DOMAIN` - Domínio principal da organização (variable_organization)

---

## 2. HCP Terraform (Terraform Cloud)

### 2.1 Provedores

- **Provider**: TFE/HCP Terraform (~> 0.79.0)
- **Hostname**: app.terraform.io
- **Autenticação**: Token API

### 2.2 Organizações Gerenciadas

#### **0xHackerSpace** (primária)
- **Estado**: Ativa
- **Cloud backend**: Workspace "github"

#### **aRabbitHole** (secundária)
- **Estado**: Espelho de 0xHackerSpace
- **Projetos**: config (idêntico ao principal)

#### **IanOliv** (pessoal)
- **Estado**: Desabilitada (comentada)
- **Motivo**: Uso pessoal apenas

### 2.3 Projetos

#### **Project: config**

Configuração centralizada para todos os workspaces.

**Variable Sets**: 4 conjuntos de variáveis compartilhadas

1. **github_app**
   - `GITHUB_ORGANIZATION` - Nome da organização GitHub
   - `GH_APP_ID` - ID da aplicação
   - `GH_APP_INSTALLATION_ORGANIZATION_ID` - ID de instalação
   - `GH_APP_PRIVATE_KEY` - Chave privada (sensitivo)

2. **tfe**
   - `TFE_TOKEN` - Token HCP Terraform (sensitivo)

3. **cloudflare**
   - `CLOUDFLARE_API_TOKEN` - Token da API Cloudflare (sensitivo)

4. **vercel**
   - `VERCEL_API_TOKEN` - Token da API Vercel (sensitivo)

### 2.4 Workspaces

#### **Workspace: github**
- **Projeto**: config
- **Organização**: 0xHackerSpace
- **Função**: Gerencia toda infraestrutura GitHub
- **Recursos**:
  - 25+ repositórios
  - 4 teams
  - GitHub Actions secrets & variables
  - Sincronização de aplicação GitHub

**Notificações**:
```
Nome: Discord Run Alerts for notifications
Tipo: generic (webhook)
URL: https://my-worker.0xhackerspace.workers.dev
Token: random_id.webhook_secret
Triggers:
  - run:created, run:planning, run:needs_attention
  - run:applying, run:completed, run:errored
  - assessment:check_failure, assessment:drifted, assessment:failed
  - workspace:auto_destroy_reminder, workspace:auto_destroy_run_results
```

#### **Workspace: wrapper-api**
- **Projeto**: config
- **Função**: Gerencia wrapper-api service
- **Variáveis**:
  - `CLOUDFLARE_API_TOKEN` (sensitivo)

#### **Workspace: voice-agent**
- **Projeto**: config
- **Função**: Gerencia voice-agent service
- **Variáveis**:
  - `CLOUDFLARE_API_TOKEN` (sensitivo)
  - `TWILIO_ACCOUNT_SID` (sensitivo)
  - `TWILIO_API_KEY` (sensitivo)

---

## 3. Cloudflare

### 3.1 Provider

- **Provider**: Cloudflare (~> 5)
- **Autenticação**: api_token (em lugar de api_key)

### 3.2 Recursos

#### **Cloudflare Worker: my-worker**
- **Account ID**: dbe6f61104309ab5a6bf80c5721f4712
- **Observabilidade**: Habilitada
- **Versão Compatibilidade**: 2025-02-21

#### **Worker Version: my-worker_version**
- **Módulo principal**: worker.mjs (JavaScript/ES modules)
- **Bindings (Secrets)**:
  - `DISCORD_WEBHOOK_URL` - URL para Discord webhooks
  - `HCP_WEBHOOK_SECRET` - Gerado aleatoriamente para segurança

**Módulos incluídos**:
```
worker.mjs
├─ Content-Type: application/javascript+module
└─ Trigger: Re-deployment quando arquivo muda
```

#### **Worker Deployment: my-worker_deployment**
- **Estratégia**: Percentage-based rollout
- **Versão**: 100% traffic na versão atual
- **Script**: my-worker

---

## 4. Integrações Externas

### 4.1 Discord
- **Webhook URL**: Definido via Cloudflare Worker binding
- **Trigger**: Notificações de runs do HCP Terraform
- **Worker**: Processa e formata mensagens antes de enviar

### 4.2 Twilio
- **Serviço**: Comunicação por voz para voice-agent
- **Credenciais**:
  - Account SID (sensitivo)
  - API Key (sensitivo)
- **Workspace**: voice-agent

### 4.3 Vercel
- **Serviço**: Deployment de aplicações web
- **Token**: Armazenado em HCP Terraform variable set
- **Scope**: Disponível para workspaces que precisem

---

## 5. Fluxo de Autenticação e Secrets

```
┌──────────────────────────────────────────────────────────────────┐
│                    Fluxo de Autenticação                         │
├──────────────────────────────────────────────────────────────────┤
│                                                                  │
│  GitHub App Private Key                                         │
│  └─> GitHub Provider (main.tf)                                 │
│      └─> Gerencia repositórios, teams, secrets                 │
│                                                                  │
│  HCP Terraform Token                                            │
│  ├─> TFE Provider (main.tf)                                    │
│  │   └─> Gerencia organizações, workspaces, variáveis          │
│  │                                                               │
│  └─> GitHub Actions Secret (main.tf)                           │
│      └─> CI/CD pode usar para runs automáticos                 │
│                                                                  │
│  Cloudflare API Token                                           │
│  ├─> Cloudflare Provider (main.tf)                             │
│  │   └─> Gerencia workers, deployments                         │
│  │                                                               │
│  ├─> HCP Terraform Variable Set (tfe-workspaces.tf)            │
│  │   └─> wrapper-api workspace                                 │
│  │   └─> voice-agent workspace                                 │
│  │                                                               │
│  └─> Cloudflare Worker Binding (cloudflare.tf)                 │
│      └─> Acessível dentro do worker runtime                    │
│                                                                  │
│  Discord Webhook URL                                            │
│  └─> Cloudflare Worker Binding (cloudflare.tf)                 │
│      └─> Worker recebe eventos via HCP Terraform notification  │
│          └─> Formata e envia para Discord                      │
│                                                                  │
└──────────────────────────────────────────────────────────────────┘
```

---

## 6. Estrutura de Módulos

### 6.1 Módulo: repo
**Localização**: `state/modules/repo/`
**Função**: Cria repositório GitHub com todas as configurações
**Usado por**: `repos.tf` via `for_each` em `local.repos`

### 6.2 Módulo: tfe-project
**Localização**: `state/modules/tfe-project/`
**Função**: Cria projeto HCP Terraform com variable sets
**Usado por**: `tfe.tf` via `for_each` em `local.projects`
**Outputs**: Project ID, Variable Set IDs

### 6.3 Módulo: tfe-workspace
**Localização**: `state/modules/tfe-workspace/`
**Função**: Cria workspace HCP Terraform com configurações avançadas
**Usado por**: `tfe-workspaces.tf`
**Features**:
- Preconditions para validação
- Configurações de VCS
- Auto-destroy
- Tags
- Settings (execution mode, agent pool, remote state)

### 6.4 Módulo: cloudflare-worker
**Localização**: `state/modules/cloudflare-worker/`
**Função**: Cria e gerencia Cloudflare workers
**Não está em uso direto** (configuração inline em cloudflare.tf)

---

## 7. Dependências e Relacionamentos

```
┌─────────────────────────────────────────────────────────────┐
│                    Gráfico de Dependências                  │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  local.repos ─┐                                            │
│               ├──> module.github_repos ──> GitHub Repos    │
│               │                                             │
│  local.projects ─┐                                         │
│                  ├──> module.tfe-projects ──> HCP Projects │
│                  │      └──> tfe_variable_set              │
│                  │           └──> tfe_variable             │
│                  │                                          │
│                  └──> module.tfe-projects-aRabbitHole       │
│                                                             │
│  data.tfe_workspace.github ──> tfe_notification_config     │
│  └──> Linked to Discord webhook (cloudflare_worker)       │
│                                                             │
│  cloudflare_worker ──┐                                     │
│                      ├──> cloudflare_worker_version        │
│                      │    └──> cloudflare_workers_deployment
│                      │                                      │
│                      └──> Bindings (secrets)               │
│                          ├─ DISCORD_WEBHOOK_URL           │
│                          └─ HCP_WEBHOOK_SECRET             │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## 8. Variáveis Críticas (terraform.tfvars)

As seguintes variáveis precisam ser definidas:

**GitHub**
- `GITHUB_ORGANIZATION` - Nome da organização
- `GH_APP_ID` - ID da aplicação GitHub
- `GH_APP_INSTALLATION_ORGANIZATION_ID` - ID de instalação
- `GH_APP_PRIVATE_KEY` - Chave privada (multi-linha)
- `GH_APP_PRIVATE_KEY_NO_NEW_LINES` - Chave sem quebras de linha

**HCP Terraform**
- `TF_TOKEN_APP_TERRAFORM_IO` - Token de autenticação

**Cloudflare**
- `CLOUDFLARE_API_TOKEN` - Token de autenticação

**AI Models**
- `GH_TOKEN_AI_MODELS` - Token para acesso ao repositório
- `GH_URL_AI_MODELS` - URL do repositório
- `GH_AI_MODEL` - Modelo selecionado

**Domínio**
- `MAIN_DOMAIN` - Domínio principal (ex: 0xhackerspace.dev)

**Discord**
- `DISCORD_BOT_WEBHOOK_URL` - URL do webhook

**Vercel**
- `VERCEL_API_TOKEN` - Token de autenticação

**Twilio**
- `TWILIO_ACCOUNT_SID` - SID da conta
- `TWILIO_API_KEY` - Chave de API

---

## 9. Requisitos Técnicos

### Versions
```hcl
Terraform >= 1.15
GitHub Provider ~> 6.0
TFE Provider ~> 0.79.0
Cloudflare Provider ~> 5
Random Provider (implícito)
```

### Backend
```hcl
Terraform Cloud (HCP Terraform)
Organization: 0xHackerSpace
Workspace: github
```

---

## 10. Considerações Operacionais

### 10.1 Segurança
- Todos os tokens e chaves são marcados como `sensitive = true`
- GitHub App authentication em lugar de PAT
- Webhook secret aleatório para Discord
- Múltiplas organizações de TFE (isolamento)

### 10.2 Rastreabilidade
- Notifications enviadas para Discord para todos os runs
- Triggers abrangem todo ciclo de vida (create, plan, apply, error, etc)
- Assessments e auto-destroy também monitorados

### 10.3 Escalabilidade
- Uso de `for_each` para repositórios e projects
- Módulos reutilizáveis
- Variable sets compartilhados entre workspaces
- Suporte para múltiplas organizações TFE

### 10.4 Manutenção
- Repositórios com template habilitado para replicação
- Estrutura locals.tf centraliza configurações
- Moved blocks rastreiam refatorações
- CI/CD integrado via GitHub Actions + HCP Terraform

---

## 11. Roadmap / Itens Comentados

- **Organization IanOliv**: Desabilitada, possível ativação futura
- **OPA Policies**: Template criado, aguardando implementação
- **Vercel Integration**: Variable set pronto, uso conforme necessário
- **Feature Flag**: Repositório criado, desenvolvimento em progresso

---

## Diagrama Resumido de Fluxo

```
GitHub Actions (CI/CD)
    │
    └──> HCP Terraform Run
         │
         ├──> Apply changes
         │   └──> Creates/Updates resources
         │
         └──> Sends Webhook
             │
             └──> Cloudflare Worker
                 │
                 └──> Formats & sends to Discord
                     │
                     └──> Team notification
```

---

**Última atualização**: 2026-09-10
**Maintainer**: 0xHackerSpace Team
**Estado**: Production

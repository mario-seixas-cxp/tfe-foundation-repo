# Matriz de escopo
| Item | Situação |
|---|---|
| Organization, Teams, Projects, Workspaces | Recursos declarados |
| RBAC | Organizacional, projeto por perfil e workspace por perfil/customizado |
| Variable Sets e Secrets | Recursos declarados; secrets convencionais no state |
| Sentinel | Exemplo configurado |
| OPA | Exemplo não ativado |
| Registry | Cadastro, sem publicação |
| Entra ID / Okta, VCS, Agents, OIDC, Dynamic Credentials, Workload Identity | Não implementados |
| Workflow | CLI Bash; CI/CD hospedado não implementado |
| Validação integrada | Pendente no ambiente |
| Handover | Checklist e documentação |

POC: TFE e RustFS existentes, k3s existente, WSL Ubuntu. Nenhum workload cloud é criado. Provider 0.81.0 candidato, sem validação de schema neste ambiente.


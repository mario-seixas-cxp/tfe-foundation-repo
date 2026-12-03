# Organização, times e RBAC
Edite `environments/poc/terraform.tfvars.json`. Os módulos em `modules/organization`, `modules/teams` e `modules/rbac` implementam os recursos; não edite os módulos para trocar nomes.

- `tfe_hostname`: hostname sem https://; `organization_name`: nome da organização; `admin_email`: e-mail aprovado.
- `teams`: chave lógica estável, `name`: nome do grupo no TFE, `usernames`: logins TFE existentes. Exemplo de entrada dentro de teams:
```json
"dev": {"name":"developers", "usernames":["usuario.tfe"]}
```
- `manage_projects`, `manage_workspaces`, `manage_policies`, `manage_vcs_settings`, `manage_modules`: permissões organizacionais; padrão false. Evite conceder administração global sem aprovação.
- `project_access`: associe chave do time e chave do projeto, não nomes ou IDs reais.
```json
"audit": {"team":"audit", "project":"app", "access":"read"}
```
- `workspace_access`: exemplo de acesso direto ao workspace:
```json
"dev": {"team":"dev", "workspace":"dev", "access":"write"}
```
Perfis de projeto: admin, maintain, write, read. Perfis de workspace: admin, write, plan, read. Para workspace customizado, use `permissions` no lugar de `access`, conforme schema em `modules/rbac/variables.tf.json`; RBAC customizado de projeto não está implementado. Permissões são aditivas, inclusive as herdadas. Lista de usuários vazia pode remover membros existentes. Não gerencie owners com este exemplo. Usuários precisam existir; SSO não está implementado.
Se organização ou recursos já existirem, não aplique antes de mapear e importar os recursos ao state. Valide o plano e teste cada perfil com conta de teste autorizada.


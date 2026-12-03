# Governança e Registry
Entrada: `environments/poc/terraform.tfvars.json`. Em `policies`, defina nome, caminho do arquivo e enforce_mode. Em `policy_sets`, associe chaves das policies e projetos/workspaces. A policy Sentinel de exemplo bloqueia delete; revise e obtenha aprovação antes de ativar. OPA contém somente exemplo não associado. Verifique licenciamento e compatibilidade do TFE.
Implementação: `modules/policies/main.tf`; fontes em `policies/`.
Em `registry_modules`, cadastre nome e provider, por exemplo:
```json
"example": {"name":"network","provider":"aws"}
```
Implementação: `modules/registry/main.tf`. Isso cria cadastro privado, não publica código nem versões, e não provisiona AWS. Integração VCS e publicação ficam pendentes de escopo e credenciais aprovados.


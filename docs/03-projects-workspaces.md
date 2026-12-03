# Projetos e workspaces
Arquivo de entrada: `environments/poc/terraform.tfvars.json`. Implementação: `modules/projects/main.tf`, `modules/workspaces/main.tf`.
Em `projects`, adicione pares chave lógica/nome real. Em `workspaces`, informe a chave do projeto e o nome do workspace:
```json
"projects": {"app":"fundos"},
"workspaces": {"dev":{"project":"app","name":"app-dev","auto_apply":false}}
```
Este é um fragmento do JSON, não o arquivo inteiro. Ajuste as referências em RBAC, variable sets e policy sets se remover chaves. Nome final do workspace: `<client_name>-<environment>-<name>` em prefixo minúsculo. Configure `terraform_version` com versão disponível no TFE. Execução remota sem agents; auto_apply false por padrão. Não há VCS nem workloads associados. Não renomeie chaves existentes sem avaliar migração de state.


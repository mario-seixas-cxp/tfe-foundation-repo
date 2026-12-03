# Fundação TFE — POC
Código Terraform nativo (.tf e .tf.json). Executar no WSL Ubuntu. TFE e RustFS existentes. Sem agents, SSO, VCS, dynamic credentials ou workloads. Provider 0.81.0 candidato, não homologado. Ver runbook.

```bash
cd environments/poc
cp backend.hcl.example backend.hcl
cp terraform.tfvars.json.example terraform.tfvars.json
# editar parâmetros; exportar TFE_TOKEN, AWS_ACCESS_KEY_ID e AWS_SECRET_ACCESS_KEY por mecanismo seguro
cd ../..
bash scripts/foundation.sh init
terraform fmt -recursive
bash scripts/foundation.sh validate
bash scripts/foundation.sh plan
# revisar plano antes de aplicar
bash scripts/foundation.sh apply
bash scripts/foundation.sh drift
```

Usuários devem existir no TFE. Preencher usernames; listas vazias removem membros dos times gerenciados. Não gerenciar owners com este exemplo. Permissões são aditivas. Secrets via TF_VAR_secret_values ficam no state e no plano; proteger ambos. Registry cria cadastro, não publica versão. Policy de bloqueio de delete é exemplo sujeito a aprovação. OPA é exemplo não associado. Backend precisa de bucket existente e teste de locking. Não usar endpoint HTTP fora de laboratório. Não executar destroy da fundação. Importar recursos existentes antes do apply. Nenhum teste contra TFE/RustFS foi realizado.

## Documentação operacional

- [Pre Requisitos](docs/01-pre-requisitos.md)
- [Organization Teams Rbac](docs/02-organization-teams-rbac.md)
- [Projects Workspaces](docs/03-projects-workspaces.md)
- [Variable Sets Secrets](docs/04-variable-sets-secrets.md)
- [Policies Registry](docs/05-policies-registry.md)
- [Operacao Validacao](docs/06-operacao-validacao.md)
- [Matriz Escopo](docs/07-matriz-escopo.md)

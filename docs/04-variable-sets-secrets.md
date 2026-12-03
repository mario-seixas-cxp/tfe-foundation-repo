# Variable Sets e Secrets
Entrada: `environments/poc/terraform.tfvars.json`; implementação: `modules/variable-sets/main.tf`.
Em `variable_sets`, defina nome e escopo (`global`, `projects` ou `workspaces`); use chaves lógicas existentes. Em `variables`, defina `set`, `key`, `value` e `category` (env ou terraform).
Exemplo de entrada em `secret_definitions`:
```json
"api": {"set":"app","key":"API_TOKEN","category":"env"}
```
Forneça `TF_VAR_secret_values` como JSON com a mesma chave `api`, por mecanismo seguro, sem gravar no Git. Não use valores reais em exemplos. O recurso convencional armazena secrets no state e potencialmente no plano; proteja bucket, backups e plano. O atributo sensitive não criptografa state. Não confunda com Dynamic Credentials, fora do escopo.


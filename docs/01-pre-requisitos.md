# Pré-requisitos e backend
No WSL Ubuntu, confirme `terraform version` (>= 1.11 e < 2), `git --version` e acesso HTTPS ao TFE. O provider candidato é 0.81.0; confirmar compatibilidade com a instalação antes do apply. TFE, RustFS, bucket e token autorizado devem existir. Não são provisionados por esta fundação.

Na raiz do repo:
```bash
cp environments/poc/backend.hcl.example environments/poc/backend.hcl
cp environments/poc/terraform.tfvars.json.example environments/poc/terraform.tfvars.json
```
Edite `backend.hcl`: bucket, key, region e endpoints.s3. Use HTTPS fora do laboratório. Valide suporte a locking S3 do RustFS; não desative locking para contornar falhas sem aprovação. Configure CA confiável no WSL.
```bash
read -rsp 'Token TFE: ' TFE_TOKEN; echo; export TFE_TOKEN
read -rp 'Access key RustFS: ' AWS_ACCESS_KEY_ID; export AWS_ACCESS_KEY_ID
read -rsp 'Secret RustFS: ' AWS_SECRET_ACCESS_KEY; echo; export AWS_SECRET_ACCESS_KEY
```
Não grave credenciais no Git. O backend e o tfvars locais são ignorados; versione apenas parâmetros não sensíveis aprovados, por exemplo no template. Confirme acesso ao bucket e permissões de leitura, escrita e locking.


# Operação e validação
Execute na raiz do repositório pelo WSL. Depois de parametrizar:
```bash
terraform fmt -recursive
bash scripts/foundation.sh init
bash scripts/foundation.sh validate
bash scripts/foundation.sh plan
```
Revise o plano: organização, times, memberships, projetos, workspaces, RBAC, variáveis, policies e registry. Pare se houver exclusões ou substituições inesperadas. Obtenha aprovação antes do comando abaixo; ele aplica o plano salvo sem nova confirmação interativa.
```bash
bash scripts/foundation.sh apply
bash scripts/foundation.sh drift
```
Drift retorna 0 sem mudanças, 2 com mudanças e 1 em erro. Não execute destroy. Se houver falha parcial, investigue e gere novo plano. Não apague state nem force unlock sem confirmar ausência de execução ativa.

## Checklist de homologação
- [ ] Backend remoto e locking verificados.
- [ ] Init, validate e plan bem-sucedidos.
- [ ] Apply aprovado e concluído.
- [ ] Times e usuários conferidos; testes positivos e negativos de RBAC.
- [ ] Projetos, workspaces e escopos de variáveis conferidos.
- [ ] Policy testada com plano permitido e proibido.
- [ ] Cadastro Registry conferido.
- [ ] Drift sem alterações e evidências sem secrets.
- [ ] Handover e aprovação do cliente.

O portal serve para conferência, não para configuração manual. Script orquestra CLI, Terraform resolve dependências. Pipeline hospedado não está implementado. Não há homologação real neste pacote.


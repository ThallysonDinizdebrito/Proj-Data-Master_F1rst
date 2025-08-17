# Projeto Terraform Azure - Workspace Databricks

Este projeto utiliza Terraform para provisionar recursos no Azure, incluindo Resource Group, Storage Account e Workspace Databricks, de forma replicável e automatizada.

---

## Pré-requisitos

- Azure CLI instalada e autenticada (`az login`)
- Terraform (versão 1.12.2 ou superior)
- PowerShell (para execução do script `deploy.ps1`)

---

## Variáveis do Projeto

| Variável         | Descrição                      | Valor Padrão  | Observação                                  |
|------------------|-------------------------------|---------------|---------------------------------------------|
| `project_name`   | Nome do projeto e recursos     | `proj-dados`  | Pode ser alterado no arquivo de variáveis   |
| `location`       | Região Azure onde os recursos serão criados | `westeurope`     | Pode ser alterado no arquivo de variáveis   |
| `subscription_id` | ID da subscription Azure       | *Não possui*  | Obtido automaticamente via script `deploy.ps1` ou informado manualmente |

---

## Como Replicar este Projeto

### 1. Utilizando o Script `deploy.ps1` (recomendado)

Este script facilita a execução automatizando a captura do ID da subscription ativa no Azure e executando os comandos Terraform.

- Faça login na Azure CLI com:

  ```powershell
  az login
---

cd C:\Users\Thall\infra\proj-dados\infra\dev
  Execute o script:
  .\deploy.ps1

---
  O script irá detectar automaticamente sua subscription atual e realizar o deploy dos recursos.


 ###  2. Execução Manual via Terraform


Crie um arquivo terraform.tfvars na raiz do projeto com o conteúdo:

subscription_id = "seu-id-da-subscription-aqui"


Em seguida, execute:


terraform init
terraform plan -var="subscription_id=seu-id-da-subscription-aqui"
terraform apply -auto-approve -var="subscription_id=seu-id-da-subscription-aqui"

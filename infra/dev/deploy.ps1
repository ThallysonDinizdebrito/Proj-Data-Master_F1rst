Write-Host "Fazendo login no Azure..."
az login

Write-Host "Obtendo Subscription ID atual..."
$subscriptionId = az account show --query id -o tsv
Write-Host -var "subscription_id=$subscriptionId"


Write-Host "Executando Terraform com a subscription $subscriptionId"
terraform init

# Declaração antecipada da variável com o parâmetro -var
Write-Host "Subscription ID: $subscriptionId"
$terraformVars = "-var subscription_id=$subscriptionId"

# Verifica se o recurso já está no estado do Terraform
Write-Host "Verificando se o recurso já foi importado..."
$resourceName = "module.databricks_workspace.azurerm_databricks_workspace.dbw"
$resourceExists = terraform state list | Select-String $resourceName

if (-not $resourceExists) {
    Write-Host "Importando recurso existente do Databricks..."
    $resourceId = "/subscriptions/$subscriptionId/resourceGroups/proj-dados-rg/providers/Microsoft.Databricks/workspaces/proj-dados-dbw"
    terraform import $resourceName $resourceId
} else {
    Write-Host "Recurso já importado. Ignorando import."
}

Write-Host "Executando terraform plan..."
terraform plan -var "subscription_id=$subscriptionId"

Write-Host "Aplicando terraform apply..."
terraform apply -auto-approve -var "subscription_id=$subscriptionId"
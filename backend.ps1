# ================================
# VARIABLES
# ================================
$subscriptionName = "Azure subscription 1"
$resourceGroup    = "tfstate-day04"
$location         = "eastus"
$storageAccount   = "mytfstorageday4"   # must be globally unique
$containerName    = "tfstatecontainer"      # lowercase only

# ================================
# LOGIN & SET SUBSCRIPTION
# ================================
Write-Host "Logging into Azure..."
az login

Write-Host "Setting subscription..."
az account set --subscription $subscriptionName

# ================================
# CREATE RESOURCE GROUP
# ================================
Write-Host "Creating Resource Group..."
az group create `
  --name $resourceGroup `
  --location $location

# ================================
# CREATE STORAGE ACCOUNT
# ================================
Write-Host "Creating Storage Account..."
az storage account create `
  --name $storageAccount `
  --resource-group $resourceGroup `
  --location $location `
  --sku Standard_LRS `
  --kind StorageV2

# ================================
# CREATE BLOB CONTAINER (SECURE WAY)
# ================================
Write-Host "Creating Blob Container..."
az storage container create `
  --name $containerName `
  --account-name $storageAccount `
  --auth-mode login

Write-Host "✅ Deployment completed successfully!"
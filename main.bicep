// Learn Azure: a storage account and a free web app, deployed by GitHub Actions
param location string = resourceGroup().location

@allowed(['dev', 'prod'])
param env string = 'dev'

// the same 13 characters every time for this resource group
var suffix = uniqueString(resourceGroup().id)

resource storage 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: 'stlearnaz${suffix}'
  location: location
  sku: {
    name: 'Standard_LRS'
  }
  kind: 'StorageV2'
  properties: {
    minimumTlsVersion: 'TLS1_2'
    allowBlobPublicAccess: false
  }
  tags: {
    env: env
    series: 'learn-azure'
    deployedBy: 'github-actions'
  }
}

output storageName string = storage.name

// a free App Service plan and a web app that uses the storage account
resource plan 'Microsoft.Web/serverfarms@2023-12-01' = {
  name: 'asp-learnazure-${env}'
  location: location
  sku: {
    name: 'F1'
  }
  kind: 'linux'
  properties: {
    reserved: true
  }
}

resource app 'Microsoft.Web/sites@2023-12-01' = {
  name: 'app-learnazure-${suffix}'
  location: location
  properties: {
    serverFarmId: plan.id
    httpsOnly: true
    siteConfig: {
      linuxFxVersion: 'NODE|22-lts'
      appSettings: [
        {
          name: 'STORAGE_ACCOUNT_NAME'
          value: storage.name
        }
      ]
    }
  }
  tags: {
    env: env
    series: 'learn-azure'
  }
}

output appUrl string = 'https://${app.properties.defaultHostName}'


trigger:
- main

pool:
  vmImage: ubuntu-latest

steps:
- checkout: self
  displayName: 'Checkout source code'

- script: |
    echo "Welcome to Azure DevOps CI Pipeline"
    echo "Checking project files..."
    ls -la
  displayName: 'List project files'

- script: |
    echo "Building Docker image..."
    docker build -t azure-devops-flask:$(Build.BuildId) .
  displayName: 'Build Docker image'

- script: |
    echo "Verifying Docker image..."
    docker images
    docker image inspect azure-devops-flask:$(Build.BuildId)
  displayName: 'Verify Docker image'

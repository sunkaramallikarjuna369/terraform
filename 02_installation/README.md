# Module 02: Installation & Setup

```
╔══════════════════════════════════════════════════════════════════════════════════════╗
║                                                                                      ║
║   ██╗███╗   ██╗███████╗████████╗ █████╗ ██╗     ██╗      █████╗ ████████╗██╗ ██████╗ ███╗   ██╗ ║
║   ██║████╗  ██║██╔════╝╚══██╔══╝██╔══██╗██║     ██║     ██╔══██╗╚══██╔══╝██║██╔═══██╗████╗  ██║ ║
║   ██║██╔██╗ ██║███████╗   ██║   ███████║██║     ██║     ███████║   ██║   ██║██║   ██║██╔██╗ ██║ ║
║   ██║██║╚██╗██║╚════██║   ██║   ██╔══██║██║     ██║     ██╔══██║   ██║   ██║██║   ██║██║╚██╗██║ ║
║   ██║██║ ╚████║███████║   ██║   ██║  ██║███████╗███████╗██║  ██║   ██║   ██║╚██████╔╝██║ ╚████║ ║
║   ╚═╝╚═╝  ╚═══╝╚══════╝   ╚═╝   ╚═╝  ╚═╝╚══════╝╚══════╝╚═╝  ╚═╝   ╚═╝   ╚═╝ ╚═════╝ ╚═╝  ╚═══╝ ║
║                                                                                      ║
║                    Setting Up Your DevOps Environment                                ║
║                                                                                      ║
╚══════════════════════════════════════════════════════════════════════════════════════╝
```

## What You'll Install

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           TOOLS TO INSTALL                                           │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   ┌─────────────────┐   ┌─────────────────┐   ┌─────────────────┐                   │
│   │   TERRAFORM     │   │    KUBECTL      │   │      HELM       │                   │
│   │                 │   │                 │   │                 │                   │
│   │   Infrastructure│   │   Kubernetes    │   │   Package       │                   │
│   │   as Code       │   │   CLI Tool      │   │   Manager       │                   │
│   │                 │   │                 │   │                 │                   │
│   └─────────────────┘   └─────────────────┘   └─────────────────┘                   │
│                                                                                     │
│   ┌─────────────────┐   ┌─────────────────┐   ┌─────────────────┐                   │
│   │    AWS CLI      │   │   AZURE CLI     │   │   GCLOUD CLI    │                   │
│   │                 │   │                 │   │                 │                   │
│   │   Amazon Web    │   │   Microsoft     │   │   Google Cloud  │                   │
│   │   Services      │   │   Azure         │   │   Platform      │                   │
│   │                 │   │                 │   │                 │                   │
│   └─────────────────┘   └─────────────────┘   └─────────────────┘                   │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## 1. Installing Terraform

### Windows

```powershell
# Option 1: Using Chocolatey (Recommended)
choco install terraform

# Option 2: Using Scoop
scoop install terraform

# Option 3: Manual Installation
# 1. Download from https://developer.hashicorp.com/terraform/downloads
# 2. Extract the zip file
# 3. Add the folder to your PATH environment variable
```

### macOS

```bash
# Option 1: Using Homebrew (Recommended)
brew tap hashicorp/tap
brew install hashicorp/tap/terraform

# Option 2: Manual Installation
# Download from https://developer.hashicorp.com/terraform/downloads
```

### Linux (Ubuntu/Debian)

```bash
# Add HashiCorp GPG key
wget -O- https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg

# Add HashiCorp repository
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list

# Update and install
sudo apt update && sudo apt install terraform
```

### Verify Installation

```bash
terraform --version
# Output: Terraform v1.x.x
```

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                        TERRAFORM INSTALLATION CHECK                                  │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   $ terraform --version                                                             │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │  Terraform v1.6.0                                                           │   │
│   │  on linux_amd64                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   If you see a version number, Terraform is installed correctly!                    │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## 2. Installing kubectl (Kubernetes CLI)

### Windows

```powershell
# Using Chocolatey
choco install kubernetes-cli

# Using Scoop
scoop install kubectl
```

### macOS

```bash
# Using Homebrew
brew install kubectl
```

### Linux

```bash
# Download latest release
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"

# Install
sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl

# Verify
kubectl version --client
```

## 3. Installing Helm

### Windows

```powershell
# Using Chocolatey
choco install kubernetes-helm

# Using Scoop
scoop install helm
```

### macOS

```bash
# Using Homebrew
brew install helm
```

### Linux

```bash
# Using script
curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash

# Verify
helm version
```

## 4. Installing Cloud CLIs

### AWS CLI

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              AWS CLI INSTALLATION                                    │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   Windows:                                                                          │
│   ────────                                                                          │
│   # Download and run the MSI installer from:                                        │
│   # https://awscli.amazonaws.com/AWSCLIV2.msi                                       │
│                                                                                     │
│   macOS:                                                                            │
│   ──────                                                                            │
│   curl "https://awscli.amazonaws.com/AWSCLIV2.pkg" -o "AWSCLIV2.pkg"               │
│   sudo installer -pkg AWSCLIV2.pkg -target /                                        │
│                                                                                     │
│   Linux:                                                                            │
│   ──────                                                                            │
│   curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"│
│   unzip awscliv2.zip                                                                │
│   sudo ./aws/install                                                                │
│                                                                                     │
│   Verify:                                                                           │
│   ───────                                                                           │
│   aws --version                                                                     │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

### Azure CLI

```bash
# Windows (PowerShell)
Invoke-WebRequest -Uri https://aka.ms/installazurecliwindows -OutFile .\AzureCLI.msi
Start-Process msiexec.exe -Wait -ArgumentList '/I AzureCLI.msi /quiet'

# macOS
brew install azure-cli

# Linux (Ubuntu/Debian)
curl -sL https://aka.ms/InstallAzureCLIDeb | sudo bash

# Verify
az --version
```

### Google Cloud CLI

```bash
# Windows
# Download installer from: https://cloud.google.com/sdk/docs/install

# macOS
brew install --cask google-cloud-sdk

# Linux
curl https://sdk.cloud.google.com | bash
exec -l $SHELL
gcloud init

# Verify
gcloud --version
```

## 5. Setting Up Cloud Credentials

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                         CLOUD CREDENTIALS SETUP                                      │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   AWS CREDENTIALS                                                                   │
│   ═══════════════                                                                   │
│                                                                                     │
│   1. Go to AWS Console → IAM → Users → Your User → Security Credentials            │
│   2. Create Access Key                                                              │
│   3. Configure AWS CLI:                                                             │
│                                                                                     │
│   $ aws configure                                                                   │
│   AWS Access Key ID [None]: YOUR_ACCESS_KEY                                         │
│   AWS Secret Access Key [None]: YOUR_SECRET_KEY                                     │
│   Default region name [None]: us-east-1                                             │
│   Default output format [None]: json                                                │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   AZURE CREDENTIALS                                                                 │
│   ═════════════════                                                                 │
│                                                                                     │
│   $ az login                                                                        │
│   # Browser will open for authentication                                            │
│                                                                                     │
│   # For service principal (automation):                                             │
│   $ az ad sp create-for-rbac --name "terraform-sp" --role contributor              │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   GCP CREDENTIALS                                                                   │
│   ═══════════════                                                                   │
│                                                                                     │
│   $ gcloud auth login                                                               │
│   # Browser will open for authentication                                            │
│                                                                                     │
│   $ gcloud auth application-default login                                           │
│   # For Terraform to use your credentials                                           │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## 6. IDE Setup (VS Code Recommended)

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                           VS CODE EXTENSIONS                                         │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   Install these extensions for the best experience:                                 │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   1. HashiCorp Terraform                                                    │   │
│   │      - Syntax highlighting                                                  │   │
│   │      - Auto-completion                                                      │   │
│   │      - Format on save                                                       │   │
│   │                                                                             │   │
│   │   2. Kubernetes                                                             │   │
│   │      - YAML support for K8s manifests                                       │   │
│   │      - Cluster explorer                                                     │   │
│   │                                                                             │   │
│   │   3. YAML                                                                   │   │
│   │      - YAML language support                                                │   │
│   │                                                                             │   │
│   │   4. Docker                                                                 │   │
│   │      - Dockerfile support                                                   │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   Install via command line:                                                         │
│   code --install-extension hashicorp.terraform                                      │
│   code --install-extension ms-kubernetes-tools.vscode-kubernetes-tools              │
│   code --install-extension redhat.vscode-yaml                                       │
│   code --install-extension ms-azuretools.vscode-docker                              │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## 7. Verify Complete Setup

Run this script to verify all tools are installed:

```bash
#!/bin/bash

echo "============================================"
echo "       DevOps Tools Installation Check      "
echo "============================================"
echo ""

check_tool() {
    if command -v $1 &> /dev/null; then
        echo "[OK] $1 is installed: $($1 --version 2>&1 | head -n 1)"
    else
        echo "[MISSING] $1 is not installed"
    fi
}

check_tool terraform
check_tool kubectl
check_tool helm
check_tool aws
check_tool az
check_tool gcloud

echo ""
echo "============================================"
echo "           Check Complete!                  "
echo "============================================"
```

Save as `check_tools.sh` and run:

```bash
chmod +x check_tools.sh
./check_tools.sh
```

## Environment Variables

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                        RECOMMENDED ENVIRONMENT VARIABLES                             │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   Add these to your shell profile (~/.bashrc, ~/.zshrc, etc.):                      │
│                                                                                     │
│   # Terraform                                                                       │
│   export TF_LOG=INFO                          # Logging level                       │
│   export TF_PLUGIN_CACHE_DIR="$HOME/.terraform.d/plugin-cache"                      │
│                                                                                     │
│   # AWS                                                                             │
│   export AWS_DEFAULT_REGION="us-east-1"                                             │
│   export AWS_PROFILE="default"                                                      │
│                                                                                     │
│   # Azure                                                                           │
│   export ARM_SUBSCRIPTION_ID="your-subscription-id"                                 │
│                                                                                     │
│   # GCP                                                                             │
│   export GOOGLE_PROJECT="your-project-id"                                           │
│   export GOOGLE_REGION="us-central1"                                                │
│                                                                                     │
│   # Kubernetes                                                                      │
│   export KUBECONFIG="$HOME/.kube/config"                                            │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Summary

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              MODULE 02 SUMMARY                                       │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   Tools Installed:                                                                  │
│                                                                                     │
│   ✓ Terraform - Infrastructure as Code                                              │
│   ✓ kubectl - Kubernetes command-line tool                                          │
│   ✓ Helm - Kubernetes package manager                                               │
│   ✓ AWS CLI - Amazon Web Services CLI                                               │
│   ✓ Azure CLI - Microsoft Azure CLI                                                 │
│   ✓ gcloud - Google Cloud CLI                                                       │
│   ✓ VS Code Extensions - IDE support                                                │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   Next: Learn HCL (HashiCorp Configuration Language) basics!                        │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Next Steps

```bash
cd ../03_hcl_basics
```

## Resources

- [Terraform Downloads](https://developer.hashicorp.com/terraform/downloads)
- [kubectl Installation](https://kubernetes.io/docs/tasks/tools/)
- [Helm Installation](https://helm.sh/docs/intro/install/)
- [AWS CLI Installation](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html)
- [Azure CLI Installation](https://docs.microsoft.com/en-us/cli/azure/install-azure-cli)
- [Google Cloud SDK Installation](https://cloud.google.com/sdk/docs/install)

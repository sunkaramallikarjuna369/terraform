# Module 11: CI/CD Pipelines for Infrastructure

```
╔══════════════════════════════════════════════════════════════════════════════════════╗
║                                                                                      ║
║    ██████╗██╗    ██╗ ██████╗██████╗                                                 ║
║   ██╔════╝██║   ██╔╝██╔════╝██╔══██╗                                                ║
║   ██║     ██║  ██╔╝ ██║     ██║  ██║                                                ║
║   ██║     ██║ ██╔╝  ██║     ██║  ██║                                                ║
║   ╚██████╗██║██╔╝   ╚██████╗██████╔╝                                                ║
║    ╚═════╝╚═╝╚═╝     ╚═════╝╚═════╝                                                 ║
║                                                                                      ║
║                    Automating Infrastructure Deployments                             ║
║                                                                                      ║
╚══════════════════════════════════════════════════════════════════════════════════════╝
```

## Why CI/CD for Infrastructure?

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                     WHY CI/CD FOR INFRASTRUCTURE?                                    │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   MANUAL DEPLOYMENT                    CI/CD DEPLOYMENT                     │   │
│   │   ═════════════════                    ═══════════════                      │   │
│   │                                                                             │   │
│   │   Developer runs:                      Developer pushes code:               │   │
│   │   terraform plan                       git push                             │   │
│   │   terraform apply                            │                              │   │
│   │        │                                     ▼                              │   │
│   │        │                               ┌─────────────┐                      │   │
│   │        │                               │   CI/CD     │                      │   │
│   │        ▼                               │   Pipeline  │                      │   │
│   │   Hope nothing                         └──────┬──────┘                      │   │
│   │   goes wrong!                                 │                              │   │
│   │                                               ▼                              │   │
│   │   Problems:                            Automated:                           │   │
│   │   • Human error                        • Validation                         │   │
│   │   • No audit trail                     • Security scan                      │   │
│   │   • Inconsistent                       • Plan review                        │   │
│   │   • No review                          • Apply with approval                │   │
│   │                                        • Full audit trail                   │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## CI/CD Pipeline Stages

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                        CI/CD PIPELINE STAGES                                         │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   ┌─────────┐   ┌─────────┐   ┌─────────┐   ┌─────────┐   ┌─────────┐              │
│   │  LINT   │──▶│VALIDATE │──▶│  PLAN   │──▶│ APPROVE │──▶│  APPLY  │              │
│   └─────────┘   └─────────┘   └─────────┘   └─────────┘   └─────────┘              │
│                                                                                     │
│   ═══════════════════════════════════════════════════════════════════════════════   │
│                                                                                     │
│   1. LINT                                                                           │
│      ────                                                                           │
│      • terraform fmt -check                                                         │
│      • tflint                                                                       │
│      • checkov / tfsec (security)                                                   │
│                                                                                     │
│   2. VALIDATE                                                                       │
│      ────────                                                                       │
│      • terraform init                                                               │
│      • terraform validate                                                           │
│                                                                                     │
│   3. PLAN                                                                           │
│      ────                                                                           │
│      • terraform plan -out=tfplan                                                   │
│      • Save plan as artifact                                                        │
│      • Post plan to PR                                                              │
│                                                                                     │
│   4. APPROVE                                                                        │
│      ───────                                                                        │
│      • Manual approval gate                                                         │
│      • Review plan output                                                           │
│      • Required for production                                                      │
│                                                                                     │
│   5. APPLY                                                                          │
│      ─────                                                                          │
│      • terraform apply tfplan                                                       │
│      • Only on main branch                                                          │
│      • After approval                                                               │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## GitHub Actions

```yaml
name: Terraform CI/CD

on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

env:
  TF_VERSION: "1.6.0"
  AWS_REGION: "us-east-1"

jobs:
  lint:
    name: Lint
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - name: Setup Terraform
        uses: hashicorp/setup-terraform@v3
        with:
          terraform_version: ${{ env.TF_VERSION }}

      - name: Terraform Format Check
        run: terraform fmt -check -recursive

      - name: Run tflint
        uses: terraform-linters/setup-tflint@v4
      - run: tflint --init && tflint

      - name: Run Checkov
        uses: bridgecrewio/checkov-action@master
        with:
          directory: .
          framework: terraform

  validate:
    name: Validate
    runs-on: ubuntu-latest
    needs: lint
    steps:
      - uses: actions/checkout@v4

      - name: Setup Terraform
        uses: hashicorp/setup-terraform@v3
        with:
          terraform_version: ${{ env.TF_VERSION }}

      - name: Terraform Init
        run: terraform init -backend=false

      - name: Terraform Validate
        run: terraform validate

  plan:
    name: Plan
    runs-on: ubuntu-latest
    needs: validate
    if: github.event_name == 'pull_request'
    steps:
      - uses: actions/checkout@v4

      - name: Setup Terraform
        uses: hashicorp/setup-terraform@v3
        with:
          terraform_version: ${{ env.TF_VERSION }}

      - name: Configure AWS Credentials
        uses: aws-actions/configure-aws-credentials@v4
        with:
          aws-access-key-id: ${{ secrets.AWS_ACCESS_KEY_ID }}
          aws-secret-access-key: ${{ secrets.AWS_SECRET_ACCESS_KEY }}
          aws-region: ${{ env.AWS_REGION }}

      - name: Terraform Init
        run: terraform init

      - name: Terraform Plan
        id: plan
        run: terraform plan -no-color -out=tfplan
        continue-on-error: true

      - name: Post Plan to PR
        uses: actions/github-script@v7
        with:
          script: |
            const output = `#### Terraform Plan
            \`\`\`
            ${{ steps.plan.outputs.stdout }}
            \`\`\`
            `;
            github.rest.issues.createComment({
              issue_number: context.issue.number,
              owner: context.repo.owner,
              repo: context.repo.repo,
              body: output
            })

  apply:
    name: Apply
    runs-on: ubuntu-latest
    needs: validate
    if: github.ref == 'refs/heads/main' && github.event_name == 'push'
    environment: production
    steps:
      - uses: actions/checkout@v4

      - name: Setup Terraform
        uses: hashicorp/setup-terraform@v3
        with:
          terraform_version: ${{ env.TF_VERSION }}

      - name: Configure AWS Credentials
        uses: aws-actions/configure-aws-credentials@v4
        with:
          aws-access-key-id: ${{ secrets.AWS_ACCESS_KEY_ID }}
          aws-secret-access-key: ${{ secrets.AWS_SECRET_ACCESS_KEY }}
          aws-region: ${{ env.AWS_REGION }}

      - name: Terraform Init
        run: terraform init

      - name: Terraform Apply
        run: terraform apply -auto-approve
```

## GitLab CI

```yaml
stages:
  - lint
  - validate
  - plan
  - apply

variables:
  TF_VERSION: "1.6.0"
  TF_ROOT: ${CI_PROJECT_DIR}

image:
  name: hashicorp/terraform:${TF_VERSION}
  entrypoint: [""]

cache:
  paths:
    - ${TF_ROOT}/.terraform

before_script:
  - cd ${TF_ROOT}

lint:
  stage: lint
  script:
    - terraform fmt -check -recursive
  rules:
    - if: $CI_PIPELINE_SOURCE == "merge_request_event"
    - if: $CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH

validate:
  stage: validate
  script:
    - terraform init -backend=false
    - terraform validate
  rules:
    - if: $CI_PIPELINE_SOURCE == "merge_request_event"
    - if: $CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH

plan:
  stage: plan
  script:
    - terraform init
    - terraform plan -out=tfplan
  artifacts:
    paths:
      - ${TF_ROOT}/tfplan
    expire_in: 1 week
  rules:
    - if: $CI_PIPELINE_SOURCE == "merge_request_event"
    - if: $CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH

apply:
  stage: apply
  script:
    - terraform init
    - terraform apply -auto-approve tfplan
  dependencies:
    - plan
  rules:
    - if: $CI_COMMIT_BRANCH == $CI_DEFAULT_BRANCH
      when: manual
  environment:
    name: production
```

## Terraform Cloud

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                        TERRAFORM CLOUD                                               │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   Terraform Cloud provides built-in CI/CD for Terraform:                            │
│                                                                                     │
│   ┌─────────────────────────────────────────────────────────────────────────────┐   │
│   │                                                                             │   │
│   │   1. Connect VCS (GitHub, GitLab, etc.)                                     │   │
│   │                                                                             │   │
│   │   2. Configure Workspace                                                    │   │
│   │      • Variables                                                            │   │
│   │      • Environment variables                                                │   │
│   │      • Terraform version                                                    │   │
│   │                                                                             │   │
│   │   3. Automatic Runs                                                         │   │
│   │      • Plan on PR                                                           │   │
│   │      • Apply on merge                                                       │   │
│   │                                                                             │   │
│   │   4. Features                                                               │   │
│   │      • Remote state management                                              │   │
│   │      • Policy as Code (Sentinel)                                            │   │
│   │      • Cost estimation                                                      │   │
│   │      • Private registry                                                     │   │
│   │                                                                             │   │
│   └─────────────────────────────────────────────────────────────────────────────┘   │
│                                                                                     │
│   terraform {                                                                       │
│     cloud {                                                                         │
│       organization = "my-org"                                                       │
│       workspaces {                                                                  │
│         name = "my-workspace"                                                       │
│       }                                                                             │
│     }                                                                               │
│   }                                                                                 │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Security Scanning Tools

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                        SECURITY SCANNING TOOLS                                       │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   CHECKOV                                                                           │
│   ═══════                                                                           │
│   pip install checkov                                                               │
│   checkov -d . --framework terraform                                                │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   TFSEC                                                                             │
│   ═════                                                                             │
│   brew install tfsec                                                                │
│   tfsec .                                                                           │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   TERRASCAN                                                                         │
│   ═════════                                                                         │
│   brew install terrascan                                                            │
│   terrascan scan -t aws                                                             │
│                                                                                     │
│   ─────────────────────────────────────────────────────────────────────────────     │
│                                                                                     │
│   TFLINT                                                                            │
│   ══════                                                                            │
│   brew install tflint                                                               │
│   tflint --init                                                                     │
│   tflint                                                                            │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Best Practices

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                        CI/CD BEST PRACTICES                                          │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   1. NEVER STORE SECRETS IN CODE                                                    │
│      ───────────────────────────                                                    │
│      • Use CI/CD secrets                                                            │
│      • Use cloud IAM roles                                                          │
│      • Use HashiCorp Vault                                                          │
│                                                                                     │
│   2. USE REMOTE STATE                                                               │
│      ────────────────────                                                           │
│      • S3, Azure Blob, GCS                                                          │
│      • Terraform Cloud                                                              │
│      • Enable state locking                                                         │
│                                                                                     │
│   3. REQUIRE PLAN REVIEW                                                            │
│      ─────────────────────                                                          │
│      • Post plan to PR                                                              │
│      • Require approval for apply                                                   │
│      • Use branch protection                                                        │
│                                                                                     │
│   4. USE ENVIRONMENTS                                                               │
│      ─────────────────────                                                          │
│      • Separate dev/staging/prod                                                    │
│      • Different approval rules                                                     │
│      • Different credentials                                                        │
│                                                                                     │
│   5. IMPLEMENT DRIFT DETECTION                                                      │
│      ────────────────────────────                                                   │
│      • Scheduled plan runs                                                          │
│      • Alert on drift                                                               │
│      • Auto-remediate or notify                                                     │
│                                                                                     │
│   6. VERSION EVERYTHING                                                             │
│      ───────────────────────                                                        │
│      • Pin Terraform version                                                        │
│      • Pin provider versions                                                        │
│      • Pin module versions                                                          │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Hands-On Examples

See the following folders for complete CI/CD examples:
- `github-actions/` - GitHub Actions workflow
- `gitlab-ci/` - GitLab CI pipeline
- `terraform-cloud/` - Terraform Cloud configuration

## Summary

```
┌─────────────────────────────────────────────────────────────────────────────────────┐
│                              MODULE 11 SUMMARY                                       │
├─────────────────────────────────────────────────────────────────────────────────────┤
│                                                                                     │
│   What You Learned:                                                                 │
│                                                                                     │
│   ✓ Why CI/CD for infrastructure                                                    │
│   ✓ CI/CD pipeline stages                                                           │
│   ✓ GitHub Actions for Terraform                                                    │
│   ✓ GitLab CI for Terraform                                                         │
│   ✓ Terraform Cloud                                                                 │
│   ✓ Security scanning tools                                                         │
│   ✓ CI/CD best practices                                                            │
│                                                                                     │
└─────────────────────────────────────────────────────────────────────────────────────┘
```

## Next Steps

```bash
cd ../12_best_practices
```

## Resources

- [GitHub Actions for Terraform](https://developer.hashicorp.com/terraform/tutorials/automation/github-actions)
- [GitLab CI for Terraform](https://docs.gitlab.com/ee/user/infrastructure/iac/)
- [Terraform Cloud](https://developer.hashicorp.com/terraform/cloud-docs)

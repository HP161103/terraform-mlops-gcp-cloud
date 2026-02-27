# Terraform MLOps Infrastructure on GCP

Provisioning production-grade MLOps infrastructure on Google Cloud Platform using Terraform — built for the [MOMENT](https://github.com/your-username/moment) literary interpretation pipeline.

> **Course**: DADS 7305 — MLOps  
> **Author**: Heet Pravinchandra  
> **Base Lab**: Terraform Beginner Lab (GCP Version)

---

## What This Project Does

This project uses Terraform to provision a complete MLOps infrastructure on GCP with a single command. Instead of manually clicking through the GCP Console to create resources, everything is defined as code — reproducible, version-controlled, and teardown-able in seconds.

### Architecture

```
┌───────────────────────────────────────────────────────────────┐
│                        GCP Project                            │
│                                                               │
│   ┌──────────────┐   ┌────────────────┐   ┌───────────────┐  │
│   │  GCS: Raw     │──▶│ GCS: Processed  │──▶│ GCS: Artifacts│  │
│   │  (versioned)  │   │  (versioned)    │   │  (versioned)  │  │
│   │  + lifecycle   │   │                 │   │               │  │
│   └──────────────┘   └────────────────┘   └───────┬───────┘  │
│          ▲                                         │          │
│          │                                         ▼          │
│   ┌──────┴──────────────────────┐   ┌──────────────────────┐  │
│   │  Compute Engine VM          │   │  Vertex AI            │  │
│   │  • Docker + Compose         │   │  • Dataset (tabular)  │  │
│   │  • Airflow orchestration    │   │  • Serving Endpoint   │  │
│   │  • Firewall: SSH + 8080     │   │                       │  │
│   └─────────────────────────────┘   └──────────────────────┘  │
│                                                               │
│   ┌─────────────────────────────┐                             │
│   │  Artifact Registry          │                             │
│   │  • Docker image storage     │                             │
│   └─────────────────────────────┘                             │
└───────────────────────────────────────────────────────────────┘
```

### Resources Provisioned (13 total)

| Resource | Purpose |
|---|---|
| 3× GCS Buckets | Raw data → Processed data → Model artifacts pipeline |
| 1× Compute Engine VM | Runs Dockerized Airflow for pipeline orchestration |
| 2× Firewall Rules | SSH access (port 22) + Airflow UI (port 8080) |
| 1× Artifact Registry | Stores Docker images for pipeline components |
| 1× Vertex AI Dataset | Managed dataset for model training |
| 1× Vertex AI Endpoint | Managed endpoint for model serving |
| 4× API Enablements | Compute, Storage, Artifact Registry, Vertex AI APIs |

---

## How This Differs from the Original Lab

The base lab provisions a single VM and one storage bucket with hardcoded values in a single file. This project restructures and extends it significantly:

| Aspect | Original Lab | This Project |
|---|---|---|
| **Structure** | Single `main.tf` | 3 modules: `storage/`, `compute/`, `mlops/` |
| **Configuration** | Hardcoded project ID, region | Parameterized via `variables.tf` + `terraform.tfvars` |
| **Storage** | 1 generic bucket | 3 pipeline-stage buckets with versioning + lifecycle rules |
| **Compute** | Basic `f1-micro` VM | `e2-medium` VM with Docker/Compose startup script |
| **Networking** | None | Firewall rules for SSH and Airflow UI (port 8080) |
| **MLOps** | Not present | Artifact Registry + Vertex AI dataset + serving endpoint |
| **API Management** | Manual | Terraform auto-enables required GCP APIs |
| **Outputs** | None | Surfaces IPs, bucket URLs, Docker repo URL, endpoint IDs |
| **Best Practices** | Minimal | Input validation, `depends_on`, conditional resources, `.gitignore` |

### Why These Changes Matter for MOMENT

The MOMENT project is an end-to-end ML pipeline that processes literary interpretation data:

- **GCS buckets** mirror the DVC-managed data stages — raw uploads from GCS → TFDV-validated data → trained model weights
- **Orchestrator VM** is where Dockerized Airflow DAGs run, coordinating data ingestion, bias detection, and preprocessing
- **Artifact Registry** stores Docker images built for each pipeline component
- **Vertex AI** provides a managed endpoint for serving the trained model without provisioning inference infrastructure manually

---

## Prerequisites

1. GCP account with billing enabled
2. [Terraform CLI](https://developer.hashicorp.com/terraform/tutorials/gcp-get-started/install-cli) ≥ 1.5
3. [Google Cloud CLI](https://cloud.google.com/sdk/docs/install) installed and authenticated
4. Service account with Editor role

### Service Account Setup

```bash
# Create service account
gcloud iam service-accounts create terraform-sa \
  --display-name="Terraform Service Account"

# Grant editor role
gcloud projects add-iam-policy-binding YOUR_PROJECT_ID \
  --member="serviceAccount:terraform-sa@YOUR_PROJECT_ID.iam.gserviceaccount.com" \
  --role="roles/editor"

# Generate key file
gcloud iam service-accounts keys create ~/terraform-key.json \
  --iam-account=terraform-sa@YOUR_PROJECT_ID.iam.gserviceaccount.com

# Set credentials
export GOOGLE_APPLICATION_CREDENTIALS=~/terraform-key.json

# Enable Cloud Resource Manager API (required for Terraform to manage other APIs)
gcloud services enable cloudresourcemanager.googleapis.com --project=YOUR_PROJECT_ID
```

---

## Quick Start

```bash
# 1. Clone the repo
git clone https://github.com/your-username/terraform-mlops-gcp.git
cd terraform-mlops-gcp

# 2. Configure variables
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars — set your project_id and a unique bucket_suffix

# 3. Initialize, plan, and apply
terraform init
terraform plan
terraform apply

# 4. View outputs (IPs, URLs, bucket paths)
terraform output

# 5. Tear down when done (avoid charges!)
terraform destroy
```

---

## File Structure

```
terraform-mlops-gcp/
├── main.tf                     # Root module — enables APIs, wires modules together
├── variables.tf                # All input variables with types, defaults, validation
├── outputs.tf                  # Surfaces key info from all modules
├── terraform.tfvars.example    # Template — copy to terraform.tfvars with your values
├── .gitignore                  # Keeps secrets, state files, and .terraform/ out of git
├── screenshots/                # Proof of deployment
│   ├── 01-init.png
│   ├── 02-plan-create.png
│   ├── 03-plan-modify.png
│   ├── 04-apply-complete.png
│   ├── 05-gcp-buckets.png
│   ├── 06-gcp-vm.png
│   ├── 07-gcp-artifact-registry.png
│   ├── 08-gcp-vertex-ai.png
│   └── 09-terraform-outputs.png
├── modules/
│   ├── storage/                # GCS buckets for the data pipeline
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── compute/                # Orchestrator VM with Docker + Airflow
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── mlops/                  # Artifact Registry + Vertex AI
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
└── README.md
```

---

## Terraform Lifecycle Walkthrough

This project was built incrementally to learn each Terraform concept:

### 1. Init — Download providers
```bash
terraform init
```
Downloads the Google provider plugin and initializes the working directory.

![terraform init](screenshots/01-init.png)

### 2. Plan — Preview changes
```bash
terraform plan
```
Dry run showing what Terraform will create (`+`), modify (`~`), or destroy (`-`).

![terraform plan](screenshots/02-plan-create.png)

### 3. Apply — Create infrastructure
```bash
terraform apply
```
Provisions all resources in GCP. Shows real-time progress and final output values.

![terraform apply](screenshots/04-apply-complete.png)

### 4. Modify — Update in-place
Changed bucket labels and enabled versioning. Terraform detected the diff and updated only what changed — no destroy/recreate.

![terraform plan modify](screenshots/03-plan-modify.png)

### 5. Destroy — Tear down everything
```bash
terraform destroy
```
Removes all Terraform-managed resources from GCP.

---

## GCP Console Verification

### Cloud Storage — 3 pipeline buckets
![GCP Buckets](screenshots/05-gcp-buckets.png)

### Compute Engine — Orchestrator VM
![GCP VM](screenshots/06-gcp-vm.png)

### Artifact Registry — Docker repo
![Artifact Registry](screenshots/07-gcp-artifact-registry.png)

### Vertex AI — Dataset + Endpoint
![Vertex AI](screenshots/08-gcp-vertex-ai.png)

---

## Key Terraform Concepts Demonstrated

| Concept | Where |
|---|---|
| **Provider configuration** | `main.tf` — Google provider with project/region |
| **Resource management** | All module `main.tf` files |
| **Variables & types** | `variables.tf` — string, number, bool with defaults |
| **Outputs** | All `outputs.tf` files — surfacing IPs, URLs, resource IDs |
| **Modules** | `modules/` — reusable, isolated resource groups |
| **`depends_on`** | `main.tf` — APIs must be enabled before resources |
| **Conditional resources** | `modules/mlops/` — Vertex AI gated by `enable_vertex_ai` |
| **Lifecycle rules** | `modules/storage/` — auto-transition to Nearline storage |
| **State management** | `terraform.tfstate` — tracks real infrastructure |
| **Startup scripts** | `modules/compute/` — auto-installs Docker on VM boot |

---

## Cost Warning

- `e2-medium` VM: ~$24/month
- GCS + Artifact Registry: minimal at low usage
- Vertex AI endpoint: costs only when a model is deployed

**Always run `terraform destroy` when done to avoid charges.**

---

## Author

**Heet Pravinchandra** — MS Computer Science, Northeastern University

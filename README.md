
# Terraform Drift Detection & Resolution 🚀

This repository demonstrates how to **detect, scan, and resolve Terraform drift** using [Driftctl](https://github.com/snyk/driftctl).  

Infrastructure drift happens when your cloud resources are **changed outside of Terraform** (e.g., manual console updates, CLI changes, or deletions). Driftctl helps you detect these changes and bring your infrastructure back in sync with Terraform code.

---

## 📌 What is Drift?
Terraform **drift** occurs when:
- A resource is modified manually in the cloud console.
- A resource is deleted outside Terraform.
- A new resource exists in the cloud but not in your Terraform state.

Driftctl scans your infrastructure and compares it with your Terraform state to detect mismatches.

---

## ⚡ Installation

Download and install Driftctl:

```bash
# Download latest release
curl -L https://github.com/snyk/driftctl/releases/latest/download/driftctl_linux_amd64 -o driftctl

# Make executable and move to /usr/local/bin
chmod +x driftctl
sudo mv driftctl /usr/local/bin/

# Verify installation
driftctl version
🔍 Running a Drift Scan
Run a scan against your Terraform state file stored in S3:

bash
Copy code
driftctl scan --from tfstate+s3://my-terraform-backend/global/terraform.tfstate \
  --output json://drift_scan.json
Output formats:
Console → Human-readable drift report.

JSON → Machine-readable report for CI/CD pipelines.

🛠️ Resolving Drift
There are 3 common scenarios:

1.Resource modified manually

Update your Terraform code (.tf file)

Run:

terraform plan
terraform apply


2.Resource deleted outside Terraform

Run:

terraform plan
terraform apply
Terraform will recreate the resource.

3.Resource should exist or not exists

A.Remove it manually from the cloud 

B.should exist

Copy code
Terraform import

✅ Best Practice: Always fix code issues in Terraform code, not in the console.

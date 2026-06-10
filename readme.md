# terraform-floci

A Terraform-based local infrastructure testing setup using Docker and Floci.

---

## 📁 Project Structure

```
terraform-floci/
├── main.tf
├── variables.tf
├── provider.tf
└── outputs.tf
```

---

## 📦 Prerequisites

Make sure you have the following installed:

- Docker
- AWS CLI

---

## 🚀 Workflow

### 1. Start Docker Environment

```bash
docker compose up -d
```

---

### 2. Verify Containers

```bash
docker ps
```

Wait until all containers are in **Up** state.

---

### 3. Initialize Terraform

```bash
terraform init
```

---

### 4. Plan Infrastructure

```bash
terraform plan
```

---

### 5. Apply Infrastructure

```bash
terraform apply --auto-approve
```

---

## 🔐 Key Permissions

### 🪟 Windows (PowerShell)

```powershell
icacls dev-key.pem /inheritance:r
icacls dev-key.pem /grant:r "$($env:USERNAME):(R)"
```

---

### 🐧 Linux / macOS

```bash
chmod 600 dev-key.pem
```

---

## 🔑 SSH Debug Access

```bash
ssh -i dev-key.pem -p 2200 root@127.0.0.1
```

---

## 🐳 Debug Logs

```bash
docker logs floci 2>&1 | grep -i "ec2\|instance\|ssh"
```

---

## 📦 Outputs

After successful deployment:

- Instance ID
- Public IP
- Private key path

---

## ⚠️ Notes

- Do NOT commit `.pem` files to Git
- Ensure Docker containers are running before applying Terraform
- SSH port: `2200`

---

## 📚 Learn more about Floci

- Official Docs: https://floci.io/
- GitHub: https://github.com/floci-io/floci
# Terraform Docker Infrastructure

![Terraform](https://img.shields.io/badge/Terraform-v1.0+-purple?logo=terraform)
![Docker](https://img.shields.io/badge/Docker-v20.0+-blue?logo=docker)
![License](https://img.shields.io/badge/License-MIT-green)

## 📋 Overview

This project demonstrates Infrastructure as Code (IaC) principles using Terraform to provision and manage Docker containers. It provisions an Nginx web server container using declarative configuration.

## 🎯 Project Objectives

- Understand Infrastructure as Code concepts
- Learn Terraform workflow and commands
- Provision Docker containers using Terraform
- Manage infrastructure state
- Practice DevOps best practices

## 🏗️ Architecture

```
Terraform Configuration
        ↓
    Docker Provider
        ↓
    Docker Engine
        ↓
   Nginx Container (Port 8080)
```

## 🚀 Features

- **Declarative Configuration**: Infrastructure defined as code
- **Docker Provider**: Manages Docker resources via Terraform
- **State Management**: Tracks infrastructure state automatically
- **Reproducible**: Easily recreate infrastructure
- **Version Controlled**: Track changes over time

## 📦 Prerequisites

- **Terraform**: v1.0 or higher
- **Docker**: v20.0 or higher
- **Operating System**: Linux (RHEL/Ubuntu/CentOS) or macOS

## 🛠️ Installation

### 1. Install Docker

```bash
# RHEL/CentOS
sudo yum install -y docker-ce docker-ce-cli containerd.io
sudo systemctl start docker
sudo systemctl enable docker
sudo usermod -aG docker $USER

# Ubuntu
sudo apt-get update
sudo apt-get install -y docker.io
sudo systemctl start docker
sudo systemctl enable docker
sudo usermod -aG docker $USER
```

### 2. Install Terraform

```bash
# RHEL/CentOS
sudo yum-config-manager --add-repo https://rpm.releases.hashicorp.com/RHEL/hashicorp.repo
sudo yum install -y terraform

# Ubuntu
wget -O- https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt-get update && sudo apt-get install terraform
```

### 3. Verify Installations

```bash
terraform --version
docker --version
```

## 🚦 Quick Start

### 1. Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/terraform-docker-iac.git
cd terraform-docker-iac
```

### 2. Initialize Terraform

```bash
terraform init
```

### 3. Preview Changes

```bash
terraform plan
```

### 4. Apply Configuration

```bash
terraform apply
```

Type `yes` when prompted.

### 5. Verify Deployment

```bash
# Check running containers
docker ps

# Test the application
curl http://localhost:8080
```

### 6. View Outputs

```bash
terraform output
```

### 7. Destroy Infrastructure

```bash
terraform destroy
```

Type `yes` when prompted.

## 📁 Project Structure

```
terraform-docker-iac/
├── main.tf                 # Main Terraform configuration
├── variables.tf            # Variable definitions (optional)
├── outputs.tf             # Output definitions (optional)
├── .gitignore             # Git ignore rules
├── README.md              # Project documentation
├── docs/
│   ├── architecture.md    # Architecture details
│   └── troubleshooting.md # Common issues and solutions
└── examples/
    ├── multi-container/   # Multi-container setup
    └── with-variables/    # Example with variables
```

## 🔧 Configuration Details

### main.tf

The main configuration file defines:
- **Provider**: Docker provider configuration
- **Resources**: Docker image and container resources
- **Outputs**: Useful information after deployment

### Key Resources

- `docker_image.nginx`: Pulls the Nginx Docker image
- `docker_container.nginx_container`: Creates and runs the container

## 📊 Terraform Commands

| Command | Description |
|---------|-------------|
| `terraform init` | Initialize working directory |
| `terraform plan` | Preview infrastructure changes |
| `terraform apply` | Create/update infrastructure |
| `terraform destroy` | Destroy infrastructure |
| `terraform state list` | List resources in state |
| `terraform output` | Display output values |
| `terraform fmt` | Format configuration files |
| `terraform validate` | Validate configuration |

## 🎓 Learning Outcomes

After completing this project, you will understand:

- ✅ Infrastructure as Code principles
- ✅ Terraform workflow (init, plan, apply, destroy)
- ✅ Provider configuration
- ✅ Resource management
- ✅ State management
- ✅ Output values
- ✅ Best practices for IaC

## 🔍 State Management

Terraform maintains state in `terraform.tfstate`:
- Tracks resource metadata
- Maps configuration to real-world resources
- Enables change detection
- **Important**: Never commit state files to Git (sensitive data)

## 🐛 Troubleshooting

### Port Already in Use
```bash
# Find process using port 8080
sudo netstat -tulpn | grep 8080
# Kill the process or change the port in main.tf
```

### Docker Permission Denied
```bash
sudo usermod -aG docker $USER
newgrp docker
```

### Provider Download Issues
```bash
terraform init -upgrade
```

See [docs/troubleshooting.md](docs/troubleshooting.md) for more solutions.

## 🚀 Next Steps

1. **Customize**: Modify container configurations
2. **Multi-Container**: Deploy multiple containers
3. **Variables**: Use variables for flexibility
4. **Modules**: Create reusable modules
5. **Cloud Providers**: Try AWS, Azure, or GCP

## 📚 Resources

- [Terraform Documentation](https://www.terraform.io/docs)
- [Docker Provider](https://registry.terraform.io/providers/kreuzwerker/docker/latest/docs)
- [Terraform Best Practices](https://www.terraform-best-practices.com/)

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👤 Author

**Your Name**
- GitHub: @Krishnan-S78(https://github.com/Krishnan-S78)

## ⭐ Acknowledgments

- HashiCorp for Terraform
- Docker for containerization
- The DevOps community

---

**Note**: This is an educational project for learning Infrastructure as Code concepts.


### Terraform Apply
```
Apply complete! Resources: 2 added, 0 changed, 0 destroyed.

Outputs:
container_id = "a1b2c3d4e5f6..."
container_name = "terraform-nginx"
container_port = "8080"
```

### Docker Container Running
```bash
$ docker ps
CONTAINER ID   IMAGE          COMMAND                  PORTS
a1b2c3d4e5f6   nginx:latest   "/docker-entrypoint.…"   0.0.0.0:8080->80/tcp
```

---

**Happy Learning! 🎉**

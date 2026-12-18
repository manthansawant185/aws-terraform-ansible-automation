# AWS Infrastructure Automation using Terraform & Ansible

A hands-on DevOps project demonstrating automated AWS infrastructure provisioning using **Terraform** and initial Linux system configuration using **Ansible, Bash, SSH and EC2 User Data**.

The objective of this project is to understand how Infrastructure as Code (IaC) and Configuration Management work together to automate cloud infrastructure instead of configuring every resource and server manually.

## Architecture Overview

The lab consists of:

- 1 Ansible Controller EC2 instance
- 3 Managed EC2 instances
- AWS VPC and Subnet
- Security Group for network access
- SSH-based communication between the controller and managed nodes

### Infrastructure Workflow

```text
                 AWS Cloud
                     |
                    VPC
                     |
                   Subnet
                     |
          Terraform Provisions EC2
                     |
          +----------+----------+
          |                     |
    Ansible Controller      Managed Nodes
          |                 +-----------+
          |                 |  Node 1   |
          |                 +-----------+
          |                 |  Node 2   |
          |                 +-----------+
          |                 |  Node 3   |
          |                 +-----------+
          |
       SSH Access
          |
     Ansible Automation
```

## Technologies Used

| Technology          | Purpose                         |
| ------------------- | ------------------------------- |
| AWS EC2             | Virtual machine provisioning    |
| AWS VPC             | Network isolation               |
| AWS Subnet          | Resource networking             |
| AWS Security Groups | Network traffic control         |
| Terraform           | Infrastructure as Code          |
| Ansible             | Configuration management        |
| Linux               | Operating system administration |
| Bash                | Initial system automation       |
| SSH                 | Secure remote connectivity      |
| Git & GitHub        | Version control                 |

## Project Implementation

### 1. Infrastructure Provisioning with Terraform

Terraform is used to provision the AWS infrastructure.

Implemented tasks:

- Created AWS networking resources.
- Configured subnet and security groups.
- Provisioned four EC2 instances.
- Configured instance parameters such as AMI, instance type and key pair.
- Used Terraform resource references to connect infrastructure components.

### 2. EC2 Initial Configuration using User Data

EC2 User Data is used to automate initial instance configuration during launch.

Implemented tasks:

- Installed required Linux packages.
- Installed Ansible and supporting utilities on the controller.
- Created a dedicated Ansible user.
- Configured initial SSH connectivity.
- Prepared the controller for managing remote nodes.
- Generated Ansible configuration and inventory files.

### 3. SSH Configuration

SSH is used to establish communication between the Ansible controller and managed nodes.

The project explores:

- Linux user management.
- SSH directory and permission configuration.
- SSH key generation and distribution.
- Remote authentication.
- Passwordless SSH connectivity.

### 4. Ansible Configuration

The controller is configured to communicate with managed nodes through Ansible inventory and configuration files.

Key concepts explored:

- Ansible inventory groups.
- Remote user configuration.
- SSH-based host connectivity.
- Privilege escalation using become.
- Ansible ad-hoc commands.

## Ansible Testing

The following commands can be used to validate the inventory and connectivity:

```bash
# Display inventory structure
ansible-inventory --graph

# Test connectivity with managed nodes
ansible all -m ping

# Check managed node connectivity
ansible all -m command -a "hostname"
```

Expected result: Ansible should successfully communicate with the configured managed nodes and return their respective responses.

## Skills Practiced

Through this project, I explored:

- Infrastructure as Code principles.
- Terraform resource dependencies and references.
- AWS EC2 provisioning.
- Linux user and permission management.
- SSH authentication and key distribution.
- Bash scripting and EC2 User Data.
- Ansible inventory and configuration.
- Troubleshooting infrastructure and connectivity issues.

## Future Improvements

Planned improvements include:

- [ ] Move sensitive credentials to a secure secrets-management solution.
- [ ] Improve SSH security and host-key verification.
- [ ] Apply least-privilege IAM and Linux permissions.
- [ ] Separate Terraform configuration into reusable modules.
- [ ] Move User Data scripts into separate template files.
- [ ] Implement Ansible playbooks and roles.
- [ ] Integrate Terraform and Ansible into a CI/CD pipeline.
- [ ] Add monitoring and logging.

## Security Considerations

This is a learning lab and not a production-ready infrastructure blueprint.

Before production use, security improvements are required, including:

- Avoid hardcoded passwords and secrets.
- Disable root SSH login and password authentication where possible.
- Restrict inbound security-group rules to trusted sources.
- Use least-privilege permissions.
- Keep SSH host-key verification enabled.
- Avoid exposing sensitive information through User Data or Git repositories.

## Repository Structure

The Terraform configuration and Ansible-related files are maintained in this repository.

```text
aws-terraform-ansible-automation/
│
├── terraform/
│   ├── ec2.tf
│   ├── network.tf
│   ├── variables.tf
│   └── outputs.tf
│
├── userdata/
│   ├── controller.sh
│   └── node.sh
│
├── ansible/
│   ├── ansible.cfg
│   └── hosts
│
├── screenshots/
│
├── .gitignore
└── README.md
```

_Note: The structure above is a suggested organization. Adjust it to match the actual files in the repository._

## Author

**Manthan Sawant**

GitHub: [manthansawant185](https://github.com/manthansawant185)

---

This project is part of my hands-on learning journey in Cloud Computing, Linux Administration and DevOps.

Suggestions and constructive feedback are always welcome!

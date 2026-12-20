# AWS Linux Server Deployment and Networking

A hands-on AWS infrastructure project demonstrating Linux server administration, cloud networking, Bash-based deployment automation, and Nginx web server configuration.

## Project Overview

This project demonstrates how to provision and configure an Ubuntu Linux server on AWS EC2 and deploy a static website using Nginx.

The infrastructure was configured manually using the AWS Management Console. A Bash script automated the server setup, including package updates, Nginx installation, website deployment, and service configuration.

The deployment was tested locally using Ubuntu on WSL 2 and then successfully deployed and accessed through the public IP of an AWS EC2 instance.

**Note:** The AWS environment was created temporarily for testing and demonstration. All project-specific AWS resources were deleted after verification. The repository contains the implementation, configuration, and deployment evidence; there is no currently hosted live endpoint.

## Technologies Used

| Category | Technologies |
|---|---|
| Cloud | AWS EC2, VPC, Subnets, Internet Gateway, Route Tables, Security Groups |
| Operating System | Ubuntu Server 24.04 LTS |
| Web Server | Nginx |
| Scripting | Bash |
| Networking | IPv4, HTTP, SSH, CIDR |
| Storage | Amazon EBS |
| Tools | Git, GitHub, WSL 2, PowerShell |

## Architecture

The project uses a public-subnet architecture to make the website accessible over the internet.

```mermaid
flowchart TD
    A[User Browser] -->|HTTP - Port 80| B[Internet Gateway]
    B --> C[Public Route Table]
    C --> D[Public Subnet]
    D --> E[Security Group]
    E --> F[Ubuntu EC2 Instance]
    F --> G[Nginx Web Server]
    G --> H["/var/www/cloud-dashboard/index.html"]
    H --> A
```

### AWS Infrastructure Components

1. **VPC:** Created an isolated virtual network with CIDR `10.0.0.0/16`.
2. **Public Subnet:** Created a subnet with CIDR `10.0.0.0/24` in Availability Zone `ap-south-1a`.
3. **Internet Gateway:** Attached an Internet Gateway to provide internet connectivity.
4. **Route Table:** Configured a default route (`0.0.0.0/0`) pointing to the Internet Gateway.
5. **Security Group:** Configured inbound rules:
   - SSH (TCP 22): Restricted to the administrator's public IP.
   - HTTP (TCP 80): Allowed from `0.0.0.0/0`.
6. **EC2 Instance:** Launched an Ubuntu Server 24.04 LTS instance using `t3.micro`.
7. **EBS:** Used an 8 GiB gp3 root volume for the operating system and application files.
8. **Nginx:** Configured Nginx to serve the static dashboard over HTTP.

### Request Flow

When a user visits the website:

1. The browser sends an HTTP request to the EC2 instance's public IPv4 address.
2. The Internet Gateway provides connectivity between the internet and the VPC.
3. The route table directs internet-bound traffic through the Internet Gateway.
4. The Security Group evaluates the inbound HTTP request and allows traffic on port 80.
5. The request reaches the Ubuntu EC2 instance.
6. Nginx processes the request and serves `index.html` from `/var/www/cloud-dashboard/`.

SSH access follows a separate path through TCP port 22 and is restricted to the administrator's IP address.

## Project Structure

```text
aws-linux-server-deployment/
│
├── README.md
├── .gitignore
│
├── website/
│   └── index.html
│
├── scripts/
│   └── server-setup.sh
│
├── nginx/
│   └── nginx.conf
│
└── screenshots/
    ├── website-local.png
    ├── website-nginx-local.png
    ├── aws-website-public.png
    ├── ec2-instance-running.png
    ├── aws-security-group.png
    ├── aws-vpc-network.png
    └── ec2-nginx-running.png
```

## Deployment and Configuration

### 1. Local Testing

The deployment script was first tested using Ubuntu on WSL 2.

Check the Bash script syntax:

```bash
bash -n scripts/server-setup.sh
```

Run the deployment script:

```bash
bash scripts/server-setup.sh
```

### 2. Automated Server Setup

The script `scripts/server-setup.sh` performs the following operations:

- Updates Ubuntu package information.
- Installs Nginx.
- Creates the website directory at `/var/www/cloud-dashboard`.
- Copies the website HTML file into the deployment directory.
- Copies the custom Nginx configuration.
- Enables the custom Nginx site configuration.
- Disables the default Nginx site.
- Validates the Nginx configuration using `nginx -t`.
- Enables and restarts the Nginx service using systemd.

The script uses `set -euo pipefail` to stop execution when errors occur, undefined variables are referenced, or pipeline commands fail.

### 3. AWS EC2 Deployment

After local testing, the project was deployed to an Ubuntu EC2 instance.

The deployment process involved:

1. Creating the VPC and public subnet.
2. Configuring the Internet Gateway and route table.
3. Creating a Security Group with restricted SSH and public HTTP access.
4. Launching an Ubuntu EC2 instance.
5. Establishing a remote connection using SSH and a private key.
6. Cloning the GitHub repository onto the EC2 instance.
7. Running the Bash deployment script.
8. Verifying Nginx and testing public website access.

Clone the repository on an Ubuntu server:

```bash
git clone https://github.com/aditiz11/aws-linux-server-deployment.git
cd aws-linux-server-deployment
```

Run the deployment script:

```bash
bash scripts/server-setup.sh
```

## Verification and Testing

The deployment was verified both locally and on the AWS EC2 instance.

### 1. Check Nginx Service

```bash
sudo systemctl status nginx --no-pager
```

**Expected result:** `Active: active (running)`

### 2. Validate Nginx Configuration

```bash
sudo nginx -t
```

**Result:** Configuration syntax and test successful.

### 3. Test HTTP Response

```bash
curl -I http://localhost
```

**Observed response:**

```text
HTTP/1.1 200 OK
Server: nginx
Content-Type: text/html
```

The response also included the configured security headers:

- `X-Content-Type-Options: nosniff`
- `X-Frame-Options: SAMEORIGIN`
- `Referrer-Policy: strict-origin-when-cross-origin`

### 4. Public Access Verification

The deployed website was successfully accessed through the EC2 instance's public IPv4 address using a web browser.

This verified the complete request path from the public internet through AWS networking and the Security Group to Nginx.

## Screenshots

### Local Website

![Website opened locally](screenshots/website-local.png)

### Website Served Through Local Nginx

![Website served through Nginx](screenshots/website-nginx-local.png)

### AWS EC2 Deployment

![Public website deployed on EC2](screenshots/ec2-nginx-running-website.png)

### EC2 Instance

![EC2 instance running](screenshots/ec2-instance-running.png)

### Security Group Configuration

![AWS Security Group rules](screenshots/aws-security-group.png)

### VPC and Networking Configuration

![AWS VPC networking](screenshots/aws-vpc-network.png)

### Nginx Service Verification

![Nginx service running and HTTP verification](screenshots/ec2-nginx-running.png)

## Security Considerations

- Restricted SSH access to a specific public IPv4 address using a `/32` CIDR.
- Allowed public HTTP access only on port 80.
- Used a separate Security Group to control instance-level network access.
- Kept the EC2 private key outside the Git repository.
- Added private key and environment file patterns to `.gitignore`.
- Disabled Nginx server version tokens.
- Configured basic HTTP security response headers.

**Note:** The project uses HTTP rather than HTTPS. TLS termination and certificate management were outside the scope of this implementation.

## Cost Management and Cleanup

The AWS infrastructure was provisioned temporarily for deployment testing and demonstration.

After capturing the required evidence, the following resources were deleted:

- EC2 instance.
- Project Security Group.
- Custom route table.
- Internet Gateway.
- Public subnet.
- Custom VPC.
- EC2 key pair.
- Associated EBS volumes and any project snapshots.

No project-specific AWS infrastructure is intentionally left running.

## Key Learning Outcomes

- Provisioning and configuring AWS networking resources.
- Understanding VPCs, public subnets, route tables, and Internet Gateways.
- Configuring Security Groups and restricting SSH access.
- Connecting to remote Linux servers using SSH.
- Managing Linux services using systemd.
- Installing and configuring Nginx.
- Automating server configuration and website deployment using Bash.
- Validating web server configurations and HTTP responses.
- Troubleshooting deployment and network connectivity issues.
- Managing AWS resources with cost awareness.

## Future Improvements

- Automate AWS infrastructure provisioning using Terraform.
- Containerize the application using Docker.
- Implement a CI/CD pipeline using GitHub Actions.
- Configure HTTPS using a domain and TLS certificate.

---

**Author:** Aditi Yerra

**GitHub Repository:** https://github.com/aditiz11/aws-linux-server-deployment
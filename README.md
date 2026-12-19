# AWS Linux Server Deployment and Networking

A hands-on cloud infrastructure project demonstrating Linux server administration, automated web server configuration, and AWS networking.

## Project Overview

This project deploys a static infrastructure dashboard on an Ubuntu Linux server using Nginx. A Bash script automates the installation and configuration process.

The deployment is first tested locally using Ubuntu on WSL, then reproduced on an AWS EC2 instance.

## Technologies Used

- **Cloud:** AWS EC2, VPC, Subnets, Internet Gateway, Route Tables, Security Groups
- **Operating System:** Ubuntu Linux
- **Web Server:** Nginx
- **Scripting:** Bash
- **Networking:** HTTP, SSH, IPv4
- **Storage:** Amazon EBS
- **Tools:** Git, GitHub, Windows Subsystem for Linux (WSL)

## Architecture

The planned AWS deployment uses the following flow:

1. An AWS VPC provides network isolation.
2. A public subnet hosts the EC2 instance.
3. An Internet Gateway provides internet connectivity.
4. A route table directs internet-bound traffic through the Internet Gateway.
5. A Security Group permits HTTP traffic on port 80 and restricts SSH access to the administrator's IP address.
6. An Ubuntu EC2 instance runs Nginx and hosts the dashboard.
7. An EBS volume provides persistent block storage for the instance.

[![](https://mermaid.ink/img/pako:eNptk29v2jAQxr_K6V61UmD5M0iIqkoliyKkDVWENdXivXASA9GCjYy9QhHfvYpT2iLIq3ue-91dfJYPWIqKYYiELxrxUq6oVDAfEw4AMOGKSc7Uzc0pur0lvMttdbGUdLOChyzNCT5kKUSN0BXBvx1wBj09Ri20pq-Ct-KMMqOSLCd4GgMJVeyF7i-w2Twn-KiLpi5hJrRiMKdFwy64NMkJpqzUslZ7SKTQG8OcUx-_13VMdcGZ-hzQ6Yve7RdHbk4wjlyY8K2ivGR3hfx2_7vQXGn4WXO9u143bpcVj1OYCaHgSTR6za6S02Qyfc4JTpc130HGCkiZ_M_kVTiLxzlBs3-Y8IWkWyV1qbRk8INuV4WgsrooZLz6ND6ECc6vH-56vfv2ht7tJOuc2bwzZnNo5dcldok0MYk4cjvdnrvX630xItcQ5rCdZUJjZvGYcLRwKesKQyU1s3DN5Jq2Eg8tTlCtWLvAEAhWVP4jSPgRLdxQ_keI9alMCr1cYbigzZaZJIYH3GHoeoO-890djQbDoRsMRyML9xgOvf7Qdxw_8H3bH_m2d7Tw1XSz-4FjewPPCZzAs72BHVjIqloJ-at7ReYxHd8AdI7xDQ?type=png)](https://mermaid.live/edit?utm_source=chatgpt.com#pako:eNptk2FvmzAQhv_K6T61EsmAhhRQVakwhCJtURWyMg3vgwEnQSN25Nhr0ij_fcIsbaOET_e-99wdPssHrETNMETCF614rVZUKphHhAMATLhikjN1c3OKbm8J73NbXS4l3azgKc8Kgk95BnErdE3wdw-cQS_PcQet6ZvgnTijzKg0LwiexkBKFXul-wtsNi8IPuuybSqYCa0YzGnZsgsuSwuCGau0bNQeUin0xjDn1Pvv9R0zXXKmPgb0-qJ39yWxWxBMYhcmfKsor9hDKb88_ig1Vxq-NVzvrtdF3bKSKIOZEApeRKvX7Co5TSfTnwXB6bLhO8hZCRmTf5m8CudJVBA0-4cJX0i6VVJXSksGX-l2VQoq64tCxusP412Y4Pz64WEweOxu6L-d5r0zm_fGbA6d_LzEPpGlJpHEbq-7cw8Gg09G7BrCHLa3TGjMPIkIRwuXsqkxVFIzC9dMrmkn8dDhBNWKdQsMgWBN5R-ChB_Rwg3lv4RYn8qk0MsVhgvabplJYnjAHYbu3Xjo-F4Q2L7t-4F371q4x9AfD0ee44wDf2TfOe7RwjfTzB7ee_bIdz0vcO2RYztjC1ndKCG_94_IvKXjP4Vm8M4)


## Project Structure

```text
aws-linux-server-deployment/
├── README.md
├── .gitignore
├── website/
│   └── index.html
├── scripts/
│   └── server-setup.sh
├── nginx/
│   └── nginx.conf
└── screenshots/
    ├── website-local.png
    └── website-nginx-local.png
```

## Local Deployment

The deployment was tested using Ubuntu on WSL 2.

### Run the setup script

```bash
bash scripts/server-setup.sh
```

The script performs the following tasks:

- Updates Ubuntu package information.
- Installs Nginx.
- Creates the website directory.
- Copies the dashboard HTML file.
- Configures the Nginx virtual host.
- Validates the Nginx configuration.
- Enables and starts the Nginx service.

### Verification

Check Nginx service status:

```bash
sudo systemctl status nginx
```

Test the HTTP response:

```bash
curl -I http://localhost
```

**Local test result:** HTTP 200 OK.

The response also includes the configured security headers:
- X-Content-Type-Options
- X-Frame-Options
- Referrer-Policy

## Screenshots

### Dashboard opened locally

![Local dashboard](screenshots/website-local.png)

### Dashboard served through Nginx

![Nginx deployment](screenshots/website-nginx-local.png)

## AWS Deployment Status

The local deployment and configuration tests are complete.

The AWS EC2 deployment, networking configuration, and remote access validation will be documented after implementation.

## Cost and Cleanup

AWS resources will be created only for testing and demonstration. Resources will be deleted after the deployment screenshots and verification evidence have been captured.

No continuously running AWS infrastructure is intended to be maintained.

## Learning Outcomes

- Linux command-line administration.
- Bash scripting and deployment automation.
- Nginx installation and configuration.
- Linux service management using systemd.
- HTTP response and security-header validation.
- AWS VPC networking and EC2 deployment concepts.

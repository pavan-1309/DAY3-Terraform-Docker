# DAY3-Terraform-Docker
Terraform Project – Provision a local Docker container using Terraform

This project provisions a Docker container using Terraform and stores the Terraform state file remotely on AWS S3. It uses DynamoDB to implement state locking and prevent concurrent operations.

"I have added images to the images/ folder. Please open the folder to view them."

**Project Components**

Terraform
---------
Used as the Infrastructure as Code tool to define and manage infrastructure.

Docker Provider
---------------  
Deploys a container on the local Docker engine using kreuzwerker/docker provider.

AWS S3 (State Storage)  
----------------------
Stores the `terraform.tfstate` file securely and remotely, enabling collaboration and reliability.

AWS DynamoDB (State Locking)
----------------------------
Prevents concurrent Terraform operations by locking state during apply/destroy actions.


**Steps**
---------

1) Initialize
   terraform init
   Downloads the Docker provider and sets up remote backend
2) Plan
   Checks and displays the execution plan
   terraform plan
3) Apply
   Provisions the Docker container
   terraform apply
4) Destroy
   Demoves the provisioned infrastructure
   terraform destroy

Accessing the Container
-----------------------

Once provisioned, the container runs an Nginx server: http://localhost:8080


**Tools**

Terraform – For defining and managing infrastructure  
Docker – For container runtime  
AWS S3 – For state file storage  
AWS DynamoDB – For state locking and consistency


**Future Improvements and Extensions**

- Integrate CI/CD using Jenkins or GitHub Actions  
- Add more complex Docker setups (e.g., multi-container)  
- Deploy infrastructure to cloud (e.g., ECS, EKS)  
- Use Terraform Cloud or CloudFormation for advanced state management
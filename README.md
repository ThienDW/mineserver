# Hello and welcome to your first minecraft server! Our goal here is to build the infrastructure for getting your server launched. 

# To start, make sure you have the following installed:

Git
Terraform
Ansible
AWS

You will also need the following credentials:
AWS Access Key ID
AWS Secret Access Key

Our Pipeline:

1. Create an ec2 instance with Terraform
2. Use a deployment script to orchestrate everything
3. With Ansible, install Java and configure the server

---

Commands:


Configure the repository:
git clone <your-repo-url>
cd minecraft server

Enter your credentials:
aws configure

Deploy the server:

bash scripts/deploy.sh

Then, connect from the Minecraft client via multiplayer->direct connection/add server-> enter the ip address listed by the console.

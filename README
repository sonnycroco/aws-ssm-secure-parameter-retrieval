## AWS SSM Secure Parameter Retrieval 

This was my first AWS project. 
The goal is to store sensitive config values (in this case password) securely in AWS, and retrieve them from an EC2 server without hardcoding anything.

## Architecture Overview

EC2 Instance
  └── IAM Role (EC2-SSM-Parameter-Access-Role)
        └── SSM Parameter Store
              ├── /app/environment     (String)
              ├── /app/db/username     (String)
              └── /app/db/password     (SecureString → decrypted by KMS)
                        └── Output logged to /home/ec2-user/app_config.log

1. The EC2 instance has an IAM Role attached to it
2. That role gives it permission to access the SSM Parameter Store
3. A bash script runs on the EC2 and fetches the parameters
4. The password is stored as a SecureString, encrypted by AWS KMS
5. The script automatically decrypts the password and saves everything to a log file.

## Resources Created

Built 3 Parameters in SSM Parameter Store

| Name | Type | Value |
|`/app/environment` | String | `production` |
|`/app/db/username` | String | `admin` |
|`/app/db/password` | SecureString | `SuperSecret123!` |

## IAM Role with Least Privilege
Only gives access to parameters under `/app/*`.

## Bash Script
Retrieves all 3 parameters and logs them to a file.

## No SSH, No Open Ports
Connected to the EC2 using SSM Session Manager — no key pairs.

## Technologies Used

AWS EC2 | Runs the bash script. 
AWS IAM | Role-based access, no credentials stored. 
AWS SSM Parameter Store | Centralized secure configuration storage. 
AWS KMS | Handles encryption and decryption of sensitive parameters.
AWS Session Manager | Secure access — no SSH, no open ports.
Each layer is designed to control access and protect sensitive systems.


1. Customer Access or public user
A customer visits the website
Custoemr -> Web Tier
- The customer accesses the application through a browser
- Requests are sent to the web server (Nginx)
- The web tier is the only layer exposed to the public internet


2. Web Processing
The web server haldes incoming requests
Web tier -> App tier
- Nginx forwards requests to the backend application
- The web tier does not process business logic itself

3. Application Logic
The applicaition processes requests
App tier -> Database tier
- The application retrieves or stores data in the database
- Only the application tier can communicate with the database


4. Database Access
The database stores sensitive information
App tier -> Database tier
- The database is never exposed to the internet
- Access is strictly limited to the application tier

5. Admin Access
System administrators manage the infrastructure
My IP -> Bastion host -> Internal tiers
- Administrators connect via SSH to the bastion host
- From the bastion, they can access web/app/database tiers
- Direct access to internal tiers from the internet is blocked

6. Blocked / Restricted Access
The system prevents unauthorized actions
- Customers cannot SSH into servers 
- Customers cannot access the application or database directly 
- Web tier cannot access the database directly 


This architecture ensures:

- Customers can only access the web interface
- Internal services communicate only when necessary
- Sensitive systems are hidden from public access
- Administrative access is tightly controlled via a bastion host

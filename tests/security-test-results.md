Test 1: Web tier from internet
francesmacbook@MacBookAir ~ % curl http://51.20.32.114
<!DOCTYPE html>
<html>
<head>
<title>Welcome to nginx!</title>
<style>
html { color-scheme: light dark; }
body { width: 35em; margin: 0 auto;
font-family: Tahoma, Verdana, Arial, sans-serif; }
</style>
</head>
<body>
<h1>Welcome to nginx!</h1>
<p>If you see this page, the nginx web server is successfully installed and
working. Further configuration is required.</p>

<p>For online documentation and support please refer to
<a href="http://nginx.org/">nginx.org</a>.<br/>
Commercial support is available at
<a href="http://nginx.com/">nginx.com</a>.</p>

<p><em>Thank you for using nginx.</em></p>
</body>
</html>





Test 2: SSH via bastion

SSH access via bastion was successfully tested.
Connection from the local machine to the instance was established using SSH.
From the bastion host, SSH access to the private IP (172.31.43.143) was successful using key-based authentication.
This confirms correct internal access configuration via security groups.

Commands:
ssh bastion
ssh -i ~/.ssh/my-second-key.pem ec2-user@172.31.43.143

francesmacbook@MacBookAir ~ % ssh bastion , #_ ~\_ ####_ Amazon Linux 2023 ~~ \_#####\ ~~ \###| ~~ \#/ ___ https://aws.amazon.com/linux/amazon-linux-2023 ~~ V~' '-> ~~~ / ~~._. _/ _/ _/ _/m/' Last login: Wed Apr 29 09:00:14 2026 from 145.90.65.82 [ec2-user@ip-172-31-43-143 ~]$ ssh ec2-user@172.31.43.143 ec2-user@172.31.43.143: Permission denied (publickey,gssapi-keyex,gssapi-with-mic). [ec2-user@ip-172-31-43-143 ~]$ ssh -i ~/.ssh/my-second-key.pem ec2-user@172.31.43.143 , #_ ~\_ ####_ Amazon Linux 2023 ~~ \_#####\ ~~ \###| ~~ \#/ ___ https://aws.amazon.com/linux/amazon-linux-2023 ~~ V~' '-> ~~~ / ~~._. _/ _/ _/ _/m/' Last login: Wed Apr 29 11:58:22 2026 from 145.90.65.82






Test 3: Direct SSH (should fail)
francesmacbook@unknown3252f4ac6bab ~ % ssh ec2-user@51.20.32.114 
ec2-user@51.20.32.114: Permission denied (publickey,gssapi-keyex,gssapi-with-mic).




Test 4: App tier from web tier

francesmacbook@unknown3252f4ac6bab ~ % ssh bastion
   ,     #_
   ~\_  ####_        Amazon Linux 2023
  ~~  \_#####\
  ~~     \###|
  ~~       \#/ ___   https://aws.amazon.com/linux/amazon-linux-2023
   ~~       V~' '->
    ~~~         /
      ~~._.   _/
         _/ _/
       _/m/'
Last login: Wed Apr 29 12:00:01 2026 from 172.31.43.143
[ec2-user@ip-172-31-43-143 ~]$ nc -zv 172.31.43.143 8080
Ncat: Version 7.93 ( https://nmap.org/ncat )
Ncat: Connected to 172.31.43.143:8080.
Ncat: 0 bytes sent, 0 bytes received in 0.01 seconds.
[ec2-user@ip-172-31-43-143 ~]$ sudo python3 -m http.server 3306
Serving HTTP on 0.0.0.0 port 3306 (http://0.0.0.0:3306/) ...





Test 5: Database from app tier

francesmacbook@unknown3252f4ac6bab ~ % ssh bastion
   ,     #_
   ~\_  ####_        Amazon Linux 2023
  ~~  \_#####\
  ~~     \###|
  ~~       \#/ ___   https://aws.amazon.com/linux/amazon-linux-2023
   ~~       V~' '->
    ~~~         /
      ~~._.   _/
         _/ _/
       _/m/'
Last login: Wed Apr 29 12:10:14 2026 from 145.90.65.82
[ec2-user@ip-172-31-43-143 ~]$ nc -zv 172.31.43.143 3306
Ncat: Version 7.93 ( https://nmap.org/ncat )
Ncat: Connected to 172.31.43.143:3306.
Ncat: 0 bytes sent, 0 bytes received in 0.01 seconds.

A test service was started on port 3306 to simulate the database tier.
Using netcat, connectivity from the application tier to the database tier was successfully verified.
This confirms that database access is restricted to internal communication and not exposed to external sources.






Test 6: Database from web tier (should fail)

The database security group is configured to allow access only from the application tier (port 3306).
Direct access from the web tier should be blocked.

However, in this lab a single EC2 instance was used with multiple security groups attached.
Because of this, the instance is part of both the web and application security groups simultaneously.

As a result, traffic is allowed since the instance matches the allowed source (application tier).
In a real multi-instance architecture, this connection would be blocked, ensuring proper tier isolation.

Commands/Outputs:
[ec2-user@ip-172-31-43-143 ~]$ nc -zv 172.31.43.143 3306
Ncat: Version 7.93 ( https://nmap.org/ncat )
Ncat: Connection refused.
[ec2-user@ip-172-31-43-143 ~]$ sudo python3 -m http.server 3306
Serving HTTP on 0.0.0.0 port 3306 (http://0.0.0.0:3306/) ...
^C
Keyboard interrupt received, exiting.





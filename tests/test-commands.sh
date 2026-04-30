Test 1: Web tier from internet

# Should work
curl http://WEB_INSTANCE_PUBLIC_IP


Test 2: SSH via bastion

# Should work
ssh bastion-instance
ssh web-instance-private-ip  # From bastion


Test 3: Direct SSH (should fail)

# Should timeout/refuse
ssh web-instance-public-ip  # From your computer (not bastion)


Test 4: App tier from web tier

# SSH to web instance
ssh web-instance
 
# Test connection to app tier on port 8080
nc -zv app-instance 8080  # Should work


Test 5: Database from app tier

# SSH to app instance
ssh app-instance
 
# Test connection to database on port 3306
nc -zv db-instance 3306  # Should work


Test 6: Database from web tier (should fail)

# SSH to web instance
ssh web-instance
 
# Try to reach database directly
nc -zv db-instance 3306  # Should timeout (not allowed)

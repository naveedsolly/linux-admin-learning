**Linux Permissions & User Management Setup**  
I created a practical scenario to demonstrate Linux file permissions, user management, and group-based access control.  
**Setup:**  
First, I created three users:  
sudo useradd dev1, sudo useradd dev2, sudo useradd designer1  
Then, I created two groups:  
sudo groupadd developers, sudo groupadd designers  
I assigned users to groups:  
sudo usermod -aG developers dev1, sudo usermod -aG developers dev2, sudo usermod -aG designers designer1  
**Scenario:**  
dev1 is the owner of a website project. He created three directories: backend, frontend, and docs.  
He wanted:  
- developers group (dev1 & dev2) to read and write in backend and frontend  
- designers group (designer1) to only read docs  
- designers to have no access to backend  
**Implementation:**  
First, he changed ownership of all directories to himself and the developers group:  
sudo chown -R dev1:developers /home/projects/website/backend  
sudo chown -R dev1:developers /home/projects/website/frontend  
sudo chown -R dev1:developers /home/projects/website/docs  
Then, he set permissions. For backend and frontend (developers only):  
sudo chmod 770 /home/projects/website/backend  
sudo chmod 770 /home/projects/website/frontend  
770 means: user can read/write/execute, group can read/write/execute, others cannot access.  
For docs (developers can read/write, designers can read):  
sudo chmod 664 /home/projects/website/docs  
664 means: user can read/write, group can read/write, others can read only.  
**How to verify it works:**  
groups dev2                    # Shows: dev2 : developers  
ls -l /home/projects/website/  # Shows permissions  
**Contact:** [naveedsolly@gmail.com](mailto:naveedsolly@gmail.com "mailto:naveedsolly@gmail.com") or Discord: mredstone_31  
   

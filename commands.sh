# These commands are ran inside home directory initially
sudo useradd dev1
sudo useradd dev2
sudo useradd designer1
sudo groupadd developers
sudo groupadd designers
sudo usermod -aG developers dev1
sudo usermod -aG developers dev2
sudo usermod -aG designers designer1
mkdir -p projects/website/backend
mkdir -p projects/website/frontend
mkdir -p projects/website/docs
cd projects/website
sudo chown -R dev1:developers backend/
sudo chown -R dev1:developers frontend/
sudo chown -R dev1:developers docs/
sudo chmod -R 770 backend/
sudo chmod -R 770 frontend/
sudo chmod -R 774 docs/
# Expected Results
drwxrwx--- 2 dev1 developers XXXX X  X X backend
drwxrwxr-- 2 dev1 developers XXXX X  X X docs
drwxrwx--- 2 dev1 developers XXXX X  X X frontend


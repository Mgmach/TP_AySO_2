git clone https://github.com/upszot/UTN-FRA_SO_Examenes.git
./UTN-FRA_SO_Examenes/202406/script_Precondicion.sh
source ~/.bashrc
sudo apt update
sudo apt install wget gpg
UBUNTU_CODENAME=jammy
wget -O- "https://keyserver.ubuntu.com/pks/lookup?fingerprint=on&op=get&search=0x6125E2A8C77F2818FB7BD15B93C4A3FD7BB9C367" | sudo gpg --dearmour -o /usr/share/keyrings/ansible-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/ansible-archive-keyring.gpg] http://ppa.launchpad.net/ansible/ansible/ubuntu $UBUNTU_CODENAME main" | sudo tee /etc/apt/sources.list.d/ansible.list
sudo apt update && sudo apt install ansible
ansible --version
sudo apt install git
sudo apt install -y ca-certificates curl gnupg
sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg |   sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
sudo chmod a+r /etc/apt/keyrings/docker.gpg
sudo install -m 0755 -d /etc/apt/keyrings
echo   "deb [arch=$(dpkg --print-architecture) \
  signed-by=/etc/apt/keyrings/docker.gpg] \
  https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "$VERSION_CODENAME") stable" |   sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt update
sudo apt install -y docker-ce docker-ce-cli containerd.io   docker-buildx-plugin docker-compose-plugin
sudo usermod -aG docker Mach
docker --version
sudo systemctl status docker
lsblk
sudo fdisk -l
sudo pvcreate /dev/sdb /dev/sdc
pvs
sudo vgcreate vg_datos /dev/sdb
sudo vgcreate vg_temp /dev/sdc
vgs
sudo lvcreate -L 5MB   -n lv_docker    vg_datos
sudo lvcreate -L 1.5GB -n lv_workareas vg_datos
sudo lvcreate -L 512MB -n lv_swap      vg_temp
lvs
sudo lvs
sudo mkfs.ext4 /dev/vg_datos/lv_docker
sudo mkfs.ext4 /dev/vg_datos/lv_workareas
sudo mkswap    /dev/vg_temp/lv_swap
sudo mkdir -p /var/lib/docker
sudo mkdir -p /work
sudo mount /dev/vg_datos/lv_docker    /var/lib/docker
sudo mount /dev/vg_datos/lv_workareas /work
sudo mkfs.ext4 /dev/mapper/vg_datos-lv_workareas
sudo lvcreate -L 1.5G -n lv_workareas vg_datos
sudo mkfs.ext4 /dev/mapper/vg_datos-lv_workareas
sudo lvcreate -L 1.5G -n lv_workareas vg_datos
sudo fdisk -l
lsblk
sudo pvcreate /dev/sdb /dev/sdc
-ff
sudo pvs
sudo vgs
sudo lvs
df -h
swapon --show
sudo lvcreate -L 1.5G -n lv_workareas vg_datos
sudo pvcreate /dev/sdd
sudo vgextend vg_datos /dev/sdd
sudo vgs
sudo lvcreate -L 1.5G -n lv_workareas vg_datos
sudo mkfs.ext4 /dev/vg_datos/lv_workareas
sudo mkdir -p /work
sudo mount /dev/vg_datos/lv_workareas /work
sudo mkswap /dev/vg_temp/lv_swap
sudo swapon /dev/vg_temp/lv_swap
df -h
swapon --show
echo '/dev/vg_datos/lv_workareas /work ext4 defaults 0 2' | sudo tee -a /etc/fstab
echo '/dev/vg_temp/lv_swap none swap sw 0 0' | sudo tee -a /etc/fstab
tail -5 /etc/fstab
mkdir -p ~/RTA_Examen_$(date +%Y%m%d)
cat > ~/RTA_Examen_$(date +%Y%m%d)/Punto_A.sh << 'EOF'
sudo pvcreate /dev/sdd
sudo vgextend vg_datos /dev/sdd
sudo lvcreate -L 1.5G -n lv_workareas vg_datos
sudo mkfs.ext4 /dev/vg_datos/lv_workareas
sudo mkdir -p /work
sudo mount /dev/vg_datos/lv_workareas /work
sudo mkswap /dev/vg_temp/lv_swap
sudo swapon /dev/vg_temp/lv_swap

echo '/dev/vg_datos/lv_workareas /work ext4 defaults 0 2' | sudo tee -a /etc/fstab

echo '/dev/vg_temp/lv_swap none swap sw 0 0' | sudo tee -a /etc/fstab

EOF

cat ~/UTN-FRA_SO_Examenes/202406/bash_script/Lista_Usuarios.txt
sudo nano /usr/local/bin/MachAltaUser-Groups.sh
sudo chmod +x /usr/local/bin/MachAltaUser-Groups.sh
sudo /usr/local/bin/MachAltaUser-Groups.sh vagrant ~/UTN-FRA_SO_Examenes/202406/bash_script/Lista_Usuarios.txt
cp /usr/local/bin/MachAltaUser-Groups.sh ~/RTA_Examen_$(date +%Y%m%d)/
cat > ~/RTA_Examen_$(date +%Y%m%d)/Punto_B.sh << 'EOF'
#!/bin/bash
sudo /usr/local/bin/MachAltaUser-Groups.sh vagrant ~/UTN-FRA_SO_Examenes/202406/bash_script/Lista_Usuarios.txt
EOF

ls ~/UTN-FRA_SO_Examenes/202406/docker/
cat ~/UTN-FRA_SO_Examenes/202406/docker/index.html
nano ~/UTN-FRA_SO_Examenes/202406/docker/index.html
cd ~/UTN-FRA_SO_Examenes/202406/docker/
docker build -t web1-Mach .
docker build -t web1-mach .
sudo systemctl restart docker
sudo systemctl status docker
docker build -t web1-mach .
ls -la ~/UTN-FRA_SO_Examenes/202406/docker/
cat > ~/UTN-FRA_SO_Examenes/202406/docker/Dockerfile << 'EOF'
FROM nginx
COPY index.html /usr/share/nginx/html/index.html
EOF

docker build -t web1-mach .
docker login
newgrp docker
sudo su - Mach
history
docker login
docker tag web1-mach Mgmach_DOCKERHUB/web1-mach
docker tag web1-mach mgmach_DOCKERHUB/web1-mach
docker tag web1-mach TU_USUARIO_DOCKERHUB/web1-mach
cd ~/UTN-FRA_SO_Examenes/202406/docker/
docker tag web1-mach mgmach/web1-mach
docker push mgmach/web1-mach
cat > ~/UTN-FRA_SO_Examenes/202406/docker/run.sh << 'EOF'
#!/bin/bash
docker run -d -p 8080:80 mgmach/web1-mach
EOF

chmod +x ~/UTN-FRA_SO_Examenes/202406/docker/run.sh
cat > ~/RTA_Examen_$(date +%Y%m%d)/Punto_C.sh << 'EOF'
#!/bin/bash
cd ~/UTN-FRA_SO_Examenes/202406/docker/
docker build -t web1-mach .
docker tag web1-mach mgmach/web1-mach
docker push mgmach/web1-mach
docker run -d -p 8080:80 mgmach/web1-mach
EOF

curl http://localhost:8080
~/UTN-FRA_SO_Examenes/202406/docker/run.sh
curl http://localhost:8080
ls ~/UTN-FRA_SO_Examenes/202406/ansible/[200~ls ~/UTN-FRA_SO_Examenes/202406/ansible/
ls ~/UTN-FRA_SO_Examenes/202406/ansible/roles/
su - Mach
ls ~/UTN-FRA_SO_Examenes/202406/ansible/
ls ~/UTN-FRA_SO_Examenes/202406/ansible/roles/
cat ~/UTN-FRA_SO_Examenes/202406/ansible/playbook.yml
ls ~/UTN-FRA_SO_Examenes/202406/ansible/roles/2do_parcial/
cat ~/UTN-FRA_SO_Examenes/202406/ansible/roles/2do_parcial/tasks/main.yml
mkdir -p ~/UTN-FRA_SO_Examenes/202406/ansible/roles/2do_parcial/templates
cat > ~/UTN-FRA_SO_Examenes/202406/ansible/roles/2do_parcial/templates/datos_alumno.j2 << 'EOF'
Nombre: Matias Apellido: Mach
Division: 115
EOF

cat > ~/UTN-FRA_SO_Examenes/202406/ansible/roles/2do_parcial/templates/datos_equipo.j2 << 'EOF'
IP: {{ ansible_default_ipv4.address }}
Distribución: {{ ansible_distribution }}
Cantidad de Cores: {{ ansible_processor_vcpus }}
EOF

nano ~/UTN-FRA_SO_Examenes/202406/ansible/roles/2do_parcial/tasks/main.yml
cd ~/UTN-FRA_SO_Examenes/202406/ansible/
ansible-playbook playbook.yml
cat ~/UTN-FRA_SO_Examenes/202406/ansible/inventory
cat ~/UTN-FRA_SO_Examenes/202406/ansible/ansible.cfg
ls ~/UTN-FRA_SO_Examenes/202406/ansible/inventory/
cat ~/UTN-FRA_SO_Examenes/202406/ansible/inventory/hosts
nano ~/UTN-FRA_SO_Examenes/202406/ansible/ansible.cfg
ansible-playbook playbook.yml
ansible-playbook -i inventory/ playbook.yml
nano ~/UTN-FRA_SO_Examenes/202406/ansible/roles/2do_parcial/tasks/main.yml
ansible-playbook -i inventory/ playbook.yml
nano ~/UTN-FRA_SO_Examenes/202406/ansible/inventory/hosts
ansible-playbook -i inventory/ playbook.yml --ask-become-pass
cat > ~/RTA_Examen_$(date +%Y%m%d)/Punto_D.sh << 'EOF'
#!/bin/bash
cd ~/UTN-FRA_SO_Examenes/202406/ansible/
ansible-playbook -i inventory/ playbook.yml --ask-become-pass
EOF

cd ~/UTNFRA_SO_2do_TP_Mach
cd
mkdir ~/UTNFRA_SO_2do_TP_Mach
cd ~/UTNFRA_SO_2do_TP_Mach
git init
cp -r ~/UTN-FRA_SO_Examenes/202406/ .
cp -r ~/RTA_Examen_$(date +%Y%m%d)/ .
history -a

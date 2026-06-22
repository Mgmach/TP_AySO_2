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


sudo apt-get update
sudo apt install build-essential libncurses-dev bison flex libssl-dev libelf-dev fakeroot dwarves -y

mkdir -p ../../install-dependencies
cd ../../install-dependencies

wget https://ftp.gnu.org/gnu/binutils/binutils-2.35.tar.gz
tar -xvzf binutils-2.35.tar.gz
cd binutils-2.35/
./configure
make -j$(nproc)
sudo make install

cd ../../CCZNS/linux

cp -v /boot/config-$(uname -r) .config
make localmodconfig -j$(nproc)
scripts/config --disable SYSTEM_TRUSTED_KEYS
scripts/config --disable SYSTEM_REVOCATION_KEYS
scripts/config --set-str CONFIG_SYSTEM_TRUSTED_KEYS ""
scripts/config --set-str CONFIG_SYSTEM_REVOCATION_KEYS ""
scripts/config --disable CONFIG_DEBUG_INFO_BTF

make -j$(nproc) 2>&1 | tee log.txt
sudo make modules_install
sudo make headers_install
sudo make install

sudo sed -i "s|^GRUB_DEFAULT=.*|GRUB_DEFAULT=\"Advanced options for Ubuntu>Ubuntu, with Linux 5.10.9\"|" /etc/default/grub
sudo sed -i "s/#\$nrconf{kernelhints} = -1;/\$nrconf{kernelhints} = -1;/g" /etc/needrestart/needrestart.conf
sudo update-grub
sudo reboot

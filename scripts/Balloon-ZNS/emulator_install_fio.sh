sudo apt-get update
sudo apt-get install m4 autoconf automake libtool pkg-config build-essential libzbd-dev cmake libzstd-dev libbz2-dev liblz4-dev libssl-dev libsnappy-dev zlib1g-dev libgflags-dev txt2man -y

#sudo apt-get -y install ./fio
cd ../../Balloon-ZNS

git clone https://github.com/xnvme/xnvme.git
cd xnvme
sudo ./toolbox/pkgs/debian-bookworm.sh
meson setup builddir
meson compile -C builddir
sudo meson install -C builddir

cd ..

git clone https://github.com/axboe/fio
cd fio
git checkout 813445e

./configure
make -j$(nproc)
sudo make install

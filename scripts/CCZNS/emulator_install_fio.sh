sudo apt-get update
sudo apt-get install m4 autoconf automake libtool pkg-config build-essential libzbd-dev cmake libzstd-dev libbz2-dev liblz4-dev libssl-dev libsnappy-dev zlib1g-dev libgflags-dev txt2man -y


cd ../../CCZNS

git clone https://github.com/xnvme/xnvme.git
cd xnvme
sudo ./toolbox/pkgs/debian-bookworm.sh
meson setup builddir
meson compile -C builddir
sudo meson install -C builddir

cd ..
cd fio

./configure
make -j$(nproc)
sudo make install

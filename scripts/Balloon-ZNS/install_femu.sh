sudo apt-get update

cd ../../Balloon-ZNS/FEMU
mkdir build-femu
cd build-femu

cp ../femu-scripts/femu-copy-scripts.sh .
./femu-copy-scripts.sh
sudo ./pkgdep.sh
sudo apt-get install pip libzstd-dev -y

./femu-compile.sh

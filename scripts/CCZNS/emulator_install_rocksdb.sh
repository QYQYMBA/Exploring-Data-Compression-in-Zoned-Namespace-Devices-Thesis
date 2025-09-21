sudo apt-get update
sudo apt-get install m4 autoconf automake libtool pkg-config build-essential libzbd-dev cmake libzstd-dev libbz2-dev liblz4-dev libssl-dev libsnappy-dev zlib1g-dev libgflags-dev -y

cd ../../CCZNS

git clone https://github.com/westerndigitalcorporation/libzbd
cd libzbd
git checkout d7cf16b

sh ./autogen.sh
./configure
make -j$(nproc)
sudo make install

cd ..

cd rocksdb
cp -r ../zenfs plugin/
cd plugin/zenfs
echo -e "#pragma once\n #define ZENFS_VERSION \"v2.1.0\"" > fs/version.h
echo -e "exit 0" > generate-version.sh

cd ../../
export DEBUG_LEVEL=0
export ROCKSDB_PLUGINS=zenfs
sudo make -j$(nproc) db_bench static_lib install ROCKSDB_PLUGINS=zenfs DEBUG_LEVEL=0

cd plugin/zenfs/util
make

cd ../../../..

cp ../shared/YCSB-cpp . -r
cd YCSB-cpp
git clone https://github.com/HdrHistogram/HdrHistogram_c
cd HdrHistogram_c
git checkout 652d51b
cd ..

make -j$(nproc) EXTRA_LDFLAGS="-L ../rocksdb -ldl -lz -lsnappy -lzstd -lbz2 -llz4 -lssl -lcrypto -lgflags -u zenfs_filesystem_reg -lzbd" EXTRA_CXXFLAGS="-I ../rocksdb/include" BIND_ROCKSDB=1

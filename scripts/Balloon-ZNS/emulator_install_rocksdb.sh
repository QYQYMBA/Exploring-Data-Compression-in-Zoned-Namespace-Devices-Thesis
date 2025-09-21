sudo apt-get update
sudo apt-get install m4 autoconf automake libtool pkg-config build-essential libzbd-dev cmake libzstd-dev libbz2-dev liblz4-dev libssl-dev libsnappy-dev zlib1g-dev libgflags-dev -y

cd ../../Balloon-ZNS

git clone https://github.com/westerndigitalcorporation/libzbd
cd libzbd
git checkout d7cf16b

sh ./autogen.sh
./configure
make -j$(nproc)
sudo make install

cd ..

git clone https://github.com/facebook/rocksdb
cd rocksdb
git checkout c4228abdc

cd plugin/
git clone https://github.com/westerndigitalcorporation/zenfs
cd zenfs
git checkout 252628c05ecc983dd502424e4d61948756289754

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

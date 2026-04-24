# compiler
本项目主要参考北京大学编译实践在线文档
https://pku-minic.github.io/online-doc/#/
首先需要配置docker环境
```bash
docker pull maxxing/compiler-dev
```
进入实验环境
```bash
docker run -it --rm -v /Users/qiaoyiteng/compiler:/root/compiler maxxing/compiler-dev bash
cd compiler
```
# 配置cmake
```bash
cd /root/compiler
mkdir build
cd build
cmake ..
make
```
# 编译
```bash
cd /root/compiler
mkdir build
cd build
cmake ..
make
```
如果对src文件夹进行了修改需要重新cmake，make创建makefiles文件
否则直接make即可 
# 在build文件夹下操作
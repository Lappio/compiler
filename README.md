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
ls
rm -rf build
mkdir build
cd build
cmake ..
make
```
如果对src文件夹进行了修改需要重新cmake，make创建makefiles文件
否则直接make即可 
# 在build文件夹下操作

### Lv1. 处理main函数和return语句
## Sysy语言的词法规范
# 标识符
```
identifier ::= identifier-nondigit
             | identifier identifier-nondigit
             | identifier digit;
```
identifier-nondigit  ;下划线或者字母
identifier digit。   ;数字0-9
下划线或者字母开头

# 数值常量
```
integer-const       ::= decimal-const
                      | octal-const
                      | hexadecimal-const;
decimal-const       ::= nonzero-digit
                      | decimal-const digit;
octal-const         ::= "0"
                      | octal-const octal-digit;
hexadecimal-const   ::= hexadecimal-prefix hexadecimal-digit
                      | hexadecimal-const hexadecimal-digit;
hexadecimal-prefix  ::= "0x" | "0X";
```
常量有十进制，八进制，十六进制三种

# 注释
与C语言一致，单行注释为\\
多行注释为\*开始到第一个*\结束
## 语法规范
```
CompUnit  ::= FuncDef;

FuncDef   ::= FuncType IDENT "(" ")" Block;
FuncType  ::= "int";

Block     ::= "{" Stmt "}";
Stmt      ::= "return" Number ";";
Number    ::= INT_CONST;
```
CompUnit为开始符号
本项目中使用EBNF描述编程语言的语法
A::=B 代表替换
IDENT "("   此类表示终结符

debug文件夹中的内容这样跑
./build/compiler -koopa debug/hello.c -o debug/hello.koopa




# AI使用说明

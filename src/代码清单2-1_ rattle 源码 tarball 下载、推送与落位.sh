# 为什么在本机下载再推送，而不是在 VM 上直接 clone/下载：
# VM 直连 GitHub 与镜像的 git clone 协议全灭（early EOF / fetch-pack invalid index-pack），
# 134MB tarball 在 VM 侧直下 150 秒只得 925KB 残件；Windows 本机直连数秒下完，
# scp 经 Tailscale 推送秒级到达。这是国内云主机环境的根治姿势。

# 步骤 1：Windows 本机直连下载 anthropics/rattle 的 main tarball（commit 3237c14，仓内唯一 commit）
$ curl -L -o rattle-main.tar.gz https://github.com/anthropics/rattle/archive/refs/heads/main.tar.gz

# 步骤 2：核对字节数，必须与 134083387 一致才继续（防下载残件流进后续步骤）
$ ls -l rattle-main.tar.gz

# 步骤 3：scp 经 Tailscale 推送到云主机（100.67.63.100 为实测机的 Tailscale 地址）
$ scp rattle-main.tar.gz root@100.67.63.100:/root/book032/

# 步骤 4：VM 侧解压落位到 /root/book032/rattle/（GitHub main tarball 解出的顶层目录名为 rattle-main）
$ ssh root@100.67.63.100
$ cd /root/book032 && tar -xzf rattle-main.tar.gz
$ mv rattle-main rattle

# 步骤 5：统计文件数与规模，作为落位完成的验收读数（预期值见代码清单 2-2）
$ find /root/book032/rattle -type f | wc -l
$ du -sh /root/book032/rattle
# bob 是「3D modeling and path tracing from a script」的脚本引擎，本章只作
# 环境演示件，不编译也不验证 Rattle 代码；验证器路径见编译器自举一节。

# 步骤 1：经 ghproxy.net 镜像单跳下载二进制。为什么走镜像：VM 直连 GitHub
# release asset 是死穴（connection reset），镜像对这类小文件单跳下载实测可用
$ curl -L -O https://ghproxy.net/<bob 仓 releases 页给出的 bob-linux-x86_64 直链>

# 步骤 2：下载 SHA256SUMS（同样经镜像单跳），用官方清单校验二进制
$ curl -L -O https://ghproxy.net/<bob 仓 releases 页给出的 SHA256SUMS 直链>
$ sha256sum -c SHA256SUMS    # 预期输出含 bob-linux-x86_64: OK

# 步骤 3：版本回执（静态单文件，直接可执行）
$ chmod +x bob-linux-x86_64
$ ./bob-linux-x86_64 --version    # 预期输出：bob 1.1.1

# 步骤 4：落位到固定目录，便于后续章节按固定路径引用
$ mkdir -p /root/book032/bin
$ mv bob-linux-x86_64 /root/book032/bin/
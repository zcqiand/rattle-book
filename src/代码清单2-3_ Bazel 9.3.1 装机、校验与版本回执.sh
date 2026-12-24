# 为什么直装固定版本二进制而不用 bazelisk：bazelisk 需要从 GitHub 拉 Bazel 主程序，
# 在本 VM 网络下永远自举不出去；且 rattle 工作区的 .bazelversion 已 pin 9.3.1，
# 直装 9.3.1 与官方 pin 逐字对齐，也没有 pin 冲突问题。

# 步骤 1：Windows 本机直连下载（VM 直连 GitHub release asset 是死穴，见 distdir 一节）
$ curl -L -o bazel-9.3.1-linux-x86_64 https://github.com/bazelbuild/bazel/releases/download/9.3.1/bazel-9.3.1-linux-x86_64

# 步骤 2：核对字节数，必须与 77022209 一致才继续
$ ls -l bazel-9.3.1-linux-x86_64

# 步骤 3：sha256 与 GitHub releases API 公布 digest 比对（中段截断呈现；
# 全值与 releases API 公布 digest 逐字一致，比对通过）
$ sha256sum bazel-9.3.1-linux-x86_64
# → 7f775b54…39ef585c  bazel-9.3.1-linux-x86_64

# 步骤 4：scp 经 Tailscale 推 VM，落 /root/bin 并建软链
# （软链名 bazel 让命令行直接可用；固定二进制路线下软链即版本切换点）
$ scp bazel-9.3.1-linux-x86_64 root@100.67.63.100:/root/bin/bazel-9.3.1
$ ssh root@100.67.63.100
$ chmod +x /root/bin/bazel-9.3.1
$ ln -sf /root/bin/bazel-9.3.1 /root/bin/bazel

# 步骤 5：版本回执（预期输出 bazel 9.3.1）
$ bazel --version
# 为什么要 distdir 预置：rattle 工作区 MODULE.bazel 的 5 个 bazel_dep 要从
# BCR（bcr.bazel.build，archive 落 GitHub）拉取，BCR 元数据可达但 GitHub
# release asset 下载是死穴（rules_rust tarball Read timed out，MODULE 评估卡死）。
# 把 tarball 在本机下好放进 distdir，bazel 按文件名命中本地副本，网络层即无死穴。

# 步骤 1：从 BCR 取下载依据。五件 tarball 的 URL 与 integrity 一律以
# BCR（bcr.bazel.build）各模块的 source.json 为准，禁凭记忆拼 URL 串：
#   rules_rust 0.74.0  （tarball 实锤文件名：rules_rust-0.74.0.tar.gz）
#   rules_cc 0.2.18
#   bazel_skylib 1.9.0
#   platforms 1.1.0
#   rules_shell 0.8.0

# 步骤 2：Windows 本机直连逐件下载（按 source.json 的 url 字段，本机直连秒级完成）
$ curl -L -O <BCR source.json 的 url 字段>    # rules_rust-0.74.0.tar.gz
$ curl -L -O <BCR source.json 的 url 字段>    # rules_cc 0.2.18 对应 tarball
$ curl -L -O <BCR source.json 的 url 字段>    # bazel_skylib 1.9.0 对应 tarball
$ curl -L -O <BCR source.json 的 url 字段>    # platforms 1.1.0 对应 tarball
$ curl -L -O <BCR source.json 的 url 字段>    # rules_shell 0.8.0 对应 tarball

# 步骤 3：逐件比对。sha256sum 输出与 source.json 的 integrity 字段
# （sha256-<base64> 解码后的十六进制值）逐件核对，五件全一致才推 VM
$ sha256sum *.tar.gz

# 步骤 4：scp 经 Tailscale 推到 VM 的 distdir 目录
$ ssh root@100.67.63.100 mkdir -p /root/book032/distdir
$ scp *.tar.gz root@100.67.63.100:/root/book032/distdir/

# 步骤 5：VM 侧让 bazel fetch 走 distdir（工作区根 = 仓内 rattle/rattle/，
# 含 MODULE.bazel、BUILD.bazel、.bazelrc）。该路线 2026-12-23 实测消网络死穴，
# 演进过程见正文表 2-2
$ ssh root@100.67.63.100
$ cd /root/book032/rattle/rattle
$ bazel fetch --distdir=/root/book032/distdir //...
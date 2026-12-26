# Rattle 从入门到项目实践 - 代码清单

[English](README.md) | [日本語](README.ja.md) | 简体中文 | [繁體中文](README.zh-TW.md) | [Deutsch](README.de.md) | [Español](README.es.md)

## 关于本书

Rattle 是 Anthropic 于 2026-12-17 开源的验证系统编程语言：Rust 风格、带依赖类型，程序必须随代码一起交付数学证明才能通过构建——证明缺失的代码连编译都进不去。它把形式化验证从「事后抽样」搬到了「编译期全量」，但门槛也随之而来：证明怎么写、验证失败怎么读、这套工具链值不值得投入，官方文档之外几乎没有人系统讲过。

本书面向有 Rust 或相似系统语言基础、想在真实工具链上亲手体验形式化验证的工程师与学生：从拿到第一条验证回执起步，经合约写作与失败诊断，走到复刻官方验证示例，全程在真实 Bazel 工具链上推进。

读完本书你带走的不只是语法：卷五用发布次日公开的 3 个解析器 bug 回答「你证明的到底是什么」，并交付三档去留决策清单与一套可平移到 Lean、SPARK 等邻近体系的验证思维资产表——即使将来不再使用 Rattle，这套框架仍然可用。

## 本书特点

- **随书仓定位**：全书代码清单按章收录于随书仓 zcqiand/rattle-book，与正文「代码清单 N-M」标题块一一对应，可对照查阅。
- **每章交付物**：每章绑定可执行的交付物——命令卡、对照表、排查清单、复盘框架，学完带走的是可复用文件，不是「大概理解了」。
- **实测口径纪律**：官方口径与作者实测分账陈述；凡作者机器上没有跑过的命令与数字，逐处如实标注「本机未复现」，不冒充实测。
- **三复刻案例**：卷四对 rattle 官方三示例走「合约先行」复刻——zlib（骨架章）、ray_tracer 与 exprc（骨架到验证通过全程 + 故意注入 bug 的复验），另有 bob v1.1.1 的合约覆盖拆解章。
- **孤本披露的诚实立场**：rattle 为 research preview，上游不维护、不接受贡献、零 release；本书如实披露这一现状，以「可能成为一门已停维护语言的孤本记录」换读者清醒。
- **真实 bug 三层归因**：以发布次日社区公开的 issue #53 中 3 个解析器 bug 为素材，按「规格/证明/模型」三层框架逐案复盘。

## 案例仓库

本书的随书仓即代码摘录仓 zcqiand/rattle-book；复刻代码在随书仓按章分目录，官方原始仓见下表链接，未做任何改动转帖。

| 仓库 | 说明 |
| :--------- | :------------- |
| zcqiand/rattle-book | 本书随书仓：章节代码清单按章分目录，含复刻代码与勘误 |
| anthropics/rattle | rattle 官方仓（research preview）：编译器、antt、x86-model 与 zlib/ray_tracer/exprc 三示例 |
| Bndrwe/bob | bob 官方仓：本书拆解对象为 v1.1.1 tag（MIT 许可） |

## 代码清单说明

本书所有代码清单均收录于本目录，对应书稿中「代码清单 N-M」标题块。

### 运行环境

```bash
全书代码与命令基于以下冻结版本实测（Windows/macOS 读者见下方如实标注）：

| 组件 | 版本 |
|------|------|
| rattle | commit-3237c14（2026-12-17 初始发布，仓内唯一 commit） |
| bob | 1.1.1 |
| bazel | 9.3.1（rattle 官方 .bazelversion pin） |
| rules_rust | 0.74.0 |
| rust_toolchain | nightly-2026-08-15 |

- 环境口径：Linux x86-64 主机实测（AVX2 指令集必需）。官方自举门槛为 12 核 / 32 GiB 内存（运行验证 16 GiB）；作者在一台 2 核、1.9 GiB 的云主机上完成了源码落位与环境核验，完整自举与验证运行未在作者机上复现，正文凡涉及处均已标注。
- Windows 读者：须经 WSL 进入 Linux 环境再走同一路径（官方文档口径，作者未实测）；macOS 未实测。
- 本书全程未使用 Docker/容器；rattle 编译器无预编译分发，唯一获取途径是从源码自举（官方 README 口径）。Bazel 构建需要网络，离线环境须自行预置依赖目录（distdir）。
```

### 目录结构

```
src/
├── 代码清单2-* … 代码清单24-*   # 第 2-24 章，共 99 个清单文件（命名「代码清单N-M_ 描述.扩展名」）
└── extracted_code_manifest.json   # 全部清单索引（title/lang/chapter_file/line/extracted_file/source）
```


## 配套资源

- 配书代码仓：https://github.com/zcqiand/rattle-book
- 勘误与问题反馈：https://github.com/zcqiand/rattle-book/issues
- 电子邮件：1282301776@qq.com
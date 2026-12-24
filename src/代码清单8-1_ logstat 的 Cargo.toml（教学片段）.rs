# 三个模块同属一个 package：record 与 stats 是 src/ 下的普通模块而非独立 crate，
# Cargo 无须为它们单独声明配置；本章 8.3 节会看到，Rattle 侧的等价组织恰好相反
[package]
name = "logstat"
version = "0.1.0"
edition = "2018"

[dependencies]
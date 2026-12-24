// 为什么用 BufRead 逐行读而不是一次性读入全部输入：logstat 面向日志流，
// 输入可能远大于可用内存，逐行处理把内存占用压到常数级
use std::io::{self, BufRead};

mod record;
mod stats;

use crate::record::Record;
use crate::stats::Stats;

fn main() {
    let stdin = io::stdin();
    let mut stats = Stats::new();
    // 跳过的坏行单独计数而非静默丢弃：静默丢数据会让报告失真且无从排查
    let mut skipped_lines = 0u64;
    for read_result in stdin.lock().lines() {
        let line = match read_result {
            Ok(text) => text,
            Err(error) => {
                // 读错误无法在进程内恢复，报告已统计到的部分后退出
                eprintln!("读取标准输入失败: {}", error);
                break;
            }
        };
        match Record::parse(&line) {
            Some(record) => stats.add(&record),
            None => skipped_lines += 1,
        }
    }
    print!("{}", stats.report());
    if skipped_lines > 0 {
        println!("skipped: {}", skipped_lines);
    }
}
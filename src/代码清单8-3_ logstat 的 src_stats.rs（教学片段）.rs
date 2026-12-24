// 为什么用 HashMap 而不是 Vec 线性查找计数：key 种类多时，
// 逐条扫描是 O(n²)，哈希表把单次计数压到平均 O(1)
use std::collections::HashMap;

use crate::record::Record;

pub struct Stats {
    counts: HashMap<String, u64>,
}

impl Stats {
    pub fn new() -> Stats {
        Stats {
            counts: HashMap::new(),
        }
    }

    // 只借 &Record 而不接所有权：main 的循环里记录被逐行创建后即用即弃，
    // 借用让 add 不抢占数据所有权，调用方保留处置自由
    pub fn add(&mut self, record: &Record) {
        let counter = self.counts.entry(record.key.clone()).or_insert(0);
        *counter += 1;
    }

    // 为什么返回 String 而不是直接打印：统计与输出分离，
    // report 的结果可以被测试断言，也可以改写文件，main 只负责装配
    pub fn report(&self) -> String {
        // 排序用双键：先按次数降序，次数相同再按 key 字典序，
        // 保证同一份输入每次产出完全一致的报告
        let mut items: Vec<(&String, u64)> = self
            .counts
            .iter()
            .map(|(key, count)| (key, *count))
            .collect();
        items.sort_by(|left, right| right.1.cmp(&left.1).then(left.0.cmp(right.0)));
        let mut report = String::new();
        for (key, count) in items {
            report.push_str(&format!("{}: {}\n", key, count));
        }
        report
    }
}
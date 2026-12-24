// Record 是 logstat 的最小数据单元：一行「key=value」解析后的产物。
// 两个字段都持有所有权而非借用输入行，Record 因此可以脱离原行独立存活，
// 调用方不必关心行的生命周期；若用 &str 字段，生命周期标注会传染到
// stats 模块每一层函数签名，复杂度收益不成比例
pub struct Record {
    pub key: String,
    pub value: String,
}

impl Record {
    // 为什么返回 Option 而不是 Result：本工程定位是日志统计工具，
    // 单行格式错误属预期内输入，调用方的正确动作是跳过并计数，
    // 为它引入错误类型与传播链不值得；None 即「这行不是合法记录」
    pub fn parse(line: &str) -> Option<Record> {
        // 取第一个等号做分隔点：value 里可能再出现等号，
        // 若取最后一个等号，会把本属于 value 的内容切进 key
        let sep = line.find('=')?;
        let key = &line[..sep];
        // 空键无法归属到任何统计条目，与无等号的行同样按坏行处理
        if key.is_empty() {
            return None;
        }
        Some(Record {
            key: key.to_string(),
            value: line[sep + 1..].to_string(),
        })
    }
}
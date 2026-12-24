// Rust 侧原样，直接编译即可运行：裸索引 v[0] 由运行时边界检查兜底，越界即 panic。（本围栏为自拟 Rust 最小例，非真值文件转录；Rust 侧口径。）
fn first_or_zero(v: &Vec<u32>) -> u32 {
    if v.is_empty() {
        return 0;
    }
    let head = v[0];
    head
}
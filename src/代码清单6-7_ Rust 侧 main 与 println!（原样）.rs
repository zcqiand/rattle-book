// Rust 侧原样：fn main 直接使用 println!，无需任何属性标注。（本围栏与第 4 章清单 4-2 同形内容；Rust 侧口径。）
// println! 既有 {} 空位写法，也有 {sum} 捕获标识符写法，两侧用法一致。
// 本例只做标准输出，无返回值，也无输出之外的其他作用。
fn main() {
    println!("Hello, Rattle!");
    let sum = 2 + 3;
    println!("2 + 3 = {sum}");
}
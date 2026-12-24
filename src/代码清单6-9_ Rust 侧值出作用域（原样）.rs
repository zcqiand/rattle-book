// Rust 侧原样：s 到函数末尾出作用域时自动 drop，编译通过，仅产生 unused variable 告警。（本围栏为自拟 Rust 最小例，非真值文件转录；Rust 侧口径。）
// s 绑定后既未读取也未显式丢弃，只是安静地等待出作用域，这正是 Rust 的默认行为。
fn make_greeting() -> String {
    let s = String::from("unused");
    let out = String::from("hello");
    println!("{out}");
    out
}
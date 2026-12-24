struct Session {
    name: String,
    active: bool,
}

fn start_session(name: String) {
    // Rust 的自定义类型默认仿射：即使没有任何字段被显式消费，
    // session 离开作用域时也会按字段自动释放，所以这里不必手写清理代码
    let session = Session {
        name,
        active: true,
    };
}
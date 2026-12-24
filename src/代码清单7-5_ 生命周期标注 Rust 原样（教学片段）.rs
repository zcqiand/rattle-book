fn longer<'a>(a: &'a String, b: &'a String) -> &'a String {
    // 'a 把两个入参的借用与返回借用的有效期串联在同一段区域：
    // 返回值被限定为不会比 a、b 任一原值活得更久，
    // 借用结束之后原值才能被释放或再次出借
    if a.len() > b.len() { a } else { b }
}
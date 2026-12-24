fn add_word(words: &mut Vec<String>, word: String) {
    // 列表以可变借用进入函数：追加发生在调用方的原值上，
    // 所有权始终留在调用方，word 则被移动进列表
    words.push(word);
}
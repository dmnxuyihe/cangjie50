package kmp_search

func prefix(pattern: Array<Rune>): Array<Int64> {
    let table = Array<Int64>(pattern.size, {_ => 0})
    var j: Int64 = 0
    for (i in 1..pattern.size) {
        while (j > 0 && pattern[i] != pattern[j]) {
            j = table[j - 1]
        }
        if (pattern[i] == pattern[j]) {
            j += 1
        }
        table[i] = j
    }
    return table
}

func search(text: String, pattern: String): Array<Int64> {
    let t = text.toRuneArray()
    let p = pattern.toRuneArray()
    if (p.size == 0) {
        return Array<Int64>(t.size + 1, {i => i})
    }
    let table = prefix(p)
    let found = Array<Int64>(t.size, {_ => 0})
    var count: Int64 = 0
    var j: Int64 = 0
    for (i in 0..t.size) {
        while (j > 0 && t[i] != p[j]) {
            j = table[j - 1]
        }
        if (t[i] == p[j]) {
            j += 1
        }
        if (j == p.size) {
            found[count] = i - p.size + 1
            count += 1
            j = table[j - 1]
        }
    }
    return Array<Int64>(count, {i => found[i]})
}

main(): Int64 {
    let text = "仓颉仓颉仓"
    let pattern = "仓颉仓"
    println("Text: ${text}; pattern: ${pattern}")
    for (i in search(text, pattern)) {
        println("Match at code point ${i}")
    }
    return 0
}

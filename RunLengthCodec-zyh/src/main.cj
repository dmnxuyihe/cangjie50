package run_length_codec

struct Run {
    let symbol: Rune
    let count: Int64
    init(symbol: Rune, count: Int64) {
        this.symbol = symbol
        this.count = count
    }
}

func encode(text: String): Array<Run> {
    let chars = text.toRuneArray()
    if (chars.size == 0) {
        return Array<Run>(0, {_ => Run(r' ', 1)})
    }
    let result = Array<Run>(chars.size, {_ => Run(r' ', 1)})
    var n: Int64 = 0
    var start: Int64 = 0
    for (i in 1..(chars.size + 1)) {
        if (i == chars.size || chars[i] != chars[start]) {
            result[n] = Run(chars[start], i - start)
            n += 1
            start = i
        }
    }
    return Array<Run>(n, {i => result[i]})
}

func decode(runs: Array<Run>, limit: Int64): String {
    if (limit < 0 || limit > 1000000) {
        throw IllegalArgumentException("invalid limit")
    }
    var total: Int64 = 0
    for (run in runs) {
        if (run.count <= 0 || run.count > limit - total) {
            throw IllegalArgumentException("invalid run length")
        }
        total += run.count
    }
    let data = Array<Rune>(total, {_ => r' '})
    var pos: Int64 = 0
    for (run in runs) {
        for (_ in 0..run.count) {
            data[pos] = run.symbol
            pos += 1
        }
    }
    return String(data)
}

main(): Int64 {
    let input = "春春春雨雨夏夏"
    let runs = encode(input)
    for (run in runs) {
        println("${run.symbol}: ${run.count}")
    }
    println("Decoded: ${decode(runs, 100)}")
    return 0
}

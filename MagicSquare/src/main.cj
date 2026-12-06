package magic_square

func generate(n: Int64): Array<Int64> {
    if (n < 1 || n > 99 || n % 2 == 0) {
        throw IllegalArgumentException("odd order 1..99 required")
    }
    let square = Array<Int64>(n * n, {_ => 0})
    var r: Int64 = 0
    var c = n / 2
    for (value in 1..(n * n + 1)) {
        square[r * n + c] = value
        let nr = (r + n - 1) % n
        let nc = (c + 1) % n
        if (square[nr * n + nc] != 0) {
            r = (r + 1) % n
        } else {
            r = nr
            c = nc
        }
    }
    return square
}

func valid(square: Array<Int64>, n: Int64): Bool {
    if (n < 1 || n > 99 || square.size != n * n) {
        return false
    }
    let seen = Array<Bool>(n * n + 1, {_ => false})
    let expected = n * (n * n + 1) / 2
    var d1: Int64 = 0
    var d2: Int64 = 0
    for (i in 0..n) {
        var row: Int64 = 0
        var col: Int64 = 0
        for (j in 0..n) {
            let v = square[i * n + j]
            if (v < 1 || v > n * n || seen[v]) {
                return false
            }
            seen[v] = true
            row += v
            col += square[j * n + i]
        }
        if (row != expected || col != expected) {
            return false
        }
        d1 += square[i * n + i]
        d2 += square[i * n + n - 1 - i]
    }
    return d1 == expected && d2 == expected
}

main(): Int64 {
    let n = 3
    let square = generate(n)
    println("3 x 3 magic square, target sum 15:")
    for (r in 0..n) {
        for (c in 0..n) {
            print("${square[r * n + c]} ")
        }
        println("")
    }
    println("Valid: ${valid(square, n)}")
    return 0
}

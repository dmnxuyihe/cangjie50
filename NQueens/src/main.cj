package n_queens

class Queens {
    private let n: Int64
    private let cols: Array<Bool>
    private let down: Array<Bool>
    private let up: Array<Bool>
    private let placement: Array<Int64>
    private let first: Array<Int64>
    private var total: Int64 = 0
    public init(n: Int64) {
        if (n < 1 || n > 12) {
            throw IllegalArgumentException("board size must be 1..12")
        }
        this.n = n
        cols = Array<Bool>(n, {_ => false})
        down = Array<Bool>(2 * n - 1, {_ => false})
        up = Array<Bool>(2 * n - 1, {_ => false})
        placement = Array<Int64>(n, {_ => -1})
        first = Array<Int64>(n, {_ => -1})
    }
    private func visit(row: Int64): Unit {
        if (row == n) {
            if (total == 0) {
                for (i in 0..n) {
                    first[i] = placement[i]
                }
            }
            total += 1
            return
        }
        for (c in 0..n) {
            let a = row + c
            let b = row - c + n - 1
            if (cols[c] || down[a] || up[b]) {
                continue
            }
            cols[c] = true
            down[a] = true
            up[b] = true
            placement[row] = c
            visit(row + 1)
            cols[c] = false
            down[a] = false
            up[b] = false
        }
    }
    public func solve(): (Int64, Array<Int64>) {
        total = 0
        visit(0)
        if (total == 0) {
            return (0, Array<Int64>(0, {_ => 0}))
        }
        return (total, Array<Int64>(n, {i => first[i]}))
    }
}

main(): Int64 {
    let (count, board) = Queens(8).solve()
    println("Eight queens: ${count} solutions")
    for (r in 0..board.size) {
        for (c in 0..board.size) {
            print(if (board[r] == c) {
                "Q "
            } else {
                ". "
            })
        }
        println("")
    }
    return 0
}

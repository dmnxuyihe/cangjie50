package hanoi_animator

struct Move {
    let from: Int64
    let to: Int64
    init(from: Int64, to: Int64) {
        this.from = from
        this.to = to
    }
}

func emit(n: Int64, from: Int64, to: Int64, aux: Int64, moves: Array<Move>, start: Int64): Int64 {
    if (n == 0) {
        return start
    }
    let next = emit(n - 1, from, aux, to, moves, start)
    moves[next] = Move(from, to)
    return emit(n - 1, aux, to, from, moves, next + 1)
}

func solve(n: Int64): Array<Move> {
    if (n < 0 || n > 15) {
        throw IllegalArgumentException("disk count must be 0..15")
    }
    let moves = Array<Move>((1 << n) - 1, {_ => Move(0, 0)})
    emit(n, 0, 2, 1, moves, 0)
    return moves
}

func validate(n: Int64, moves: Array<Move>): Bool {
    if (n < 0 || n > 15) {
        return false
    }
    let disks = Array<Int64>(n, {_ => 0})
    for (m in moves) {
        if (m.from < 0 || m.from > 2 || m.to < 0 || m.to > 2 || m.from == m.to) {
            return false
        }
        var top: Int64 = -1
        for (i in 0..n) {
            if (disks[i] == m.from) {
                top = i
                break
            }
        }
        if (top < 0) {
            return false
        }
        for (i in 0..top) {
            if (disks[i] == m.to) {
                return false
            }
        }
        disks[top] = m.to
    }
    for (d in disks) {
        if (d != 2) {
            return false
        }
    }
    return true
}

main(): Int64 {
    let moves = solve(3)
    let names = ["A", "B", "C"]
    println("Minimum moves: ${moves.size}")
    for (i in 0..moves.size) {
        println("${i + 1}: ${names[moves[i].from]} -> ${names[moves[i].to]}")
    }
    println("Legal solution: ${validate(3, moves)}")
    return 0
}

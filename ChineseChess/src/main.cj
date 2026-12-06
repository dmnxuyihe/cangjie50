package chinese_chess

func absValue(x: Int64): Int64 { return if (x < 0) { -x } else { x } }
func sign(x: Int64): Int64 { return if (x < 0) { -1 } else if (x > 0) { 1 } else { 0 } }
func palace(row: Int64, col: Int64, side: Int64): Bool {
    return col >= 3 && col <= 5 && (if (side > 0) { row >= 7 && row <= 9 } else { row >= 0 && row <= 2 })
}
func intervening(board: Array<Int64>, a: Int64, b: Int64): Int64 {
    if (a / 9 != b / 9 && a % 9 != b % 9) { return -1 }
    if (a == b) { return -1 }
    let step = if (a / 9 == b / 9) { sign(b - a) } else { sign(b - a) * 9 }
    var count: Int64 = 0
    var pos = a + step
    while (pos != b) {
        if (board[pos] != 0) { count += 1 }
        pos += step
    }
    return count
}
func pseudoLegal(board: Array<Int64>, a: Int64, b: Int64): Bool {
    if (a == b || board[a] == 0 || sign(board[a]) == sign(board[b])) { return false }
    let side = sign(board[a])
    let piece = absValue(board[a])
    let dr = b / 9 - a / 9
    let dc = b % 9 - a % 9
    let ar = absValue(dr)
    let ac = absValue(dc)
    match (piece) {
        case 1 =>
            if (board[b] == -side && dc == 0 && intervening(board, a, b) == 0) { return true }
            return ar + ac == 1 && palace(b / 9, b % 9, side)
        case 2 => return intervening(board, a, b) == 0
        case 3 =>
            if (ar == 2 && ac == 1) { return board[a + sign(dr) * 9] == 0 }
            if (ar == 1 && ac == 2) { return board[a + sign(dc)] == 0 }
            return false
        case 4 =>
            let count = intervening(board, a, b)
            return if (board[b] == 0) { count == 0 } else { count == 1 }
        case 5 => return ar == 1 && ac == 1 && palace(b / 9, b % 9, side)
        case 6 =>
            let ownSide = if (side > 0) { b / 9 >= 5 } else { b / 9 <= 4 }
            return ar == 2 && ac == 2 && ownSide && board[a + dr / 2 * 9 + dc / 2] == 0
        case 7 =>
            let crossed = if (side > 0) { a / 9 <= 4 } else { a / 9 >= 5 }
            return (dr == -side && dc == 0) || (crossed && dr == 0 && ac == 1)
        case _ => return false
    }
}
func checked(board: Array<Int64>, side: Int64): Bool {
    var king: Int64 = -1
    for (i in 0..90) { if (board[i] == side) { king = i; break } }
    if (king == -1) { return true }
    for (i in 0..90) {
        if (sign(board[i]) == -side && pseudoLegal(board, i, king)) { return true }
    }
    return false
}
func legal(board: Array<Int64>, a: Int64, b: Int64, side: Int64): Bool {
    if (sign(board[a]) != side || absValue(board[b]) == 1 || !pseudoLegal(board, a, b)) { return false }
    let moving = board[a]
    let captured = board[b]
    board[b] = moving
    board[a] = 0
    let valid = !checked(board, side)
    board[a] = moving
    board[b] = captured
    return valid
}
func forcedWin(board: Array<Int64>, turn: Int64, attacker: Int64, depth: Int64): Bool {
    var found = false
    for (a in 0..90) {
        if (sign(board[a]) != turn) { continue }
        for (b in 0..90) {
            if (!legal(board, a, b, turn)) { continue }
            found = true
            if (depth == 0) { return false }
            let moving = board[a]
            let captured = board[b]
            board[b] = moving
            board[a] = 0
            let wins = forcedWin(board, -turn, attacker, depth - 1)
            board[a] = moving
            board[b] = captured
            if (turn == attacker && wins) { return true }
            if (turn != attacker && !wins) { return false }
        }
    }
    if (!found) { return turn != attacker }
    return turn != attacker
}
func findWinningMove(board: Array<Int64>, side: Int64, depth: Int64): (Int64, Int64) {
    if (board.size != 90 || (side != 1 && side != -1) || depth < 1 || depth > 4) {
        throw IllegalArgumentException("invalid board or search depth")
    }
    for (a in 0..90) {
        if (sign(board[a]) != side) { continue }
        for (b in 0..90) {
            if (!legal(board, a, b, side)) { continue }
            let moving = board[a]
            let captured = board[b]
            board[b] = moving
            board[a] = 0
            let wins = forcedWin(board, -side, side, depth - 1)
            board[a] = moving
            board[b] = captured
            if (wins) { return (a, b) }
        }
    }
    return (-1, -1)
}
main(): Int64 {
    let board = Array<Int64>(90, {i => 0})
    board[4] = -1
    board[85] = 1
    board[31] = 2
    board[12] = 2
    let (from, to) = findWinningMove(board, 1, 2)
    println("Winning move within two plies: ${from} -> ${to}")
    return 0
}

package sudoku_solver

func allowed(board: Array<Int64>, cell: Int64, value: Int64): Bool {
    let row = cell / 9
    let col = cell % 9
    let br = row / 3 * 3
    let bc = col / 3 * 3
    for (i in 0..9) {
        if (row * 9 + i != cell && board[row * 9 + i] == value) {
            return false
        }
        if (i * 9 + col != cell && board[i * 9 + col] == value) {
            return false
        }
        let index = (br + i / 3) * 9 + bc + i % 3
        if (index != cell && board[index] == value) {
            return false
        }
    }
    return true
}

func search(board: Array<Int64>): Bool {
    var best: Int64 = -1
    var minimum: Int64 = 10
    for (i in 0..81) {
        if (board[i] != 0) {
            continue
        }
        var count: Int64 = 0
        for (v in 1..10) {
            if (allowed(board, i, v)) {
                count += 1
            }
        }
        if (count == 0) {
            return false
        }
        if (count < minimum) {
            minimum = count
            best = i
        }
        if (minimum == 1) {
            break
        }
    }
    if (best < 0) {
        return true
    }
    for (v in 1..10) {
        if (!allowed(board, best, v)) {
            continue
        }
        board[best] = v
        if (search(board)) {
            return true
        }
        board[best] = 0
    }
    return false
}

func solve(input: Array<Int64>): Array<Int64> {
    if (input.size != 81) {
        throw IllegalArgumentException("81 cells required")
    }
    let board = Array<Int64>(81, {i => input[i]})
    for (i in 0..81) {
        if (board[i] < 0 || board[i] > 9 || (board[i] != 0 && !allowed(board, i, board[i]))) {
            throw IllegalArgumentException("invalid starting puzzle")
        }
    }
    if (search(board)) {
        return board
    }
    return Array<Int64>(0, {_ => 0})
}

func example(): Array<Int64> {
    return [5, 3, 0, 0, 7, 0, 0, 0, 0, 6, 0, 0, 1, 9, 5, 0, 0, 0, 0, 9, 8, 0, 0, 0, 0, 6, 0, 8, 0, 0, 0, 6, 0, 0, 0, 3,
        4, 0, 0, 8, 0, 3, 0, 0, 1, 7, 0, 0, 0, 2, 0, 0, 0, 6, 0, 6, 0, 0, 0, 0, 2, 8, 0, 0, 0, 0, 4, 1, 9, 0, 0, 5, 0, 0,
        0, 0, 8, 0, 0, 7, 9]
}

main(): Int64 {
    let solution = solve(example())
    if (solution.size == 0) {
        println("No solution");
        return 1
    }
    for (r in 0..9) {
        for (c in 0..9) {
            print("${solution[r * 9 + c]} ")
        }
        println("")
    }
    return 0
}

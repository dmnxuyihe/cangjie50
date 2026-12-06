package game_of_life

class Board {
    let rows: Int64
    let cols: Int64
    private let cells: Array<Bool>
    public init(rows: Int64, cols: Int64) {
        if (rows < 1 || cols < 1 || rows > 200 || cols > 200) {
            throw IllegalArgumentException("invalid grid")
        }
        this.rows = rows
        this.cols = cols
        cells = Array<Bool>(rows * cols, {_ => false})
    }
    public func alive(r: Int64, c: Int64): Bool {
        return r >= 0 && r < rows && c >= 0 && c < cols && cells[r * cols + c]
    }
    public func set(r: Int64, c: Int64, value: Bool): Unit {
        if (r < 0 || r >= rows || c < 0 || c >= cols) {
            throw IllegalArgumentException("invalid cell")
        }
        cells[r * cols + c] = value
    }
    public func step(): Board {
        let next = Board(rows, cols)
        for (r in 0..rows) {
            for (c in 0..cols) {
                var count: Int64 = 0
                for (dr in -1..2) {
                    for (dc in -1..2) {
                        if ((dr != 0 || dc != 0) && alive(r + dr, c + dc)) {
                            count += 1
                        }
                    }
                }
                next.set(r, c, count == 3 || (count == 2 && alive(r, c)))
            }
        }
        return next
    }
    public func population(): Int64 {
        var count: Int64 = 0
        for (v in cells) {
            if (v) {
                count += 1
            }
        }
        return count
    }
    public func display(): Unit {
        for (r in 0..rows) {
            for (c in 0..cols) {
                print(if (alive(r, c)) {
                    "#"
                } else {
                    "."
                })
            }
            println("")
        }
    }
}

main(): Int64 {
    var b = Board(5, 5)
    for (c in 1..4) {
        b.set(2, c, true)
    }
    for (generation in 0..4) {
        println("Generation ${generation}, population ${b.population()}")
        b.display()
        b = b.step()
    }
    return 0
}

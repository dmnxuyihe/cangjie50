package matrix_transform

struct Matrix {
    let rows: Int64
    let cols: Int64
    let data: Array<Int64>
    init(rows: Int64, cols: Int64, data: Array<Int64>) {
        if (rows < 1 || cols < 1 || rows > 1000 || cols > 1000 || data.size != rows * cols) {
            throw IllegalArgumentException("invalid matrix dimensions")
        }
        this.rows = rows
        this.cols = cols
        this.data = Array<Int64>(data.size, {i => data[i]})
    }
    func at(r: Int64, c: Int64): Int64 {
        if (r < 0 || r >= rows || c < 0 || c >= cols) {
            throw IllegalArgumentException("invalid coordinate")
        }
        return data[r * cols + c]
    }
    func rotateClockwise(): Matrix {
        let output = Array<Int64>(data.size, {_ => 0})
        for (r in 0..rows) {
            for (c in 0..cols) {
                output[c * rows + (rows - 1 - r)] = at(r, c)
            }
        }
        return Matrix(cols, rows, output)
    }
    func mirror(): Matrix {
        let output = Array<Int64>(data.size, {_ => 0})
        for (r in 0..rows) {
            for (c in 0..cols) {
                output[r * cols + cols - 1 - c] = at(r, c)
            }
        }
        return Matrix(rows, cols, output)
    }
    func display(): Unit {
        for (r in 0..rows) {
            for (c in 0..cols) {
                print("${at(r, c)} ")
            }
            println("")
        }
    }
}

main(): Int64 {
    let m = Matrix(2, 3, [1, 2, 3, 4, 5, 6])
    println("Original:")
    m.display()
    println("90 degrees clockwise:")
    m.rotateClockwise().display()
    return 0
}

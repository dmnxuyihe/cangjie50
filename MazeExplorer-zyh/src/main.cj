package maze_explorer

func shortestPath(rows: Int64, cols: Int64, walls: Array<Bool>, start: Int64, goal: Int64): Array<Int64> {
    if (rows <= 0 || cols <= 0 || rows > 200 || cols > 200 || walls.size != rows * cols) {
        throw IllegalArgumentException("invalid grid")
    }
    let n = rows * cols
    if (start < 0 || start >= n || goal < 0 || goal >= n || walls[start] || walls[goal]) {
        throw IllegalArgumentException("invalid endpoint")
    }
    let parent = Array<Int64>(n, {i => -1})
    let queue = Array<Int64>(n, {i => -1})
    parent[start] = start
    queue[0] = start
    var head: Int64 = 0
    var tail: Int64 = 1
    let dr = [-1, 1, 0, 0]
    let dc = [0, 0, -1, 1]
    while (head < tail) {
        let u = queue[head]
        head += 1
        if (u == goal) { break }
        for (i in 0..4) {
            let r = u / cols + dr[i]
            let c = u % cols + dc[i]
            if (r >= 0 && r < rows && c >= 0 && c < cols) {
                let v = r * cols + c
                if (!walls[v] && parent[v] == -1) {
                    parent[v] = u
                    queue[tail] = v
                    tail += 1
                }
            }
        }
    }
    if (parent[goal] == -1) { return Array<Int64>(0, {i => 0}) }
    var size: Int64 = 1
    var v = goal
    while (v != start) { v = parent[v]; size += 1 }
    let path = Array<Int64>(size, {i => 0})
    v = goal
    var i = size - 1
    while (i >= 0) {
        path[i] = v
        v = parent[v]
        i -= 1
    }
    return path
}
main(): Int64 {
    let walls = [false, false, true, true, false, false, false, false, false]
    let path = shortestPath(3, 3, walls, 0, 8)
    println("Distance: ${path.size - 1}")
    for (v in path) { println("(${v / 3}, ${v % 3})") }
    return 0
}

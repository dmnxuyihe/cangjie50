package l_system_garden

struct Point {
    let x: Int64
    let y: Int64
    init(x: Int64, y: Int64) {
        this.x = x
        this.y = y
    }
}

func expand(depth: Int64): String {
    if (depth < 0 || depth > 3) {
        throw IllegalArgumentException("depth must be 0..3")
    }
    var word = "F"
    for (_ in 0..depth) {
        var next = ""
        for (c in word.toRuneArray()) {
            next += if (c == r'F') {
                "F+F-F-F+F"
            } else {
                c.toString()
            }
        }
        word = next
    }
    return word
}

func trace(word: String): Array<Point> {
    let commands = word.toRuneArray()
    let points = Array<Point>(commands.size + 1, {_ => Point(0, 0)})
    let dx = [1, 0, -1, 0]
    let dy = [0, 1, 0, -1]
    var dir: Int64 = 0
    var x: Int64 = 0
    var y: Int64 = 0
    var count: Int64 = 1
    for (c in commands) {
        match (c) {
            case r'F' =>
                x += dx[dir]
                y += dy[dir]
                points[count] = Point(x, y)
                count += 1
            case r'+' => dir = (dir + 1) % 4
            case r'-' => dir = (dir + 3) % 4
            case _ => throw IllegalArgumentException("invalid turtle command")
        }
    }
    return Array<Point>(count, {i => points[i]})
}

func render(points: Array<Point>): String {
    if (points.size == 0) {
        return ""
    }
    var minX = points[0].x
    var maxX = minX
    var minY = points[0].y
    var maxY = minY
    for (p in points) {
        if (p.x < minX) {
            minX = p.x
        }
        if (p.x > maxX) {
            maxX = p.x
        }
        if (p.y < minY) {
            minY = p.y
        }
        if (p.y > maxY) {
            maxY = p.y
        }
    }
    let width = maxX - minX + 1
    let height = maxY - minY + 1
    if (width > 200 || height > 200) {
        throw IllegalArgumentException("drawing too large")
    }
    let pixels = Array<Bool>(width * height, {_ => false})
    for (p in points) {
        pixels[(maxY - p.y) * width + p.x - minX] = true
    }
    var output = ""
    for (r in 0..height) {
        for (c in 0..width) {
            output += if (pixels[r * width + c]) {
                "#"
            } else {
                " "
            }
        }
        output += "\n"
    }
    return output
}

main(): Int64 {
    println("L-system curve, depth 2:")
    print(render(trace(expand(2))))
    return 0
}

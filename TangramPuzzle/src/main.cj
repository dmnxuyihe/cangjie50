package tangram_puzzle

struct Point {
    let x: Int64
    let y: Int64
    init(x: Int64, y: Int64) { this.x = x; this.y = y }
}
struct Placement {
    let piece: Int64
    let cells: Array<Int64>
    init(piece: Int64, cells: Array<Int64>) { this.piece = piece; this.cells = cells }
}
func transformed(poly: Array<Point>, rotation: Int64, mirror: Bool): Array<Point> {
    let result = Array<Point>(poly.size, {i => Point(0,0)})
    var minX: Int64 = 100
    var minY: Int64 = 100
    for (i in 0..poly.size) {
        var x = if (mirror) { -poly[i].x } else { poly[i].x }
        var y = poly[i].y
        for (j in 0..rotation) { let t = x; x = -y; y = t }
        result[i] = Point(x,y)
        if (x < minX) { minX = x }
        if (y < minY) { minY = y }
    }
    let originX = minX
    let originY = minY
    return Array<Point>(result.size, {i => Point(result[i].x - originX, result[i].y - originY)})
}
func contains(poly: Array<Point>, x6: Int64, y6: Int64): Bool {
    var positive = false
    var negative = false
    for (i in 0..poly.size) {
        let a = poly[i]
        let b = poly[(i + 1) % poly.size]
        let cross = (b.x - a.x) * (y6 - 6 * a.y) - (b.y - a.y) * (x6 - 6 * a.x)
        if (cross > 0) { positive = true }
        if (cross < 0) { negative = true }
        if (positive && negative) { return false }
    }
    return true
}
func candidates(): Array<Placement> {
    let large = [Point(0,0),Point(4,0),Point(2,2)]
    let medium = [Point(0,0),Point(2,0),Point(0,2)]
    let small = [Point(0,0),Point(2,0),Point(1,1)]
    let square = [Point(0,1),Point(1,0),Point(2,1),Point(1,2)]
    let parallel = [Point(0,0),Point(2,0),Point(3,1),Point(1,1)]
    let shapes = [large,large,medium,small,small,square,parallel]
    let sizes = [16,16,8,4,4,8,8]
    let all = Array<Placement>(1400, {i => Placement(-1, Array<Int64>(0, {j => 0}))})
    let dx = [3,5,3,1]
    let dy = [1,3,5,3]
    var count: Int64 = 0
    for (piece in 0..7) {
        for (orientation in 0..8) {
            let poly = transformed(shapes[piece], orientation % 4, orientation >= 4)
            for (tx in 0..5) {
                for (ty in 0..5) {
                    let shifted = Array<Point>(poly.size, {i => Point(poly[i].x + tx, poly[i].y + ty)})
                    var valid = true
                    for (v in shifted) {
                        if (v.x > 4 || v.y > 4) { valid = false; break }
                    }
                    if (!valid) { continue }
                    let cells = Array<Int64>(64, {i => 0})
                    var used: Int64 = 0
                    for (cell in 0..64) {
                        let x = (cell / 4) % 4
                        let y = cell / 16
                        let t = cell % 4
                        if (contains(shifted, x*6 + dx[t], y*6 + dy[t])) {
                            cells[used] = cell
                            used += 1
                        }
                    }
                    if (used == sizes[piece]) {
                        all[count] = Placement(piece, Array<Int64>(used, {i => cells[i]}))
                        count += 1
                    }
                }
            }
        }
    }
    return Array<Placement>(count, {i => all[i]})
}
func fits(p: Placement, occupied: Array<Int64>, used: Array<Bool>): Bool {
    if (used[p.piece]) { return false }
    for (c in p.cells) { if (occupied[c] != -1) { return false } }
    return true
}
func hasCell(p: Placement, cell: Int64): Bool {
    for (c in p.cells) { if (c == cell) { return true } }
    return false
}
func search(all: Array<Placement>, occupied: Array<Int64>, used: Array<Bool>, depth: Int64): Bool {
    if (depth == 7) {
        for (v in occupied) { if (v == -1) { return false } }
        return true
    }
    var target: Int64 = -1
    var best: Int64 = all.size + 1
    for (cell in 0..64) {
        if (occupied[cell] != -1) { continue }
        var count: Int64 = 0
        for (p in all) {
            if (hasCell(p, cell) && fits(p, occupied, used)) { count += 1 }
        }
        if (count == 0) { return false }
        if (count < best) { best = count; target = cell }
        if (best == 1) { break }
    }
    if (target == -1) { return false }
    for (p in all) {
        if (!hasCell(p,target) || !fits(p,occupied,used)) { continue }
        used[p.piece] = true
        for (c in p.cells) { occupied[c] = p.piece }
        if (search(all,occupied,used,depth+1)) { return true }
        used[p.piece] = false
        for (c in p.cells) { occupied[c] = -1 }
    }
    return false
}
func solve(): Array<Int64> {
    let occupied = Array<Int64>(64, {i => -1})
    let used = Array<Bool>(7, {i => false})
    if (search(candidates(),occupied,used,0)) { return occupied }
    return Array<Int64>(0, {i => -1})
}
main(): Int64 {
    let result = solve()
    if (result.size == 0) { println("No solution"); return 1 }
    for (row in 0..4) {
        var line = ""
        for (col in 0..4) {
            line += "["
            for (t in 0..4) { line += "${result[row*16+col*4+t]+1}" }
            line += "] "
        }
        println(line)
    }
    return 0
}

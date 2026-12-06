package water_jug_solver

struct State {
    let a: Int64
    let b: Int64
    let action: String
    init(a: Int64, b: Int64, action: String) {
        this.a = a
        this.b = b
        this.action = action
    }
}

func minValue(a: Int64, b: Int64): Int64 {
    return if (a < b) {
        a
    } else {
        b
    }
}

func nextStates(a: Int64, b: Int64, capA: Int64, capB: Int64): Array<State> {
    let ab = minValue(a, capB - b)
    let ba = minValue(b, capA - a)
    return [State(capA, b, "fill A"), State(a, capB, "fill B"), State(0, b, "empty A"), State(a, 0, "empty B"),
        State(a - ab, b + ab, "pour A->B"), State(a + ba, b - ba, "pour B->A")]
}

func solve(capA: Int64, capB: Int64, target: Int64): Array<State> {
    if (capA < 1 || capA > 100 || capB < 1 || capB > 100 || target < 0) {
        throw IllegalArgumentException("invalid capacity or target")
    }
    let width = capB + 1
    let size = (capA + 1) * width
    let parent = Array<Int64>(size, {_ => -1})
    let label = Array<String>(size, {_ => ""})
    let queue = Array<Int64>(size, {_ => 0})
    parent[0] = 0
    label[0] = "start"
    var head: Int64 = 0
    var tail: Int64 = 1
    var goal: Int64 = -1
    while (head < tail) {
        let current = queue[head]
        head += 1
        let a = current / width
        let b = current % width
        if (a == target || b == target) {
            goal = current
            break
        }
        for (s in nextStates(a, b, capA, capB)) {
            let id = s.a * width + s.b
            if (parent[id] >= 0) {
                continue
            }
            parent[id] = current
            label[id] = s.action
            queue[tail] = id
            tail += 1
        }
    }
    if (goal < 0) {
        return Array<State>(0, {_ => State(0, 0, "")})
    }
    let reverse = Array<State>(size, {_ => State(0, 0, "")})
    var count: Int64 = 0
    var id = goal
    while (true) {
        reverse[count] = State(id / width, id % width, label[id])
        count += 1
        if (id == 0) {
            break
        }
        id = parent[id]
    }
    let len = count
    return Array<State>(len, {i => reverse[len - 1 - i]})
}

main(): Int64 {
    let path = solve(3, 5, 4)
    if (path.size == 0) {
        println("No solution");
        return 1
    }
    println("Minimum operations: ${path.size - 1}")
    for (s in path) {
        println("${s.action}: (${s.a},${s.b})")
    }
    return 0
}

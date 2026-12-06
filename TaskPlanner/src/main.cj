package task_planner

struct Dependency {
    let before: Int64
    let after: Int64
    init(before: Int64, after: Int64) {
        this.before = before
        this.after = after
    }
}
func schedule(priorities: Array<Int64>, dependencies: Array<Dependency>): Array<Int64> {
    let n = priorities.size
    if (n > 1000) { throw IllegalArgumentException("too many tasks") }
    let incoming = Array<Int64>(n, {i => 0})
    let done = Array<Bool>(n, {i => false})
    let order = Array<Int64>(n, {i => -1})
    for (d in dependencies) {
        if (d.before < 0 || d.before >= n || d.after < 0 || d.after >= n) {
            throw IllegalArgumentException("invalid dependency")
        }
        incoming[d.after] += 1
    }
    for (step in 0..n) {
        var best: Int64 = -1
        for (i in 0..n) {
            if (!done[i] && incoming[i] == 0 && (best == -1 || priorities[i] > priorities[best])) {
                best = i
            }
        }
        if (best == -1) { throw IllegalArgumentException("cyclic dependencies") }
        order[step] = best
        done[best] = true
        for (d in dependencies) {
            if (d.before == best) { incoming[d.after] -= 1 }
        }
    }
    return order
}
main(): Int64 {
    let names = ["Design", "Implement", "Test", "Documentation"]
    let order = schedule([3, 5, 4, 2], [Dependency(0, 1), Dependency(1, 2)])
    for (i in order) { println(names[i]) }
    return 0
}

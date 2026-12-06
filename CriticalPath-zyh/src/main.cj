package critical_path

struct Edge {
    let from: Int64
    let to: Int64
    let duration: Int64
    init(from: Int64, to: Int64, duration: Int64) {
        this.from = from
        this.to = to
        this.duration = duration
    }
}
func analyze(n: Int64, edges: Array<Edge>): (Int64, Array<Int64>, Array<Int64>) {
    if (n <= 0 || n > 1000) { throw IllegalArgumentException("invalid node count") }
    let degree = Array<Int64>(n, {i => 0})
    let earliest = Array<Int64>(n, {i => 0})
    let order = Array<Int64>(n, {i => -1})
    for (e in edges) {
        if (e.from < 0 || e.from >= n || e.to < 0 || e.to >= n || e.duration < 0 || e.duration > 1000000) {
            throw IllegalArgumentException("invalid edge")
        }
        degree[e.to] += 1
    }
    var tail: Int64 = 0
    for (i in 0..n) {
        if (degree[i] == 0) { order[tail] = i; tail += 1 }
    }
    var head: Int64 = 0
    while (head < tail) {
        let u = order[head]
        head += 1
        for (e in edges) {
            if (e.from == u) {
                let t = earliest[u] + e.duration
                if (t > earliest[e.to]) { earliest[e.to] = t }
                degree[e.to] -= 1
                if (degree[e.to] == 0) { order[tail] = e.to; tail += 1 }
            }
        }
    }
    if (tail != n) { throw IllegalArgumentException("graph contains cycle") }
    var total: Int64 = 0
    for (v in earliest) { if (v > total) { total = v } }
    let duration = total
    let latest = Array<Int64>(n, {i => duration})
    var k = n - 1
    while (k >= 0) {
        let u = order[k]
        for (e in edges) {
            if (e.from == u && latest[e.to] - e.duration < latest[u]) {
                latest[u] = latest[e.to] - e.duration
            }
        }
        k -= 1
    }
    return (total, earliest, latest)
}
main(): Int64 {
    let edges = [Edge(0,1,3), Edge(0,2,2), Edge(1,3,4), Edge(2,3,1)]
    let (duration, earliest, latest) = analyze(4, edges)
    println("Duration: ${duration}")
    for (e in edges) {
        if (earliest[e.from] + e.duration == latest[e.to]) {
            println("Critical: ${e.from} -> ${e.to}")
        }
    }
    return 0
}

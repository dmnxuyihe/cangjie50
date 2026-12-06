package dijkstra_routes

class Routes {
    private let n: Int64
    private let weight: Array<Int64>
    public init(n: Int64) {
        if (n < 1 || n > 500) {
            throw IllegalArgumentException("invalid graph size")
        }
        this.n = n
        weight = Array<Int64>(n * n, {_ => -1})
    }
    public func connect(a: Int64, b: Int64, cost: Int64): Unit {
        if (a < 0 || a >= n || b < 0 || b >= n || cost < 0 || cost > 1000000000) {
            throw IllegalArgumentException("invalid edge")
        }
        let slot = a * n + b
        if (weight[slot] < 0 || cost < weight[slot]) {
            weight[slot] = cost
        }
    }
    public func distances(source: Int64): (Array<Int64>, Array<Int64>) {
        if (source < 0 || source >= n) {
            throw IllegalArgumentException("invalid source")
        }
        let dist = Array<Int64>(n, {_ => -1})
        let prev = Array<Int64>(n, {_ => -1})
        let seen = Array<Bool>(n, {_ => false})
        dist[source] = 0
        for (_ in 0..n) {
            var best: Int64 = -1
            for (i in 0..n) {
                if (!seen[i] && dist[i] >= 0 && (best == -1 || dist[i] < dist[best])) {
                    best = i
                }
            }
            if (best == -1) {
                break
            }
            seen[best] = true
            for (v in 0..n) {
                let w = weight[best * n + v]
                if (w >= 0 && !seen[v] && (dist[v] < 0 || dist[best] + w < dist[v])) {
                    dist[v] = dist[best] + w
                    prev[v] = best
                }
            }
        }
        return (dist, prev)
    }
    public func path(source: Int64, target: Int64): Array<Int64> {
        if (target < 0 || target >= n) {
            throw IllegalArgumentException("invalid target")
        }
        let (dist, prev) = distances(source)
        if (dist[target] < 0) {
            return Array<Int64>(0, {_ => 0})
        }
        let reversed = Array<Int64>(n, {_ => 0})
        var count: Int64 = 0
        var v = target
        while (v >= 0) {
            reversed[count] = v
            count += 1
            v = prev[v]
        }
        let size = count
        return Array<Int64>(size, {i => reversed[size - 1 - i]})
    }
}

main(): Int64 {
    let graph = Routes(5)
    graph.connect(0, 1, 7)
    graph.connect(0, 2, 2)
    graph.connect(2, 1, 1)
    graph.connect(1, 3, 3)
    let (distance, _) = graph.distances(0)
    println("Distance to 3: ${distance[3]}")
    for (v in graph.path(0, 3)) {
        print("${v} ")
    }
    println("")
    return 0
}

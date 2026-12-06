package max_flow_network

class Network {
    private let n: Int64
    private let capacity: Array<Int64>
    public init(n: Int64) {
        if (n < 2 || n > 200) {
            throw IllegalArgumentException("invalid graph size")
        }
        this.n = n
        capacity = Array<Int64>(n * n, {_ => 0})
    }
    public func edge(a: Int64, b: Int64, c: Int64): Unit {
        if (a < 0 || a >= n || b < 0 || b >= n || a == b || c < 0 || c > 1000000000 - capacity[a * n + b]) {
            throw IllegalArgumentException("invalid capacity")
        }
        capacity[a * n + b] += c
    }
    public func flow(source: Int64, sink: Int64): Int64 {
        if (source < 0 || source >= n || sink < 0 || sink >= n || source == sink) {
            throw IllegalArgumentException("invalid endpoints")
        }
        let residual = Array<Int64>(n * n, {i => capacity[i]})
        var total: Int64 = 0
        while (true) {
            let parent = Array<Int64>(n, {_ => -1})
            let q = Array<Int64>(n, {_ => 0})
            parent[source] = source
            q[0] = source
            var head: Int64 = 0
            var tail: Int64 = 1
            while (head < tail && parent[sink] < 0) {
                let u = q[head]
                head += 1
                for (v in 0..n) {
                    if (parent[v] < 0 && residual[u * n + v] > 0) {
                        parent[v] = u
                        q[tail] = v
                        tail += 1
                    }
                }
            }
            if (parent[sink] < 0) {
                break
            }
            var amount: Int64 = 1000000000000
            var v = sink
            while (v != source) {
                let u = parent[v]
                if (residual[u * n + v] < amount) {
                    amount = residual[u * n + v]
                }
                v = u
            }
            v = sink
            while (v != source) {
                let u = parent[v]
                residual[u * n + v] -= amount
                residual[v * n + u] += amount
                v = u
            }
            total += amount
        }
        return total
    }
}

main(): Int64 {
    let g = Network(4)
    g.edge(0, 1, 3)
    g.edge(0, 2, 2)
    g.edge(1, 2, 1)
    g.edge(1, 3, 2)
    g.edge(2, 3, 3)
    println("Maximum flow: ${g.flow(0, 3)}")
    return 0
}

package disjoint_set_lab

class DisjointSet {
    private let parent: Array<Int64>
    private let sizes: Array<Int64>
    private var components: Int64

    public init(n: Int64) {
        if (n < 0 || n > 1000000) {
            throw IllegalArgumentException("invalid size")
        }
        parent = Array<Int64>(n, {i => i})
        sizes = Array<Int64>(n, {_ => 1})
        components = n
    }

    public func find(x: Int64): Int64 {
        if (x < 0 || x >= parent.size) {
            throw IllegalArgumentException("invalid node")
        }
        var root = x
        while (parent[root] != root) {
            root = parent[root]
        }
        var node = x
        while (node != root) {
            let next = parent[node]
            parent[node] = root
            node = next
        }
        return root
    }

    public func unite(a: Int64, b: Int64): Bool {
        var x = find(a)
        var y = find(b)
        if (x == y) {
            return false
        }
        if (sizes[x] < sizes[y]) {
            let old = x
            x = y
            y = old
        }
        parent[y] = x
        sizes[x] += sizes[y]
        components -= 1
        return true
    }

    public func connected(a: Int64, b: Int64): Bool {
        return find(a) == find(b)
    }
    public func sizeOf(a: Int64): Int64 {
        return sizes[find(a)]
    }
    public func count(): Int64 {
        return components
    }
}

main(): Int64 {
    let groups = DisjointSet(6)
    groups.unite(0, 1)
    groups.unite(2, 3)
    groups.unite(1, 2)
    println("0 and 3 connected: ${groups.connected(0, 3)}")
    println("Component size: ${groups.sizeOf(0)}, total components: ${groups.count()}")
    return 0
}

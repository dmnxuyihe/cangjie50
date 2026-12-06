package minimum_spanning_forest

struct Edge {
    let a: Int64
    let b: Int64
    let weight: Int64
    init(a: Int64, b: Int64, weight: Int64) {
        this.a = a
        this.b = b
        this.weight = weight
    }
}

func root(parent: Array<Int64>, v: Int64): Int64 {
    var x = v
    while (parent[x] != x) {
        parent[x] = parent[parent[x]]
        x = parent[x]
    }
    return x
}

func forest(n: Int64, edges: Array<Edge>): (Int64, Array<Edge>) {
    if (n < 0 || n > 10000 || edges.size > 10000) {
        throw IllegalArgumentException("graph too large")
    }
    let sorted = Array<Edge>(edges.size, {i => edges[i]})
    for (e in sorted) {
        if (e.a < 0 || e.a >= n || e.b < 0 || e.b >= n || e.weight < -1000000000 || e.weight > 1000000000) {
            throw IllegalArgumentException("invalid edge")
        }
    }
    for (i in 1..sorted.size) {
        let e = sorted[i]
        var j = i
        while (j > 0 && sorted[j - 1].weight > e.weight) {
            sorted[j] = sorted[j - 1]
            j -= 1
        }
        sorted[j] = e
    }
    let parent = Array<Int64>(n, {i => i})
    let selected = Array<Edge>(edges.size, {i => edges[i]})
    var count: Int64 = 0
    var cost: Int64 = 0
    for (e in sorted) {
        let a = root(parent, e.a)
        let b = root(parent, e.b)
        if (a != b) {
            parent[a] = b
            cost += e.weight
            selected[count] = e
            count += 1
        }
    }
    return (cost, Array<Edge>(count, {i => selected[i]}))
}

main(): Int64 {
    let (cost, edges) = forest(4, [Edge(0, 1, 4), Edge(0, 2, 1), Edge(1, 2, 2), Edge(1, 3, 5), Edge(2, 3, 3)])
    println("Minimum network cost: ${cost}")
    for (e in edges) {
        println("${e.a}--${e.b}: ${e.weight}")
    }
    return 0
}

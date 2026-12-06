package fenwick_ledger

class Fenwick {
    private let tree: Array<Int64>
    public init(n: Int64) {
        if (n < 0 || n > 1000000) {
            throw IllegalArgumentException("invalid length")
        }
        tree = Array<Int64>(n + 1, {_ => 0})
    }
    public func add(index: Int64, delta: Int64): Unit {
        if (index < 0 || index >= tree.size - 1) {
            throw IllegalArgumentException("invalid index")
        }
        var i = index + 1
        while (i < tree.size) {
            tree[i] += delta
            i += i & (-i)
        }
    }
    public func prefix(end: Int64): Int64 {
        if (end < 0 || end >= tree.size) {
            throw IllegalArgumentException("invalid endpoint")
        }
        var i = end
        var sum: Int64 = 0
        while (i > 0) {
            sum += tree[i]
            i -= i & (-i)
        }
        return sum
    }
    public func range(start: Int64, end: Int64): Int64 {
        if (start > end) {
            throw IllegalArgumentException("reversed interval")
        }
        return prefix(end) - prefix(start)
    }
}

main(): Int64 {
    let ledger = Fenwick(7)
    let costs = [18, 25, 0, 42, 16, 8, 12]
    for (i in 0..costs.size) {
        ledger.add(i, costs[i])
    }
    println("Week total: ${ledger.prefix(7)}")
    ledger.add(3, -10)
    println("Days 3-5 after refund: ${ledger.range(2, 5)}")
    return 0
}

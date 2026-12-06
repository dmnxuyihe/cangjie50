package bloom_filter_lab

class BloomFilter {
    private let bits: Array<Bool>
    private let rounds: Int64
    public init(capacity: Int64, rounds: Int64) {
        if (capacity < 2 || capacity > 1000000 || rounds < 1 || rounds > 16) {
            throw IllegalArgumentException("invalid filter configuration")
        }
        bits = Array<Bool>(capacity, {_ => false})
        this.rounds = rounds
    }
    private func hashes(value: String): (Int64, Int64) {
        var a: Int64 = 0
        var b: Int64 = 1
        for (byte in value.toArray()) {
            a = (a * 31 + Int64(byte)) % bits.size
            b = (b * 131 + Int64(byte)) % (bits.size - 1)
        }
        return (a, b + 1)
    }
    public func insert(value: String): Unit {
        let (a, b) = hashes(value)
        for (i in 0..rounds) {
            bits[(a + i * b) % bits.size] = true
        }
    }
    public func mightContain(value: String): Bool {
        let (a, b) = hashes(value)
        for (i in 0..rounds) {
            if (!bits[(a + i * b) % bits.size]) {
                return false
            }
        }
        return true
    }
    public func occupied(): Int64 {
        var total: Int64 = 0
        for (bit in bits) {
            if (bit) {
                total += 1
            }
        }
        return total
    }
}

main(): Int64 {
    let filter = BloomFilter(97, 3)
    for (word in ["cangjie", "compiler", "仓颉"]) {
        filter.insert(word)
    }
    for (word in ["cangjie", "仓颉", "python"]) {
        println("${word}: possibly present = ${filter.mightContain(word)}")
    }
    println("Occupied slots: ${filter.occupied()}/97")
    return 0
}

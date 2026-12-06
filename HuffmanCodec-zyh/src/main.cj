package huffman_codec

class Codec {
    private let weights: Array<Int64>
    private let left: Array<Int64>
    private let right: Array<Int64>
    private let parent: Array<Int64>
    private let codes: Array<String>
    private let n: Int64
    private let root: Int64
    public init(frequencies: Array<Int64>) {
        if (frequencies.size == 0 || frequencies.size > 256) { throw IllegalArgumentException("invalid alphabet") }
        n = frequencies.size
        let size = n * 2 - 1
        weights = Array<Int64>(size, {i => 0})
        left = Array<Int64>(size, {i => -1})
        right = Array<Int64>(size, {i => -1})
        parent = Array<Int64>(size, {i => -1})
        codes = Array<String>(n, {i => ""})
        root = size - 1
        for (i in 0..n) {
            if (frequencies[i] <= 0 || frequencies[i] > 1000000) { throw IllegalArgumentException("invalid weight") }
            weights[i] = frequencies[i]
        }
        for (i in n..size) {
            var a: Int64 = -1
            var b: Int64 = -1
            for (j in 0..i) {
                if (parent[j] != -1) { continue }
                if (a == -1 || weights[j] < weights[a]) { b = a; a = j }
                else if (b == -1 || weights[j] < weights[b]) { b = j }
            }
            parent[a] = i
            parent[b] = i
            left[i] = a
            right[i] = b
            weights[i] = weights[a] + weights[b]
        }
        for (i in 0..n) {
            var v = i
            var code = ""
            while (parent[v] != -1) {
                let p = parent[v]
                code = (if (left[p] == v) { "0" } else { "1" }) + code
                v = p
            }
            codes[i] = if (n == 1) { "0" } else { code }
        }
    }
    public func code(symbol: Int64): String {
        if (symbol < 0 || symbol >= n) { throw IllegalArgumentException("unknown symbol") }
        return codes[symbol]
    }
    public func encode(symbols: Array<Int64>): String {
        var result = ""
        for (s in symbols) { result += code(s) }
        return result
    }
    public func decode(bits: Array<Int64>): Array<Int64> {
        let result = Array<Int64>(bits.size, {i => 0})
        var count: Int64 = 0
        var v = root
        for (bit in bits) {
            if (bit != 0 && bit != 1) { throw IllegalArgumentException("invalid bit") }
            if (n == 1) {
                if (bit != 0) { throw IllegalArgumentException("invalid bit") }
                result[count] = 0
                count += 1
                continue
            }
            v = if (bit == 0) { left[v] } else { right[v] }
            if (v < n) {
                result[count] = v
                count += 1
                v = root
            }
        }
        if (v != root) { throw IllegalArgumentException("incomplete code") }
        return Array<Int64>(count, {i => result[i]})
    }
}
main(): Int64 {
    let codec = Codec([5, 2, 1])
    for (i in 0..3) { println("${i}: ${codec.code(i)}") }
    println(codec.encode([0, 1, 2]))
    return 0
}

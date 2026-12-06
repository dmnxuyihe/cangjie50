package prefix_trie

class Trie {
    private let links: Array<Int64>
    private let terminal: Array<Bool>
    private var used: Int64 = 1
    public init(capacity: Int64) {
        if (capacity < 1 || capacity > 100000) {
            throw IllegalArgumentException("invalid capacity")
        }
        links = Array<Int64>(capacity * 26, {_ => -1})
        terminal = Array<Bool>(capacity, {_ => false})
    }
    private func letters(word: String): Array<UInt8> {
        let data = word.toArray()
        if (data.size > 64) {
            throw IllegalArgumentException("word too long")
        }
        for (b in data) {
            if (b < 97 || b > 122) {
                throw IllegalArgumentException("lowercase ASCII only")
            }
        }
        return data
    }
    public func insert(word: String): Bool {
        let data = letters(word)
        var node: Int64 = 0
        var needed: Int64 = 0
        for (i in 0..data.size) {
            let slot = node * 26 + Int64(data[i]) - 97
            if (links[slot] == -1) {
                needed = data.size - i
                break
            }
            node = links[slot]
        }
        if (needed > terminal.size - used) {
            throw IllegalArgumentException("node pool exhausted")
        }
        node = 0
        for (b in data) {
            let slot = node * 26 + Int64(b) - 97
            if (links[slot] == -1) {
                links[slot] = used
                used += 1
            }
            node = links[slot]
        }
        if (terminal[node]) {
            return false
        }
        terminal[node] = true
        return true
    }
    private func locate(word: String): Int64 {
        var node: Int64 = 0
        for (b in letters(word)) {
            node = links[node * 26 + Int64(b) - 97]
            if (node == -1) {
                return -1
            }
        }
        return node
    }
    public func contains(word: String): Bool {
        let node = locate(word)
        return node >= 0 && terminal[node]
    }
    private func collect(node: Int64, prefix: String): String {
        var result = if (terminal[node]) {
            prefix + "\n"
        } else {
            ""
        }
        for (i in 0..26) {
            let child = links[node * 26 + i]
            if (child >= 0) {
                result += collect(child, prefix + String.fromUtf8([UInt8(i + 97)]))
            }
        }
        return result
    }
    private func countFrom(node: Int64): Int64 {
        var count: Int64 = if (terminal[node]) {
            1
        } else {
            0
        }
        for (i in 0..26) {
            let child = links[node * 26 + i]
            if (child >= 0) {
                count += countFrom(child)
            }
        }
        return count
    }
    public func prefixCount(prefix: String): Int64 {
        let node = locate(prefix)
        return if (node < 0) {
            0
        } else {
            countFrom(node)
        }
    }
    public func complete(prefix: String): String {
        let node = locate(prefix)
        if (node < 0) {
            return ""
        }
        return collect(node, prefix)
    }
}

main(): Int64 {
    let trie = Trie(128)
    for (w in ["car", "cart", "cat", "dog", "door"]) {
        trie.insert(w)
    }
    println("Autocomplete for ca:")
    print(trie.complete("ca"))
    return 0
}

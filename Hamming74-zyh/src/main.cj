package hamming74

func bit(word: Int64, pos: Int64): Int64 {
    return (word >> (pos - 1)) & 1
}

func encode(data: Int64): Int64 {
    if (data < 0 || data > 15) {
        throw IllegalArgumentException("four-bit data required")
    }
    var word = ((data & 1) << 2) | ((data & 2) << 3) | ((data & 4) << 3) | ((data & 8) << 3)
    let p1 = bit(word, 3) ^ bit(word, 5) ^ bit(word, 7)
    let p2 = bit(word, 3) ^ bit(word, 6) ^ bit(word, 7)
    let p4 = bit(word, 5) ^ bit(word, 6) ^ bit(word, 7)
    word = word | p1 | (p2 << 1) | (p4 << 3)
    return word
}

func decode(received: Int64): (Int64, Int64) {
    if (received < 0 || received > 127) {
        throw IllegalArgumentException("seven-bit word required")
    }
    let p1 = bit(received, 1) ^ bit(received, 3) ^ bit(received, 5) ^ bit(received, 7)
    let p2 = bit(received, 2) ^ bit(received, 3) ^ bit(received, 6) ^ bit(received, 7)
    let p4 = bit(received, 4) ^ bit(received, 5) ^ bit(received, 6) ^ bit(received, 7)
    let syndrome = p1 + 2 * p2 + 4 * p4
    let word = if (syndrome == 0) {
        received
    } else {
        received ^ (1 << (syndrome - 1))
    }
    let data = bit(word, 3) + 2 * bit(word, 5) + 4 * bit(word, 6) + 8 * bit(word, 7)
    return (data, syndrome)
}

main(): Int64 {
    let original = 11
    let encoded = encode(original)
    let received = encoded ^ (1 << 4)
    let (decoded, position) = decode(received)
    println("Data ${original}, encoded ${encoded}, received ${received}")
    println("Corrected position ${position}; decoded ${decoded}")
    return 0
}

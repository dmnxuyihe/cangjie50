package base64_codec

let alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/".toArray()

func encode(data: Array<UInt8>): String {
    let output = Array<UInt8>(((data.size + 2) / 3) * 4, {_ => 61})
    var pos: Int64 = 0
    var i: Int64 = 0
    while (i < data.size) {
        let a = Int64(data[i])
        let b = if (i + 1 < data.size) {
            Int64(data[i + 1])
        } else {
            0
        }
        let c = if (i + 2 < data.size) {
            Int64(data[i + 2])
        } else {
            0
        }
        let v = (a << 16) | (b << 8) | c
        output[pos] = alphabet[(v >> 18) & 63]
        output[pos + 1] = alphabet[(v >> 12) & 63]
        if (i + 1 < data.size) {
            output[pos + 2] = alphabet[(v >> 6) & 63]
        }
        if (i + 2 < data.size) {
            output[pos + 3] = alphabet[v & 63]
        }
        pos += 4
        i += 3
    }
    return String.fromUtf8(output)
}

func digit(b: UInt8): Int64 {
    for (i in 0..64) {
        if (alphabet[i] == b) {
            return i
        }
    }
    throw IllegalArgumentException("invalid base64 character")
}

func decode(text: String): Array<UInt8> {
    let data = text.toArray()
    if (data.size % 4 != 0) {
        throw IllegalArgumentException("invalid length")
    }
    let output = Array<UInt8>(data.size / 4 * 3, {_ => 0})
    var n: Int64 = 0
    var i: Int64 = 0
    while (i < data.size) {
        let a = digit(data[i])
        let b = digit(data[i + 1])
        let last = i + 4 == data.size
        let pad2 = data[i + 2] == 61
        let pad3 = data[i + 3] == 61
        if ((pad2 || pad3) && !last || (pad2 && !pad3)) {
            throw IllegalArgumentException("invalid padding")
        }
        let c = if (pad2) {
            0
        } else {
            digit(data[i + 2])
        }
        let d = if (pad3) {
            0
        } else {
            digit(data[i + 3])
        }
        if ((pad2 && (b & 15) != 0) || (pad3 && !pad2 && (c & 3) != 0)) {
            throw IllegalArgumentException("noncanonical padding bits")
        }
        let v = (a << 18) | (b << 12) | (c << 6) | d
        output[n] = UInt8((v >> 16) & 255)
        n += 1
        if (!pad2) {
            output[n] = UInt8((v >> 8) & 255)
            n += 1
        }
        if (!pad3) {
            output[n] = UInt8(v & 255)
            n += 1
        }
        i += 4
    }
    return Array<UInt8>(n, {j => output[j]})
}

main(): Int64 {
    let encoded = encode("仓颉".toArray())
    println(encoded)
    println(String.fromUtf8(decode(encoded)))
    return 0
}

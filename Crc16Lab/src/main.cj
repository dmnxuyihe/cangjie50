package crc16_lab

func crc16(data: Array<UInt8>): Int64 {
    var crc: Int64 = 0xffff
    for (b in data) {
        crc = crc ^ (Int64(b) << 8)
        for (_ in 0..8) {
            crc = if ((crc & 0x8000) != 0) {
                ((crc << 1) ^ 0x1021) & 0xffff
            } else {
                (crc << 1) & 0xffff
            }
        }
    }
    return crc
}

func appendCrc(data: Array<UInt8>): Array<UInt8> {
    let checksum = crc16(data)
    let frame = Array<UInt8>(data.size + 2, {_ => 0})
    for (i in 0..data.size) {
        frame[i] = data[i]
    }
    frame[data.size] = UInt8(checksum >> 8)
    frame[data.size + 1] = UInt8(checksum & 255)
    return frame
}

func valid(frame: Array<UInt8>): Bool {
    return frame.size >= 2 && crc16(frame) == 0
}

main(): Int64 {
    let frame = appendCrc("123456789".toArray())
    println("CRC-16: ${crc16("123456789".toArray())} (decimal)")
    println("Valid: ${valid(frame)}")
    frame[0] = frame[0] ^ 1
    println("After one-bit error: ${valid(frame)}")
    return 0
}

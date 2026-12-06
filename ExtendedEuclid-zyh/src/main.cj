package extended_euclid

func extended(a: Int64, b: Int64): (Int64, Int64, Int64) {
    if (a < -1000000000 || a > 1000000000 || b < -1000000000 || b > 1000000000) {
        throw IllegalArgumentException("input out of range")
    }
    var r0 = if (a < 0) {
        -a
    } else {
        a
    }
    var r1 = if (b < 0) {
        -b
    } else {
        b
    }
    var x0: Int64 = 1
    var x1: Int64 = 0
    var y0: Int64 = 0
    var y1: Int64 = 1
    while (r1 != 0) {
        let q = r0 / r1
        let r = r0 - q * r1
        let x = x0 - q * x1
        let y = y0 - q * y1
        r0 = r1
        r1 = r
        x0 = x1
        x1 = x
        y0 = y1
        y1 = y
    }
    return (r0, if (a < 0) {
            -x0
        } else {
            x0
        }, if (b < 0) {
            -y0
        } else {
            y0
        })
}

func inverse(a: Int64, m: Int64): Int64 {
    if (m <= 1) {
        throw IllegalArgumentException("invalid modulus")
    }
    let (g, x, _) = extended(a, m)
    if (g != 1) {
        throw IllegalArgumentException("no modular inverse")
    }
    return (x % m + m) % m
}

main(): Int64 {
    let (g, x, y) = extended(240, 46)
    println("240 * ${x} + 46 * ${y} = ${g}")
    println("Inverse of 7 modulo 26: ${inverse(7, 26)}")
    return 0
}

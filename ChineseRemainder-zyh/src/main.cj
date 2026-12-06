package chinese_remainder

func normalize(x: Int64, m: Int64): Int64 {
    return (x % m + m) % m
}

func gcdCoefficient(a: Int64, b: Int64): (Int64, Int64) {
    var r0 = a
    var r1 = b
    var s0: Int64 = 1
    var s1: Int64 = 0
    while (r1 != 0) {
        let q = r0 / r1
        let r = r0 - q * r1
        let s = s0 - q * s1
        r0 = r1
        r1 = r
        s0 = s1
        s1 = s
    }
    return (r0, s0)
}

func solve(remainders: Array<Int64>, moduli: Array<Int64>): (Int64, Int64) {
    if (remainders.size != moduli.size) {
        throw IllegalArgumentException("length mismatch")
    }
    var value: Int64 = 0
    var period: Int64 = 1
    for (i in 0..moduli.size) {
        let m = moduli[i]
        if (m < 1 || m > 1000000) {
            throw IllegalArgumentException("invalid modulus")
        }
        let target = normalize(remainders[i], m)
        let (g, coef) = gcdCoefficient(period, m)
        let difference = target - value
        if (difference % g != 0) {
            throw IllegalArgumentException("inconsistent congruences")
        }
        let factor = m / g
        if (period > 1000000000000 / factor) {
            throw IllegalArgumentException("period too large")
        }
        let k = normalize(normalize(difference / g, factor) * normalize(coef, factor), factor)
        value += period * k
        period *= factor
        value = normalize(value, period)
    }
    return (value, period)
}

main(): Int64 {
    let (x, period) = solve([2, 3, 2], [3, 5, 7])
    println("Sunzi problem: x = ${x} + ${period}k")
    return 0
}

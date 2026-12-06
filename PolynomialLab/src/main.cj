package polynomial_lab

func evaluate(coeff: Array<Int64>, x: Int64): Int64 {
    if (coeff.size > 11 || x < -10 || x > 10) {
        throw IllegalArgumentException("input out of range")
    }
    var result: Int64 = 0
    var i = coeff.size - 1
    while (i >= 0) {
        if (coeff[i] < -10000000 || coeff[i] > 10000000) {
            throw IllegalArgumentException("coefficient out of range")
        }
        result = result * x + coeff[i]
        i -= 1
    }
    return result
}

func derivative(coeff: Array<Int64>): Array<Int64> {
    if (coeff.size > 11) {
        throw IllegalArgumentException("degree too large")
    }
    for (c in coeff) {
        if (c < -1000000 || c > 1000000) {
            throw IllegalArgumentException("coefficient out of range")
        }
    }
    if (coeff.size <= 1) {
        return [0]
    }
    return Array<Int64>(coeff.size - 1, {i => (i + 1) * coeff[i + 1]})
}

main(): Int64 {
    let p = [-1, 2, 3, 4]
    let x = 2
    println("p(x)=4x^3+3x^2+2x-1")
    println("p(2)=${evaluate(p, x)}, p'(2)=${evaluate(derivative(p), x)}")
    return 0
}

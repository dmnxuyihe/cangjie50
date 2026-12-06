package rational_calculator

func absValue(x: Int64): Int64 {
    return if (x < 0) {
        -x
    } else {
        x
    }
}

func gcd(a: Int64, b: Int64): Int64 {
    var x = absValue(a)
    var y = absValue(b)
    while (y != 0) {
        let r = x % y;
        x = y
        y = r
    }
    return x
}

struct Fraction {
    let numerator: Int64
    let denominator: Int64
    init(n: Int64, d: Int64) {
        let limit: Int64 = 2000000000000000000
        if (d == 0 || n < -limit || n > limit || d < -limit || d > limit) {
            throw IllegalArgumentException("invalid fraction")
        }
        let g = gcd(n, d)
        let sign = if (d < 0) {
            -1
        } else {
            1
        }
        numerator = n / g * sign
        denominator = d / g * sign
        if (absValue(numerator) > 1000000000 || denominator > 1000000000) {
            throw IllegalArgumentException("fraction out of range")
        }
    }
    func add(other: Fraction): Fraction {
        return Fraction(numerator * other.denominator + other.numerator * denominator, denominator * other.denominator)
    }
    func subtract(other: Fraction): Fraction {
        return Fraction(numerator * other.denominator - other.numerator * denominator, denominator * other.denominator)
    }
    func multiply(other: Fraction): Fraction {
        return Fraction(numerator * other.numerator, denominator * other.denominator)
    }
    func divide(other: Fraction): Fraction {
        return Fraction(numerator * other.denominator, denominator * other.numerator)
    }
    func display(): String {
        return "${numerator}/${denominator}"
    }
}

main(): Int64 {
    let a = Fraction(1, 3)
    let b = Fraction(1, 6)
    println("${a.display()} + ${b.display()} = ${a.add(b).display()}")
    println("${a.display()} / ${b.display()} = ${a.divide(b).display()}")
    return 0
}

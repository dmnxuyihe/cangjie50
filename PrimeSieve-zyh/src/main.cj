package prime_sieve

func primes(limit: Int64): Array<Int64> {
    if (limit < 0 || limit > 1000000) {
        throw IllegalArgumentException("invalid limit")
    }
    let composite = Array<Bool>(limit + 1, {_ => false})
    var p: Int64 = 2
    while (p * p <= limit) {
        if (!composite[p]) {
            var multiple = p * p
            while (multiple <= limit) {
                composite[multiple] = true
                multiple += p
            }
        }
        p += 1
    }
    let result = Array<Int64>(limit, {_ => 0})
    var count: Int64 = 0
    for (i in 2..(limit + 1)) {
        if (!composite[i]) {
            result[count] = i
            count += 1
        }
    }
    return Array<Int64>(count, {i => result[i]})
}

func histogram(limit: Int64, width: Int64): Array<Int64> {
    if (width < 1 || width > 1000000) {
        throw IllegalArgumentException("invalid bin width")
    }
    let values = primes(limit)
    let bins = Array<Int64>(limit / width + 1, {_ => 0})
    for (p in values) {
        bins[p / width] += 1
    }
    return bins
}

main(): Int64 {
    let values = primes(100)
    println("Primes <= 100: ${values.size}")
    let bins = histogram(100, 10)
    for (i in 0..bins.size) {
        println("${i * 10}..${i * 10 + 9}: ${bins[i]}")
    }
    return 0
}

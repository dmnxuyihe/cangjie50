package concurrent_task_pool

func square(value: Int64): Int64 {
    if (value < -1000000 || value > 1000000) {
        throw IllegalArgumentException("value out of range")
    }
    return value * value
}

func parallelSquares(values: Array<Int64>, workers: Int64): Array<Int64> {
    if (workers <= 0 || workers > 32) { throw IllegalArgumentException("invalid worker count") }
    let result = Array<Int64>(values.size, {i => 0})
    var offset: Int64 = 0
    while (offset < values.size) {
        let count = if (values.size - offset < workers) { values.size - offset } else { workers }
        let start = offset
        let futures = Array<Future<Int64>>(count, {i =>
            let value = values[start + i]
            spawn { square(value) }
        })
        for (i in 0..count) {
            result[offset + i] = futures[i].get()
        }
        offset += count
    }
    return result
}

main(): Int64 {
    let values = [1, 2, 3, 4, 5, 6]
    let results = parallelSquares(values, 2)
    for (i in 0..values.size) { println("${values[i]} -> ${results[i]}") }
    return 0
}

package sliding_window_stats

func peaks(data: Array<Int64>, width: Int64): Array<Int64> {
    if (width < 1 || width > data.size) {
        throw IllegalArgumentException("invalid window")
    }
    let q = Array<Int64>(data.size, {_ => 0})
    let result = Array<Int64>(data.size - width + 1, {_ => 0})
    var head: Int64 = 0
    var tail: Int64 = 0
    for (i in 0..data.size) {
        while (head < tail && q[head] <= i - width) {
            head += 1
        }
        while (head < tail && data[q[tail - 1]] <= data[i]) {
            tail -= 1
        }
        q[tail] = i
        tail += 1
        if (i >= width - 1) {
            result[i - width + 1] = data[q[head]]
        }
    }
    return result
}

main(): Int64 {
    let data = [5, 3, 8, 2, 4, 9, 1]
    println("Peak over each three-sample interval:")
    for (v in peaks(data, 3)) {
        print("${v} ")
    }
    println("")
    return 0
}

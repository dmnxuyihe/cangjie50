package knapsack_planner

struct Item {
    let weight: Int64
    let value: Int64
    init(weight: Int64, value: Int64) {
        if (weight <= 0 || value < 0 || value > 1000000000) {
            throw IllegalArgumentException("invalid item")
        }
        this.weight = weight
        this.value = value
    }
}

func pack(items: Array<Item>, capacity: Int64): (Int64, Array<Int64>) {
    if (capacity < 0 || capacity > 10000 || items.size > 200) {
        throw IllegalArgumentException("problem too large")
    }
    let width = capacity + 1
    let dp = Array<Int64>((items.size + 1) * width, {_ => 0})
    for (i in 1..(items.size + 1)) {
        let item = items[i - 1]
        for (w in 0..width) {
            let skip = dp[(i - 1) * width + w]
            var best = skip
            if (w >= item.weight) {
                let take = dp[(i - 1) * width + w - item.weight] + item.value
                if (take > best) {
                    best = take
                }
            }
            dp[i * width + w] = best
        }
    }
    let chosen = Array<Int64>(items.size, {_ => -1})
    var count: Int64 = 0
    var i = items.size
    var w = capacity
    while (i > 0) {
        if (dp[i * width + w] != dp[(i - 1) * width + w]) {
            chosen[count] = i - 1
            count += 1
            w -= items[i - 1].weight
        }
        i -= 1
    }
    let len = count
    return (dp[items.size * width + capacity], Array<Int64>(len, {j => chosen[len - 1 - j]}))
}

main(): Int64 {
    let items = [Item(2, 6), Item(3, 10), Item(4, 12)]
    let (value, chosen) = pack(items, 5)
    println("Best value: ${value}")
    for (i in chosen) {
        println("Select item ${i} (weight ${items[i].weight})")
    }
    return 0
}

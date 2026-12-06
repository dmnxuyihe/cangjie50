package interval_scheduler

struct Activity {
    let name: String
    let start: Int64
    let end: Int64
    init(name: String, start: Int64, end: Int64) {
        if (start < 0 || end <= start) {
            throw IllegalArgumentException("invalid interval")
        }
        this.name = name
        this.start = start
        this.end = end
    }
}

func choose(activities: Array<Activity>): Array<Activity> {
    let sorted = Array<Activity>(activities.size, {i => activities[i]})
    for (i in 1..sorted.size) {
        let item = sorted[i]
        var j = i
        while (j > 0 && sorted[j - 1].end > item.end) {
            sorted[j] = sorted[j - 1]
            j -= 1
        }
        sorted[j] = item
    }
    let selected = Array<Activity>(sorted.size, {i => sorted[i]})
    var count: Int64 = 0
    var end: Int64 = 0
    for (a in sorted) {
        if (a.start >= end) {
            selected[count] = a
            count += 1
            end = a.end
        }
    }
    return Array<Activity>(count, {i => selected[i]})
}

main(): Int64 {
    let activities = [Activity("Talk A", 0, 4), Activity("Talk B", 1, 2), Activity("Talk C", 2, 3),
        Activity("Talk D", 3, 5)]
    let result = choose(activities)
    println("Maximum non-overlapping talks: ${result.size}")
    for (a in result) {
        println("${a.name}: [${a.start},${a.end})")
    }
    return 0
}

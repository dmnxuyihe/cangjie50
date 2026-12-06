package stable_merge_sort

struct Record {
    let score: Int64
    let id: String
    init(score: Int64, id: String) {
        this.score = score
        this.id = id
    }
}

func sortRange(data: Array<Record>, buffer: Array<Record>, start: Int64, end: Int64): Unit {
    if (end - start <= 1) {
        return
    }
    let mid = start + (end - start) / 2
    sortRange(data, buffer, start, mid)
    sortRange(data, buffer, mid, end)
    var left = start
    var right = mid
    for (i in start..end) {
        if (left < mid && (right == end || data[left].score <= data[right].score)) {
            buffer[i] = data[left]
            left += 1
        } else {
            buffer[i] = data[right]
            right += 1
        }
    }
    for (i in start..end) {
        data[i] = buffer[i]
    }
}

func sortRecords(input: Array<Record>): Array<Record> {
    let data = Array<Record>(input.size, {i => input[i]})
    let buffer = Array<Record>(input.size, {i => input[i]})
    sortRange(data, buffer, 0, data.size)
    return data
}

main(): Int64 {
    let scores = [Record(80, "A"), Record(60, "B"), Record(80, "C"), Record(70, "D")]
    for (r in sortRecords(scores)) {
        println("${r.id}: ${r.score}")
    }
    return 0
}

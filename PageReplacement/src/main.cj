package page_replacement

enum Policy {
    FIFO | LRU | OPT
}

func countFaults(sequence: Array<Int64>, capacity: Int64, policy: Policy): Int64 {
    if (capacity <= 0) {
        throw IllegalArgumentException("capacity must be positive")
    }
    let pages = Array<Int64>(capacity, repeat: 0)
    let ages = Array<Int64>(capacity, repeat: 0)
    var used: Int64 = 0
    var faults: Int64 = 0
    for (i in 0..sequence.size) {
        let page = sequence[i]
        var slot: Int64 = -1
        for (j in 0..used) {
            if (pages[j] == page) {
                slot = j
                break
            }
        }
        if (slot >= 0) {
            match (policy) {
                case LRU => ages[slot] = i
                case _ => ()
            }
            continue
        }
        faults++
        if (used < capacity) {
            slot = used
            used++
        } else {
            slot = 0
            match (policy) {
                case FIFO | LRU =>
                    for (j in 1..used) {
                        if (ages[j] < ages[slot]) {
                            slot = j
                        }
                    }
                case OPT =>
                    var farthest: Int64 = -1
                    for (j in 0..used) {
                        var nextUse = sequence.size
                        for (k in (i + 1)..sequence.size) {
                            if (sequence[k] == pages[j]) {
                                nextUse = k
                                break
                            }
                        }
                        if (nextUse > farthest) {
                            farthest = nextUse
                            slot = j
                        }
                    }
            }
        }
        pages[slot] = page
        ages[slot] = i
    }
    return faults
}

main(): Int64 {
    let sequence: Array<Int64> = [1, 2, 3, 1, 4, 2, 5, 1]
    let capacity: Int64 = 3
    println("Reference: 1 2 3 1 4 2 5 1; frames: 3")
    println("FIFO: ${countFaults(sequence, capacity, Policy.FIFO)} / ${sequence.size}")
    println("LRU: ${countFaults(sequence, capacity, Policy.LRU)} / ${sequence.size}")
    println("OPT: ${countFaults(sequence, capacity, Policy.OPT)} / ${sequence.size}")
    return 0
}

package page_replacement

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ReplacementTests {
    @TestCase
    func sample(): Unit {
        let sequence: Array<Int64> = [1, 2, 3, 1, 4, 2, 5, 1]
        @Assert(countFaults(sequence, 3, Policy.FIFO), 6)
        @Assert(countFaults(sequence, 3, Policy.LRU), 7)
        @Assert(countFaults(sequence, 3, Policy.OPT), 5)
    }

    @TestCase
    func emptyAndRepeated(): Unit {
        let empty = Array<Int64>(0, repeat: 0)
        @Assert(countFaults(empty, 2, Policy.FIFO), 0)
        @Assert(countFaults([9, 9, 9], 1, Policy.LRU), 1)
        @Assert(countFaults([0, -1, 0], 2, Policy.OPT), 2)
    }

    @TestCase
    func beladyAnomaly(): Unit {
        let sequence: Array<Int64> = [1, 2, 3, 4, 1, 2, 5, 1, 2, 3, 4, 5]
        @Assert(countFaults(sequence, 3, Policy.FIFO), 9)
        @Assert(countFaults(sequence, 4, Policy.FIFO), 10)
    }
}

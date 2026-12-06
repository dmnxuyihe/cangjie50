package stable_merge_sort

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func stable(): Unit {
        let input = [Record(2, "a"), Record(1, "b"), Record(2, "c"), Record(1, "d")]
        let sorted = sortRecords(input)
        @Assert(sorted[0].id,"b")
        @Assert(sorted[1].id,"d")
        @Assert(sorted[2].id,"a")
        @Assert(sorted[3].id,"c")
        @Assert(input[0].id,"a")
    }
    @TestCase
    func boundaries(): Unit {
        @Assert(sortRecords(Array<Record>(0,{_=>Record(0,"")})).size,0)
        @Assert(sortRecords([Record(-7,"x")])[0].score,-7)
    }
}

package interval_scheduler

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func optimalSchedule(): Unit {
        let result = choose([Activity("A", 0, 9), Activity("B", 2, 3), Activity("C", 1, 2), Activity("D", 3, 4)])
        @Assert(result.size,3)
        @Assert(result[0].name,"C")
        @Assert(result[2].name,"D")
    }
    @TestCase
    func emptyAndOverlap(): Unit {
        @Assert(choose(Array<Activity>(0,{_ => Activity("",0,1)})).size,0)
        @Assert(choose([Activity("A",1,4),Activity("B",1,2)]).size,1)
    }
}

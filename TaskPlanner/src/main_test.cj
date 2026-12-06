package task_planner

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func behavior(): Unit {
        let order = schedule([1, 9, 3, 2], [Dependency(0, 1)])
        @Assert(order[0], 2)
        @Assert(order[1], 3)
        @Assert(order[2], 0)
        @Assert(order[3], 1)
    }
}

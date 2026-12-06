package concurrent_task_pool

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func behavior(): Unit {
        let result = parallelSquares([3, -4, 0, 2], 2)
        @Assert(result.size, 4)
        @Assert(result[0], 9)
        @Assert(result[1], 16)
        @Assert(result[2], 0)
        @Assert(result[3], 4)
    }
}

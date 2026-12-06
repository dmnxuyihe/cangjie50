package maze_explorer

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func behavior(): Unit {
        let path = shortestPath(3, 3, [false, false, true, true, false, false, false, false, false], 0, 8)
        @Assert(path.size, 5)
        @Assert(path[0], 0)
        @Assert(path[4], 8)
        @Assert(shortestPath(2, 2, [false, true, true, false], 0, 3).size, 0)
    }
}

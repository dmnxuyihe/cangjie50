package water_jug_solver

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func shortestPath(): Unit {
        let path = solve(3, 5, 4)
        @Assert(path.size,7)
        @Assert(path[0].a,0)
        @Assert(path[0].b,0)
        @Assert(path[6].a==4||path[6].b==4,true)
        for (i in 1..path.size) {
            var valid = false
            for (s in nextStates(path[i - 1].a, path[i - 1].b, 3, 5)) {
                if (s.a == path[i].a && s.b == path[i].b && s.action == path[i].action) {
                    valid = true
                }
            }
            @Assert(valid,true)
        }
    }
    @TestCase
    func boundaries(): Unit {
        @Assert(solve(2,4,3).size,0)
        @Assert(solve(3,5,6).size,0)
        @Assert(solve(3,5,0).size,1)
        @Assert(solve(3,5,5).size,2)
    }
}

package l_system_garden

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func growth(): Unit {
        @Assert(expand(0),"F")
        @Assert(expand(1),"F+F-F-F+F")
        @Assert(trace(expand(3)).size,126)
        let p = trace(expand(1))
        @Assert(p[p.size-1].x,3)
        @Assert(p[p.size-1].y,0)
    }
    @TestCase
    func turtle(): Unit {
        let p = trace("F+F+F+F")
        @Assert(p[4].x,0)
        @Assert(p[4].y,0)
        @Assert(render(trace("F")),"##\n")
        @Assert(trace("").size,1)
    }
}

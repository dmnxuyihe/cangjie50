package critical_path

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func behavior(): Unit {
        let (duration, earliest, latest) = analyze(4, [Edge(0,1,3), Edge(0,2,2), Edge(1,3,4), Edge(2,3,1)])
        @Assert(duration, 7)
        @Assert(earliest[2], 2)
        @Assert(latest[2], 6)
        @Assert(latest[1], 3)
    }
}

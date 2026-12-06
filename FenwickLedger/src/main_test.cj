package fenwick_ledger

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func updates(): Unit {
        let f = Fenwick(4)
        f.add(0, 3)
        f.add(2, 7)
        f.add(3, 2)
        @Assert(f.prefix(4),12)
        @Assert(f.range(1,3),7)
        f.add(2, -2)
        @Assert(f.range(2,4),7)
        @Assert(f.range(2,2),0)
    }
    @TestCase
    func empty(): Unit {
        @Assert(Fenwick(0).prefix(0),0)
        @Assert(Fenwick(1).range(0,1),0)
    }
}

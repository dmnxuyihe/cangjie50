package disjoint_set_lab

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func merging(): Unit {
        let d = DisjointSet(5)
        @Assert(d.unite(0,1), true)
        @Assert(d.unite(2,3), true)
        @Assert(d.connected(0,3), false)
        d.unite(1, 2)
        @Assert(d.connected(0,3), true)
        @Assert(d.sizeOf(3), 4)
        @Assert(d.unite(3,0), false)
        @Assert(d.count(), 2)
    }
    @TestCase
    func singleton(): Unit {
        let d = DisjointSet(1)
        @Assert(d.connected(0,0), true)
        @Assert(d.unite(0,0), false)
        @Assert(d.count(), 1)
        @Assert(DisjointSet(0).count(), 0)
    }
}

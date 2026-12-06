package knapsack_planner

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func bestChoice(): Unit {
        let (value, chosen) = pack([Item(2, 6), Item(3, 10), Item(4, 12)], 5)
        @Assert(value,16)
        @Assert(chosen.size,2)
        @Assert(chosen[0],0)
        @Assert(chosen[1],1)
    }
    @TestCase
    func zeroAndNoFit(): Unit {
        let (a, x) = pack([Item(3, 9)], 0)
        @Assert(a,0)
        @Assert(x.size,0)
        let (b, y) = pack([Item(3, 9)], 2)
        @Assert(b,0)
        @Assert(y.size,0)
    }
}

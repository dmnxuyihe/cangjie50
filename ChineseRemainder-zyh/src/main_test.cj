package chinese_remainder

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func sunzi(): Unit {
        let (x, p) = solve([2, 3, 2], [3, 5, 7])
        @Assert(x,23)
        @Assert(p,105)
        let (y, q) = solve([-1, 3], [4, 6])
        @Assert(y,3)
        @Assert(q,12)
    }
    @TestCase
    func inconsistent(): Unit {
        var rejected = false
        try {
            solve([0, 1], [2, 4])
        } catch (e: IllegalArgumentException) {
            rejected = true
        }
        @Assert(rejected,true)
        let empty = Array<Int64>(0, {_ => 0})
        let (x, p) = solve(empty, empty)
        @Assert(x,0)
        @Assert(p,1)
    }
}

package hanoi_animator

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func legalMoves(): Unit {
        for (n in 0..9) {
            let moves = solve(n)
            @Assert(moves.size,(1<<n)-1)
            @Assert(validate(n,moves),true)
        }
    }
    @TestCase
    func invalidMove(): Unit {
        @Assert(validate(2,[Move(0,1),Move(0,1)]),false)
        @Assert(validate(1,[Move(2,0)]),false)
        @Assert(validate(1,[Move(0,2)]),true)
    }
}

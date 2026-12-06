package n_queens

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func counts(): Unit {
        let (a, _) = Queens(1).solve()
        let (b, _) = Queens(2).solve()
        let (c, _) = Queens(4).solve()
        let (d, _) = Queens(8).solve()
        @Assert(a,1)
        @Assert(b,0)
        @Assert(c,2)
        @Assert(d,92)
    }
    @TestCase
    func validSolution(): Unit {
        let q = Queens(5)
        let (count, board) = q.solve()
        @Assert(count,10)
        @Assert(board.size,5)
        for (i in 0..5) {
            for (j in (i + 1)..5) {
                @Assert(board[i]!=board[j],true)
                @Assert(board[i]-board[j]!=i-j && board[i]-board[j]!=j-i,true)
            }
        }
        let (again, _) = q.solve()
        @Assert(again,count)
    }
}

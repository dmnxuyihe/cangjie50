package chinese_chess

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func behavior(): Unit {
        let board = Array<Int64>(90, {i => 0})
        board[4] = -1
        board[85] = 1
        board[40] = 2
        @Assert(checked(board, -1), true)
        @Assert(legal(board, 40, 41, 1), false)
        @Assert(legal(board, 40, 31, 1), true)
        board[31] = 3
        @Assert(pseudoLegal(board, 31, 12), true)
        board[22] = 7
        @Assert(pseudoLegal(board, 31, 12), false)
    }
}

package sudoku_solver

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func solvesPuzzle(): Unit {
        let input = example()
        let solution = solve(input)
        @Assert(solution.size,81)
        @Assert(solution[2],4)
        @Assert(solution[80],9)
        @Assert(input[2],0)
        for (i in 0..81) {
            @Assert(solution[i]>=1 && solution[i]<=9,true)
            @Assert(allowed(solution,i,solution[i]),true)
            if (input[i] != 0) {
                @Assert(solution[i],input[i])
            }
        }
    }
    @TestCase
    func invalidPuzzle(): Unit {
        let input = example()
        input[2] = 5
        var rejected = false
        try {
            solve(input)
        } catch (e: IllegalArgumentException) {
            rejected = true
        }
        @Assert(rejected,true)
    }
}

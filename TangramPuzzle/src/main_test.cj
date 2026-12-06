package tangram_puzzle

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func behavior(): Unit {
        let result = solve()
        @Assert(result.size, 64)
        let counts = Array<Int64>(7, {i => 0})
        for (piece in result) { counts[piece] += 1 }
        let expected = [16,16,8,4,4,8,8]
        for (i in 0..7) { @Assert(counts[i], expected[i]) }
    }
}

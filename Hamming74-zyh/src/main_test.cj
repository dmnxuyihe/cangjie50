package hamming74

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func allWords(): Unit {
        for (d in 0..16) {
            let word = encode(d)
            let (original, pos) = decode(word)
            @Assert(original,d)
            @Assert(pos,0)
            for (i in 0..7) {
                let (repaired, error) = decode(word ^ (1 << i))
                @Assert(repaired,d)
                @Assert(error,i+1)
            }
        }
    }
    @TestCase
    func invalid(): Unit {
        var rejected = false
        try {
            encode(16)
        } catch (e: IllegalArgumentException) {
            rejected = true
        }
        @Assert(rejected,true)
    }
}

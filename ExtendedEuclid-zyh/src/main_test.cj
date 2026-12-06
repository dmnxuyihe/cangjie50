package extended_euclid

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func bezout(): Unit {
        for (a in -20..21) {
            for (b in -20..21) {
                let (g, x, y) = extended(a, b)
                @Assert(a*x+b*y,g)
                @Assert(g>=0,true)
                if (g > 0) {
                    @Assert(a%g,0)
                    @Assert(b%g,0)
                }
            }
        }
        let (g, _, _) = extended(240, 46)
        @Assert(g,2)
    }
    @TestCase
    func modular(): Unit {
        @Assert(inverse(7,26),15)
        @Assert(inverse(-3,11),7)
        var rejected = false
        try {
            inverse(6, 9)
        } catch (e: IllegalArgumentException) {
            rejected = true
        }
        @Assert(rejected,true)
    }
}

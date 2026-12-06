package huffman_codec

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func behavior(): Unit {
        let c = Codec([5, 2, 1])
        @Assert(c.code(0), "1")
        @Assert(c.code(1), "01")
        @Assert(c.code(2), "00")
        @Assert(c.encode([0, 1, 2]), "10100")
        let decoded = c.decode([1, 0, 1, 0, 0])
        @Assert(decoded.size, 3)
        @Assert(decoded[0], 0)
        @Assert(decoded[1], 1)
        @Assert(decoded[2], 2)
    }
}

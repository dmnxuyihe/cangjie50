package run_length_codec

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func roundtrip(): Unit {
        let input = "aaa仓仓b"
        let runs = encode(input)
        @Assert(runs.size,3)
        @Assert(runs[0].count,3)
        @Assert(runs[1].count,2)
        @Assert(decode(runs,6),input)
    }
    @TestCase
    func limits(): Unit {
        @Assert(decode(encode(""),0),"")
        @Assert(decode(encode("abc"),3),"abc")
        var rejected = false
        try {
            decode([Run(r'a', 10)], 9)
        } catch (e: IllegalArgumentException) {
            rejected = true
        }
        @Assert(rejected,true)
    }
}

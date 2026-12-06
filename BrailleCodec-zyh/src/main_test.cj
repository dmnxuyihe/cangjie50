package braille_codec

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func mapping(): Unit {
        @Assert(encode("abc"),"⠁⠃⠉")
        @Assert(encode("w z"),"⠺⠀⠵")
        @Assert(decode(encode("abcdefghijklmnopqrstuvwxyz ")),"abcdefghijklmnopqrstuvwxyz ")
        @Assert(decode(""),"")
    }
    @TestCase
    func invalid(): Unit {
        var rejected = false
        try {
            encode("A")
        } catch (e: IllegalArgumentException) {
            rejected = true
        }
        @Assert(rejected,true)
        rejected = false
        try {
            decode("a")
        } catch (e: IllegalArgumentException) {
            rejected = true
        }
        @Assert(rejected,true)
    }
}

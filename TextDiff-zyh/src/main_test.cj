package text_diff

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func behavior(): Unit {
        @Assert(diff(["a", "b"], ["a", "c"]), "  a\n- b\n+ c\n")
        @Assert(diff(["a"], ["a"]), "  a\n")
        @Assert(diff(Array<String>(0, {i => ""}), ["b"]), "+ b\n")
    }
}

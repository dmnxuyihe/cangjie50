package prefix_trie

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func prefix(): Unit {
        let t = Trie(64)
        for (w in ["cat", "car", "cart", "dog"]) {
            t.insert(w)
        }
        @Assert(t.contains("ca"),false)
        @Assert(t.contains("car"),true)
        @Assert(t.insert("cat"),false)
        @Assert(t.complete("ca"),"car\ncart\ncat\n")
        @Assert(t.prefixCount("ca"),3)
        @Assert(t.prefixCount("z"),0)
        @Assert(t.complete("z"),"")
    }
    @TestCase
    func empty(): Unit {
        let t = Trie(2)
        @Assert(t.complete(""),"")
        t.insert("a")
        @Assert(t.complete(""),"a\n")
    }
}

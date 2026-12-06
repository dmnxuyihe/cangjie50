package bloom_filter_lab

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func noFalseNegative(): Unit {
        let f = BloomFilter(97, 4)
        for (word in ["", "alpha", "beta", "仓颉"]) {
            f.insert(word)
        }
        for (word in ["", "alpha", "beta", "仓颉"]) {
            @Assert(f.mightContain(word),true)
        }
        let before = f.occupied()
        f.insert("alpha")
        @Assert(f.occupied(),before)
    }
    @TestCase
    func emptyFilter(): Unit {
        let f = BloomFilter(32, 3)
        @Assert(f.occupied(),0)
        @Assert(f.mightContain("alpha"),false)
        @Assert(f.mightContain(""),false)
    }
}

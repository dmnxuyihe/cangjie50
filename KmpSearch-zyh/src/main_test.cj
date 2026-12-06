package kmp_search

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func overlaps(): Unit {
        let result = search("ababa", "aba")
        @Assert(result.size,2)
        @Assert(result[0],0)
        @Assert(result[1],2)
        @Assert(search("仓颉仓颉","颉")[1],3)
    }
    @TestCase
    func boundaries(): Unit {
        @Assert(search("abc","").size,4)
        @Assert(search("","a").size,0)
        @Assert(search("","")[0],0)
        @Assert(search("aaa","aaaa").size,0)
    }
}

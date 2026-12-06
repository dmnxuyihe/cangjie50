package magic_square

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func oddOrders(): Unit {
        for (n in [1, 3, 5, 7, 9, 99]) {
            @Assert(valid(generate(n),n),true)
        }
        @Assert(generate(3)[4],5)
    }
    @TestCase
    func invalidSquare(): Unit {
        let s = generate(3)
        s[0] = s[1]
        @Assert(valid(s,3),false)
        @Assert(valid([1,2],1),false)
        var rejected = false
        try {
            generate(4)
        } catch (e: IllegalArgumentException) {
            rejected = true
        }
        @Assert(rejected,true)
    }
}

package polynomial_lab

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func evaluation(): Unit {
        let p = [-1, 2, 3, 4]
        @Assert(evaluate(p,2),47)
        @Assert(evaluate(p,0),-1)
        @Assert(evaluate(derivative(p),2),62)
        @Assert(evaluate(p,-1),-4)
    }
    @TestCase
    func constant(): Unit {
        @Assert(evaluate([7],-10),7)
        @Assert(derivative([7])[0],0)
        @Assert(evaluate(Array<Int64>(0,{_=>0}),3),0)
    }
}

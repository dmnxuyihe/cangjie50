package mandelbrot_ascii

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func knownPoints(): Unit {
        @Assert(escape(0.0,0.0,100),0)
        @Assert(escape(-1.0,0.0,100),0)
        @Assert(escape(2.0,0.0,100),2)
        @Assert(escape(1.0,0.0,100),3)
    }
    @TestCase
    func canvas(): Unit {
        let text = render(5, 3, 20)
        @Assert(text.size,18)
        let lines = text.split("\n")
        @Assert(lines[0],lines[2])
        @Assert(render(2,2,1).size,6)
    }
}

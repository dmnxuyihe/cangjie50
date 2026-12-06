package expression_interpreter

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func behavior(): Unit {
        let interpreter = Interpreter()
        @Assert(interpreter.execute("令 长度 = 10"), 10)
        @Assert(interpreter.execute("令 宽度 = 5"), 5)
        @Assert(interpreter.execute("输出 长度 + 宽度 * 2"), 20)
        @Assert(interpreter.execute("输出 ( 长度 + 宽度 ) * 2"), 30)
    }
}

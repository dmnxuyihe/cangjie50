package vending_machine

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func behavior(): Unit {
        let m = Machine(250, 1)
        @Assert(m.insert(-1), false)
        @Assert(m.insert(100), true)
        m.buy()
        @Assert(m.remaining(), 1)
        @Assert(m.insert(400), true)
        m.buy()
        @Assert(m.remaining(), 0)
        m.buy()
        @Assert(m.refund(), 250)
        @Assert(m.balance(), 0)
    }
}

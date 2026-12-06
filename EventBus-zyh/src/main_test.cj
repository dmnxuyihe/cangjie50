package event_bus

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func behavior(): Unit {
        let bus = EventBus<Int64>()
        let state = Array<Int64>(2, {i => 0})
        let a = bus.subscribe({v: Int64 => state[0] += v})
        let b = bus.subscribe({v: Int64 => state[1] += v})
        bus.publish(3)
        @Assert(bus.unsubscribe(a), true)
        @Assert(bus.unsubscribe(a), false)
        bus.publish(2)
        @Assert(state[0], 3)
        @Assert(state[1], 5)
        @Assert(bus.unsubscribe(b), true)
    }
}

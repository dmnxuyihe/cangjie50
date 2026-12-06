package max_flow_network

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func bottleneck(): Unit {
        let g = Network(4)
        g.edge(0, 1, 3)
        g.edge(0, 2, 2)
        g.edge(1, 2, 1)
        g.edge(1, 3, 2)
        g.edge(2, 3, 3)
        @Assert(g.flow(0,3),5)
        @Assert(g.flow(0,3),5)
    }
    @TestCase
    func parallelAndDisconnected(): Unit {
        let g = Network(3)
        g.edge(0, 1, 2)
        g.edge(0, 1, 3)
        @Assert(g.flow(0,1),5)
        @Assert(g.flow(0,2),0)
    }
}

package dijkstra_routes

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func shortest(): Unit {
        let g = Routes(4)
        g.connect(0, 1, 10)
        g.connect(0, 2, 1)
        g.connect(2, 1, 0)
        let (dist, _) = g.distances(0)
        @Assert(dist[1],1)
        @Assert(dist[3],-1)
        let path = g.path(0, 1)
        @Assert(path.size,3)
        @Assert(path[1],2)
    }
    @TestCase
    func unreachableAndSelf(): Unit {
        let g = Routes(2)
        @Assert(g.path(0,1).size,0)
        @Assert(g.path(1,1)[0],1)
    }
}

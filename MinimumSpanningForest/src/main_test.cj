package minimum_spanning_forest

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func connected(): Unit {
        let (cost, edges) = forest(3, [Edge(0, 1, 10), Edge(0, 2, 2), Edge(1, 2, 3)])
        @Assert(cost,5)
        @Assert(edges.size,2)
    }
    @TestCase
    func disconnected(): Unit {
        let (cost, edges) = forest(4, [Edge(0, 1, -2), Edge(2, 3, 4), Edge(0, 0, -8)])
        @Assert(cost,2)
        @Assert(edges.size,2)
        let (zero, empty) = forest(0, Array<Edge>(0, {_ => Edge(0, 0, 0)}))
        @Assert(zero,0)
        @Assert(empty.size,0)
    }
}

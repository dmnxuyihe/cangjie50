package game_of_life

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func blinker(): Unit {
        let b = Board(5, 5)
        for (c in 1..4) {
            b.set(2, c, true)
        }
        let next = b.step()
        @Assert(next.population(),3)
        @Assert(next.alive(1,2),true)
        @Assert(next.alive(3,2),true)
        @Assert(b.alive(2,1),true)
        let again = next.step()
        for (r in 0..5) {
            for (c in 0..5) {
                @Assert(again.alive(r,c),b.alive(r,c))
            }
        }
    }
    @TestCase
    func stableAndEmpty(): Unit {
        let b = Board(4, 4)
        for (r in 1..3) {
            for (c in 1..3) {
                b.set(r, c, true)
            }
        }
        @Assert(b.step().population(),4)
        @Assert(Board(1,1).step().population(),0)
        let lone = Board(1, 1)
        lone.set(0, 0, true)
        @Assert(lone.step().population(),0)
    }
}

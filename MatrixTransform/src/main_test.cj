package matrix_transform

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func rectangle(): Unit {
        let m = Matrix(2, 3, [1, 2, 3, 4, 5, 6])
        let r = m.rotateClockwise()
        @Assert(r.rows,3)
        @Assert(r.cols,2)
        let expected = [4, 1, 5, 2, 6, 3]
        for (i in 0..expected.size) {
            @Assert(r.data[i],expected[i])
        }
        let restored = r.rotateClockwise().rotateClockwise().rotateClockwise()
        for (i in 0..m.data.size) {
            @Assert(restored.data[i],m.data[i])
        }
    }
    @TestCase
    func mirrorAndBounds(): Unit {
        let m = Matrix(1, 3, [7, 8, 9])
        @Assert(m.mirror().at(0,0),9)
        @Assert(m.at(0,0),7)
        @Assert(Matrix(1,1,[5]).rotateClockwise().at(0,0),5)
    }
}

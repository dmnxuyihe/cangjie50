package sliding_window_stats

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func mixed(): Unit {
        let a = peaks([1, 3, -1, -3, 5, 3, 6, 7], 3)
        let expected = [3, 3, 5, 5, 6, 7]
        @Assert(a.size,expected.size)
        for (i in 0..a.size) {
            @Assert(a[i],expected[i])
        }
    }
    @TestCase
    func tiesAndBounds(): Unit {
        @Assert(peaks([-2,-2,-3],3)[0],-2)
        @Assert(peaks([-2,-3],1)[1],-3)
        @Assert(peaks([9],1)[0],9)
    }
}

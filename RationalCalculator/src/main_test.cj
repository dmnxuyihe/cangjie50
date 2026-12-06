package rational_calculator

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func operations(): Unit {
        let a = Fraction(2, 4)
        let b = Fraction(-1, -3)
        @Assert(a.display(),"1/2")
        @Assert(a.add(b).display(),"5/6")
        @Assert(a.subtract(b).display(),"1/6")
        @Assert(a.multiply(b).display(),"1/6")
        @Assert(a.divide(b).display(),"3/2")
    }
    @TestCase
    func zeroAndErrors(): Unit {
        @Assert(Fraction(0,-9).display(),"0/1")
        @Assert(Fraction(2,-4).display(),"-1/2")
        var rejected = false
        try {
            Fraction(1, 2).divide(Fraction(0, 1))
        } catch (e: IllegalArgumentException) {
            rejected = true
        }
        @Assert(rejected,true)
    }
}

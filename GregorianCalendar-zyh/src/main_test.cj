package gregorian_calendar

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func leapRules(): Unit {
        @Assert(leap(1900),false)
        @Assert(leap(2000),true)
        @Assert(days(2024,2),29)
        @Assert(days(2023,2),28)
        @Assert(days(2026,12),31)
    }
    @TestCase
    func weekdays(): Unit {
        @Assert(weekday(1,1,1),0)
        @Assert(weekday(2000,1,1),5)
        @Assert(weekday(2024,2,29),3)
        @Assert(weekday(2026,12,6),6)
        @Assert(calendar(2021,2).contains(" 1  2  3  4  5  6  7"),true)
    }
}

package ganzhi_calendar

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func knownYears(): Unit {
        @Assert(ganzhi(1984),"甲子")
        @Assert(ganzhi(2024),"甲辰")
        @Assert(zodiac(2024),"龙")
        @Assert(ganzhi(2026),"丙午")
        @Assert(ganzhi(1983),"癸亥")
    }
    @TestCase
    func cycle(): Unit {
        @Assert(ganzhi(1),"辛酉")
        @Assert(ganzhi(4),"甲子")
        @Assert(yearsInCycle(1984).size,60)
        for (y in 1900..2000) {
            @Assert(ganzhi(y),ganzhi(y+60))
        }
    }
}

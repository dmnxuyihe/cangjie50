package chinese_numerals

import std.unittest.*
import std.unittest.testmacro.*

@Test
class NumeralTests {
    @TestCase
    func zerosAndTens(): Unit {
        @Assert(toChinese(0, false), "零")
        @Assert(toChinese(10, false), "十")
        @Assert(toChinese(10001, false), "一万零一")
        @Assert(toChinese(100000, false), "十万")
    }

    @TestCase
    func roundTrip(): Unit {
        let values: Array<Int64> = [0, 10, 11, 19, 101, 1010, 10001, 10010, 100000, 12345678, 99999999]
        for (n in values) {
            @Assert(fromChinese(toChinese(n, false)), n)
        }
    }

    @TestCase
    func currency(): Unit {
        @Assert(moneyText(202605), "贰仟零贰拾陆元零伍分")
        @Assert(moneyText(100), "壹元整")
        @Assert(moneyText(123), "壹元贰角叁分")
    }
}

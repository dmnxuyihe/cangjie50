package log_analyzer

import std.unittest.*
import std.unittest.testmacro.*

@Test
class LogTests {
    @TestCase
    func mixedLevels(): Unit {
        let result = analyze("INFO started\r\nWARN slow\nERROR failed\nDEBUG trace\ninvalid\n\n")
        @Assert(result.info, 1)
        @Assert(result.warn, 1)
        @Assert(result.error, 1)
        @Assert(result.debug, 1)
        @Assert(result.unknown, 1)
        @Assert(result.errors[0], "ERROR failed")
    }

    @TestCase
    func emptyInput(): Unit {
        let result = analyze(" \n\r\n")
        @Assert(result.info + result.warn + result.error + result.debug + result.unknown, 0)
    }

    @TestCase
    func exactPrefixAndOrder(): Unit {
        let result = analyze("ERROR first\nERRORS false\nERROR second")
        @Assert(result.error, 2)
        @Assert(result.unknown, 1)
        @Assert(result.errors[1], "ERROR second")
    }
}

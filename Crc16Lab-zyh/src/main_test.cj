package crc16_lab

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func standardVector(): Unit {
        @Assert(crc16("123456789".toArray()),0x29b1)
        @Assert(crc16(Array<UInt8>(0,{_=>0})),0xffff)
    }
    @TestCase
    func corruption(): Unit {
        let frame = appendCrc("cangjie".toArray())
        @Assert(valid(frame),true)
        for (i in 0..frame.size) {
            frame[i] = frame[i] ^ 1
            @Assert(valid(frame),false)
            frame[i] = frame[i] ^ 1
        }
        @Assert(valid([UInt8(0)]),false)
    }
}

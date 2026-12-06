package undo_redo_editor

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func behavior(): Unit {
        let e = Editor()
        @Assert(e.undo(), false)
        e.replace("a")
        e.replace("ab")
        @Assert(e.undo(), true)
        @Assert(e.text(), "a")
        @Assert(e.redo(), true)
        @Assert(e.text(), "ab")
        e.undo()
        e.replace("ac")
        @Assert(e.redo(), false)
        @Assert(e.text(), "ac")
    }
}

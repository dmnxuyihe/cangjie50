package file_organizer

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func behavior(): Unit {
        let targets = plan(["photo.JPG", "notes.md", "LICENSE", ".gitignore"])
        @Assert(targets[0], "images/photo.JPG")
        @Assert(targets[1], "documents/notes.md")
        @Assert(targets[2], "other/LICENSE")
        @Assert(targets[3], "other/.gitignore")
    }
}

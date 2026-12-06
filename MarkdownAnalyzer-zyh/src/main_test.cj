package markdown_analyzer

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func behavior(): Unit {
        let (n, d, outline) = analyze("# Guide\n```cj\n# ignored\n```\n## Run\n## Run")
        @Assert(n, 3)
        @Assert(d, 1)
        @Assert(outline, "- Guide\n  - Run\n  - Run\n")
    }
}

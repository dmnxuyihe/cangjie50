package base64_codec

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func vectors(): Unit {
        let input = ["", "f", "fo", "foo", "foob", "fooba", "foobar"]
        let output = ["", "Zg==", "Zm8=", "Zm9v", "Zm9vYg==", "Zm9vYmE=", "Zm9vYmFy"]
        for (i in 0..input.size) {
            @Assert(encode(input[i].toArray()),output[i])
            @Assert(String.fromUtf8(decode(output[i])),input[i])
        }
        @Assert(String.fromUtf8(decode(encode("仓颉".toArray()))),"仓颉")
    }
    @TestCase
    func malformed(): Unit {
        for (value in ["Zg=", "Zg=A", "Zh==", "Zg==AAAA", "!!!!"]) {
            var rejected = false
            try {
                decode(value)
            } catch (e: IllegalArgumentException) {
                rejected = true
            }
            @Assert(rejected,true)
        }
    }
}

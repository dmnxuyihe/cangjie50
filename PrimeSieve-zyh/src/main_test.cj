package prime_sieve

import std.unittest.*
import std.unittest.testmacro.*

@Test
class ExampleTest {
    @TestCase
    func knownCounts(): Unit {
        @Assert(primes(100).size,25)
        @Assert(primes(1000).size,168)
        @Assert(primes(100)[24],97)
    }
    @TestCase
    func boundaries(): Unit {
        @Assert(primes(0).size,0)
        @Assert(primes(1).size,0)
        @Assert(primes(2)[0],2)
        let bins = histogram(19, 10)
        @Assert(bins[0],4)
        @Assert(bins[1],4)
    }
}

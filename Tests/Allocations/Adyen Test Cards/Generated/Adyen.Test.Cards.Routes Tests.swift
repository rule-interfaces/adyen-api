#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Test_Cards
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenTestCardsContracts.API.CreateTestCardRanges.Run.route", expected: 3) { Benchmark.consume(AdyenTestCardsContracts.API.CreateTestCardRanges.Run.route) }
        }
    }
#endif

#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Foreign_Exchange
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenForeignExchangeContracts.API.Rates.Calculate.Run.route", expected: 2) { Benchmark.consume(AdyenForeignExchangeContracts.API.Rates.Calculate.Run.route) }
        }
    }
#endif

#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Bin_Lookup
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenBinLookupContracts.API.Get3dsAvailability.Run.route", expected: 3) { Benchmark.consume(AdyenBinLookupContracts.API.Get3dsAvailability.Run.route) }
            Self.record("AdyenBinLookupContracts.API.GetCostEstimate.Run.route", expected: 2) { Benchmark.consume(AdyenBinLookupContracts.API.GetCostEstimate.Run.route) }
        }
    }
#endif

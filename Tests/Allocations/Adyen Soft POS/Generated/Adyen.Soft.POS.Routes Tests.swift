#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Soft_POS
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenSoftPOSContracts.API.Auth.Certificate.Create.route", expected: 2) { Benchmark.consume(AdyenSoftPOSContracts.API.Auth.Certificate.Create.route) }
        }
    }
#endif

#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_POS_Mobile
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenPOSMobileContracts.API.Sessions.Create.route", expected: 2) { Benchmark.consume(AdyenPOSMobileContracts.API.Sessions.Create.route) }
        }
    }
#endif

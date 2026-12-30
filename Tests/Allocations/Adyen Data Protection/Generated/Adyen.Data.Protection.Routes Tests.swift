#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Data_Protection
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenDataProtectionContracts.API.RequestSubjectErasure.Run.route", expected: 4) { Benchmark.consume(AdyenDataProtectionContracts.API.RequestSubjectErasure.Run.route) }
        }
    }
#endif

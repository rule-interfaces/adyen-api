#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Session_Authentication
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenSessionAuthenticationContracts.API.Sessions.Create.route", expected: 2) { Benchmark.consume(AdyenSessionAuthenticationContracts.API.Sessions.Create.route) }
        }
    }
#endif

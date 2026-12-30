#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_A2A
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenA2AContracts.API.Ideal.Profile.AuthLink.Create.route", expected: 2) { Benchmark.consume(AdyenA2AContracts.API.Ideal.Profile.AuthLink.Create.route) }
            Self.record("AdyenA2AContracts.API.Ideal.Profile.Authenticate.Run.route", expected: 2) { Benchmark.consume(AdyenA2AContracts.API.Ideal.Profile.Authenticate.Run.route) }
            Self.record("AdyenA2AContracts.API.Ideal.Profile.Register.Run.route", expected: 2) { Benchmark.consume(AdyenA2AContracts.API.Ideal.Profile.Register.Run.route) }
            Self.record("AdyenA2AContracts.API.Payments.Cancel.Run.route", expected: 2) { Benchmark.consume(AdyenA2AContracts.API.Payments.Cancel.Run.route) }
            Self.record("AdyenA2AContracts.API.Payments.Confirm.Run.route", expected: 2) { Benchmark.consume(AdyenA2AContracts.API.Payments.Confirm.Run.route) }
            Self.record("AdyenA2AContracts.API.Payments.Details.Create.route", expected: 2) { Benchmark.consume(AdyenA2AContracts.API.Payments.Details.Create.route) }
        }
    }
#endif

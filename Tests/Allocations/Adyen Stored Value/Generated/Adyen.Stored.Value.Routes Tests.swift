#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Stored_Value
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenStoredValueContracts.API.ChangeStatus.Run.route", expected: 2) { Benchmark.consume(AdyenStoredValueContracts.API.ChangeStatus.Run.route) }
            Self.record("AdyenStoredValueContracts.API.CheckBalance.Run.route", expected: 2) { Benchmark.consume(AdyenStoredValueContracts.API.CheckBalance.Run.route) }
            Self.record("AdyenStoredValueContracts.API.Issue.Run.route", expected: 2) { Benchmark.consume(AdyenStoredValueContracts.API.Issue.Run.route) }
            Self.record("AdyenStoredValueContracts.API.Load.Run.route", expected: 2) { Benchmark.consume(AdyenStoredValueContracts.API.Load.Run.route) }
            Self.record("AdyenStoredValueContracts.API.MergeBalance.Run.route", expected: 2) { Benchmark.consume(AdyenStoredValueContracts.API.MergeBalance.Run.route) }
            Self.record("AdyenStoredValueContracts.API.VoidTransaction.Run.route", expected: 2) { Benchmark.consume(AdyenStoredValueContracts.API.VoidTransaction.Run.route) }
        }
    }
#endif

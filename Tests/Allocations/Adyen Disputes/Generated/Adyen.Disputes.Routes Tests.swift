#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Disputes
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenDisputesContracts.API.AcceptDispute.Run.route", expected: 2) { Benchmark.consume(AdyenDisputesContracts.API.AcceptDispute.Run.route) }
            Self.record("AdyenDisputesContracts.API.DefendDispute.Run.route", expected: 2) { Benchmark.consume(AdyenDisputesContracts.API.DefendDispute.Run.route) }
            Self.record("AdyenDisputesContracts.API.DeleteDisputeDefenseDocument.Run.route", expected: 3) { Benchmark.consume(AdyenDisputesContracts.API.DeleteDisputeDefenseDocument.Run.route) }
            Self.record("AdyenDisputesContracts.API.RetrieveApplicableDefenseReasons.Run.route", expected: 3) {
                Benchmark.consume(AdyenDisputesContracts.API.RetrieveApplicableDefenseReasons.Run.route)
            }
            Self.record("AdyenDisputesContracts.API.SupplyDefenseDocument.Run.route", expected: 3) { Benchmark.consume(AdyenDisputesContracts.API.SupplyDefenseDocument.Run.route) }
        }
    }
#endif

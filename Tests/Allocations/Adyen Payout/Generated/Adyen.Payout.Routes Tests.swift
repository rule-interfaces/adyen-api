#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Payout
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenPayoutContracts.API.ConfirmThirdParty.Run.route", expected: 3) { Benchmark.consume(AdyenPayoutContracts.API.ConfirmThirdParty.Run.route) }
            Self.record("AdyenPayoutContracts.API.DeclineThirdParty.Run.route", expected: 3) { Benchmark.consume(AdyenPayoutContracts.API.DeclineThirdParty.Run.route) }
            Self.record("AdyenPayoutContracts.API.Payout.Run.route", expected: 2) { Benchmark.consume(AdyenPayoutContracts.API.Payout.Run.route) }
            Self.record("AdyenPayoutContracts.API.StoreDetail.Run.route", expected: 2) { Benchmark.consume(AdyenPayoutContracts.API.StoreDetail.Run.route) }
            Self.record("AdyenPayoutContracts.API.StoreDetailAndSubmitThirdParty.Run.route", expected: 3) { Benchmark.consume(AdyenPayoutContracts.API.StoreDetailAndSubmitThirdParty.Run.route) }
            Self.record("AdyenPayoutContracts.API.SubmitThirdParty.Run.route", expected: 3) { Benchmark.consume(AdyenPayoutContracts.API.SubmitThirdParty.Run.route) }
        }
    }
#endif

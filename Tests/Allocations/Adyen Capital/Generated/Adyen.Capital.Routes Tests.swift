#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Capital
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenCapitalContracts.API.DynamicOffers.List.route", expected: 2) { Benchmark.consume(AdyenCapitalContracts.API.DynamicOffers.List.route) }
            Self.record("AdyenCapitalContracts.API.DynamicOffers.Calculate.route", expected: 3) { Benchmark.consume(AdyenCapitalContracts.API.DynamicOffers.Calculate.route) }
            Self.record("AdyenCapitalContracts.API.DynamicOffers.GrantOffer.route", expected: 3) { Benchmark.consume(AdyenCapitalContracts.API.DynamicOffers.GrantOffer.route) }
            Self.record("AdyenCapitalContracts.API.GrantAccounts.Get.route", expected: 2) { Benchmark.consume(AdyenCapitalContracts.API.GrantAccounts.Get.route) }
            Self.record("AdyenCapitalContracts.API.GrantOffers.List.route", expected: 2) { Benchmark.consume(AdyenCapitalContracts.API.GrantOffers.List.route) }
            Self.record("AdyenCapitalContracts.API.GrantOffers.Get.route", expected: 2) { Benchmark.consume(AdyenCapitalContracts.API.GrantOffers.Get.route) }
            Self.record("AdyenCapitalContracts.API.Grants.Disbursements.List.route", expected: 3) { Benchmark.consume(AdyenCapitalContracts.API.Grants.Disbursements.List.route) }
            Self.record("AdyenCapitalContracts.API.Grants.Disbursements.Get.route", expected: 3) { Benchmark.consume(AdyenCapitalContracts.API.Grants.Disbursements.Get.route) }
            Self.record("AdyenCapitalContracts.API.Grants.Disbursements.Update.route", expected: 3) { Benchmark.consume(AdyenCapitalContracts.API.Grants.Disbursements.Update.route) }
            Self.record("AdyenCapitalContracts.API.Grants.List.route", expected: 2) { Benchmark.consume(AdyenCapitalContracts.API.Grants.List.route) }
            Self.record("AdyenCapitalContracts.API.Grants.Create.route", expected: 2) { Benchmark.consume(AdyenCapitalContracts.API.Grants.Create.route) }
            Self.record("AdyenCapitalContracts.API.Grants.Get.route", expected: 2) { Benchmark.consume(AdyenCapitalContracts.API.Grants.Get.route) }
        }
    }
#endif

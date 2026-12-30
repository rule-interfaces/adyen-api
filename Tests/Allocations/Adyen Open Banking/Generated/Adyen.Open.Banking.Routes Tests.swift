#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Open_Banking
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenOpenBankingContracts.API.AccountVerification.Reports.Get.route", expected: 3) { Benchmark.consume(AdyenOpenBankingContracts.API.AccountVerification.Reports.Get.route) }
            Self.record("AdyenOpenBankingContracts.API.AccountVerification.Routes.Create.route", expected: 3) {
                Benchmark.consume(AdyenOpenBankingContracts.API.AccountVerification.Routes.Create.route)
            }
        }
    }
#endif

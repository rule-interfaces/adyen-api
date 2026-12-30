#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Platforms_Fund
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenPlatformsFundContracts.API.AccountHolderBalance.Get.route", expected: 3) { Benchmark.consume(AdyenPlatformsFundContracts.API.AccountHolderBalance.Get.route) }
            Self.record("AdyenPlatformsFundContracts.API.AccountHolderTransactionList.List.route", expected: 3) {
                Benchmark.consume(AdyenPlatformsFundContracts.API.AccountHolderTransactionList.List.route)
            }
            Self.record("AdyenPlatformsFundContracts.API.DebitAccountHolder.Run.route", expected: 3) { Benchmark.consume(AdyenPlatformsFundContracts.API.DebitAccountHolder.Run.route) }
            Self.record("AdyenPlatformsFundContracts.API.PayoutAccountHolder.Run.route", expected: 3) { Benchmark.consume(AdyenPlatformsFundContracts.API.PayoutAccountHolder.Run.route) }
            Self.record("AdyenPlatformsFundContracts.API.RefundFundsTransfer.Run.route", expected: 3) { Benchmark.consume(AdyenPlatformsFundContracts.API.RefundFundsTransfer.Run.route) }
            Self.record("AdyenPlatformsFundContracts.API.RefundNotPaidOutTransfers.Run.route", expected: 3) { Benchmark.consume(AdyenPlatformsFundContracts.API.RefundNotPaidOutTransfers.Run.route) }
            Self.record("AdyenPlatformsFundContracts.API.SetupBeneficiary.Run.route", expected: 3) { Benchmark.consume(AdyenPlatformsFundContracts.API.SetupBeneficiary.Run.route) }
            Self.record("AdyenPlatformsFundContracts.API.TransferFunds.Run.route", expected: 2) { Benchmark.consume(AdyenPlatformsFundContracts.API.TransferFunds.Run.route) }
        }
    }
#endif

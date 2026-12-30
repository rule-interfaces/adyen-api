#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Transfers
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenTransfersContracts.API.Grants.List.route", expected: 2) { Benchmark.consume(AdyenTransfersContracts.API.Grants.List.route) }
            Self.record("AdyenTransfersContracts.API.Grants.Create.route", expected: 2) { Benchmark.consume(AdyenTransfersContracts.API.Grants.Create.route) }
            Self.record("AdyenTransfersContracts.API.Grants.Get.route", expected: 2) { Benchmark.consume(AdyenTransfersContracts.API.Grants.Get.route) }
            Self.record("AdyenTransfersContracts.API.Transactions.List.route", expected: 2) { Benchmark.consume(AdyenTransfersContracts.API.Transactions.List.route) }
            Self.record("AdyenTransfersContracts.API.Transactions.Get.route", expected: 2) { Benchmark.consume(AdyenTransfersContracts.API.Transactions.Get.route) }
            Self.record("AdyenTransfersContracts.API.Transfers.Approve.Run.route", expected: 2) { Benchmark.consume(AdyenTransfersContracts.API.Transfers.Approve.Run.route) }
            Self.record("AdyenTransfersContracts.API.Transfers.Cancel.Run.route", expected: 2) { Benchmark.consume(AdyenTransfersContracts.API.Transfers.Cancel.Run.route) }
            Self.record("AdyenTransfersContracts.API.Transfers.List.route", expected: 2) { Benchmark.consume(AdyenTransfersContracts.API.Transfers.List.route) }
            Self.record("AdyenTransfersContracts.API.Transfers.Create.route", expected: 2) { Benchmark.consume(AdyenTransfersContracts.API.Transfers.Create.route) }
            Self.record("AdyenTransfersContracts.API.Transfers.ReturnFunds.route", expected: 3) { Benchmark.consume(AdyenTransfersContracts.API.Transfers.ReturnFunds.route) }
            Self.record("AdyenTransfersContracts.API.Transfers.Get.route", expected: 2) { Benchmark.consume(AdyenTransfersContracts.API.Transfers.Get.route) }
            Self.record("AdyenTransfersContracts.API.Cashouts.Create.route", expected: 2) { Benchmark.consume(AdyenTransfersContracts.API.Cashouts.Create.route) }
        }
    }
#endif

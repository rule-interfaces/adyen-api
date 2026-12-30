#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Payment
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenPaymentContracts.API.AdjustAuthorisation.Run.route", expected: 3) { Benchmark.consume(AdyenPaymentContracts.API.AdjustAuthorisation.Run.route) }
            Self.record("AdyenPaymentContracts.API.Authorise.Run.route", expected: 2) { Benchmark.consume(AdyenPaymentContracts.API.Authorise.Run.route) }
            Self.record("AdyenPaymentContracts.API.Authorise3d.Run.route", expected: 2) { Benchmark.consume(AdyenPaymentContracts.API.Authorise3d.Run.route) }
            Self.record("AdyenPaymentContracts.API.Authorise3ds2.Run.route", expected: 2) { Benchmark.consume(AdyenPaymentContracts.API.Authorise3ds2.Run.route) }
            Self.record("AdyenPaymentContracts.API.Cancel.Run.route", expected: 2) { Benchmark.consume(AdyenPaymentContracts.API.Cancel.Run.route) }
            Self.record("AdyenPaymentContracts.API.CancelOrRefund.Run.route", expected: 2) { Benchmark.consume(AdyenPaymentContracts.API.CancelOrRefund.Run.route) }
            Self.record("AdyenPaymentContracts.API.Capture.Run.route", expected: 2) { Benchmark.consume(AdyenPaymentContracts.API.Capture.Run.route) }
            Self.record("AdyenPaymentContracts.API.Donate.Run.route", expected: 2) { Benchmark.consume(AdyenPaymentContracts.API.Donate.Run.route) }
            Self.record("AdyenPaymentContracts.API.GetAuthenticationResult.Run.route", expected: 3) { Benchmark.consume(AdyenPaymentContracts.API.GetAuthenticationResult.Run.route) }
            Self.record("AdyenPaymentContracts.API.Refund.Run.route", expected: 2) { Benchmark.consume(AdyenPaymentContracts.API.Refund.Run.route) }
            Self.record("AdyenPaymentContracts.API.Retrieve3ds2Result.Run.route", expected: 3) { Benchmark.consume(AdyenPaymentContracts.API.Retrieve3ds2Result.Run.route) }
            Self.record("AdyenPaymentContracts.API.TechnicalCancel.Run.route", expected: 2) { Benchmark.consume(AdyenPaymentContracts.API.TechnicalCancel.Run.route) }
            Self.record("AdyenPaymentContracts.API.VoidPendingRefund.Run.route", expected: 3) { Benchmark.consume(AdyenPaymentContracts.API.VoidPendingRefund.Run.route) }
        }
    }
#endif

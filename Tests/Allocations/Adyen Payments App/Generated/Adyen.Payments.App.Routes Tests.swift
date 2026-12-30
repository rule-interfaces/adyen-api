#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen_Payments_App
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("AdyenPaymentsAppContracts.API.Merchants.PaymentsApps.List.route", expected: 3) { Benchmark.consume(AdyenPaymentsAppContracts.API.Merchants.PaymentsApps.List.route) }
            Self.record("AdyenPaymentsAppContracts.API.Merchants.PaymentsApps.Revoke.route", expected: 4) { Benchmark.consume(AdyenPaymentsAppContracts.API.Merchants.PaymentsApps.Revoke.route) }
            Self.record("AdyenPaymentsAppContracts.API.Merchants.Stores.PaymentsApps.List.route", expected: 4) {
                Benchmark.consume(AdyenPaymentsAppContracts.API.Merchants.Stores.PaymentsApps.List.route)
            }
            Self.record("AdyenPaymentsAppContracts.API.Merchants.Stores.GeneratePaymentsAppBoardingToken.route", expected: 4) {
                Benchmark.consume(AdyenPaymentsAppContracts.API.Merchants.Stores.GeneratePaymentsAppBoardingToken.route)
            }
            Self.record("AdyenPaymentsAppContracts.API.Merchants.GeneratePaymentsAppBoardingToken.route", expected: 3) {
                Benchmark.consume(AdyenPaymentsAppContracts.API.Merchants.GeneratePaymentsAppBoardingToken.route)
            }
        }
    }
#endif

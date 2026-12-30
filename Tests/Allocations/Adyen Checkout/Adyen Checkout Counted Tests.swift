#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen
    import Adyen_Checkout
    import Adyen_Checkout_Types
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `The mirror of AdyenCheckoutContracts.API.Donations.Request.Create, which hides a secret`() {
            let value1: Swift.String = "a"
            let value13: Swift.Int64 = 1
            let value14: Adyen.Checkout.Amount = Adyen.Checkout.Amount(currency: value1, value: value13)
            let value20: AdyenCheckoutContracts.API.Donations.Request.Create = AdyenCheckoutContracts.API.Donations.Request.Create(
                amount: value14,
                merchantAccount: value1,
                reference: value1,
                returnUrl: value1
            )
            Self.record("AdyenCheckoutContracts.API.Donations.Request.Create.customMirror", expected: 16) {
                Benchmark.consume(value20.customMirror)
            }
        }
    }
#endif

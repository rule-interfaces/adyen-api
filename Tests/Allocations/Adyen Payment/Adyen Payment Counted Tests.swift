#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen
    import Adyen_Payment
    import Adyen_Payment_Types
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `The mirror of AdyenPaymentContracts.API.Authorise3ds2.RequestValues.CallAsFunction, which hides a secret`() {
            let value1: Swift.String = "a"
            let value2: Swift.Int64 = 1
            let value3: Adyen.Payment.Amount = Adyen.Payment.Amount(currency: value1, value: value2)
            let value12: AdyenPaymentContracts.API.Authorise3ds2.RequestValues.CallAsFunction = AdyenPaymentContracts.API.Authorise3ds2.RequestValues.CallAsFunction(
                amount: value3,
                merchantAccount: value1,
                reference: value1
            )
            Self.record("AdyenPaymentContracts.API.Authorise3ds2.RequestValues.CallAsFunction.customMirror", expected: 18) {
                Benchmark.consume(value12.customMirror)
            }
        }
    }
#endif

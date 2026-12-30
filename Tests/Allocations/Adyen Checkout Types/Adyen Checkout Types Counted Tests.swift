#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen
    import Adyen_Checkout_Types
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `The mirror of Adyen.Checkout.PaymentDetailsResponse, which hides a secret`() {
            let value83: Adyen.Checkout.PaymentDetailsResponse = Adyen.Checkout.PaymentDetailsResponse()
            Self.record("Adyen.Checkout.PaymentDetailsResponse.customMirror", expected: 11) {
                Benchmark.consume(value83.customMirror)
            }
        }

        @Test
        func `The mirror of Adyen.Checkout.PaymentResponse, which hides a secret`() {
            let value175: Adyen.Checkout.PaymentResponse = Adyen.Checkout.PaymentResponse()
            Self.record("Adyen.Checkout.PaymentResponse.customMirror", expected: 11) {
                Benchmark.consume(value175.customMirror)
            }
        }
    }
#endif

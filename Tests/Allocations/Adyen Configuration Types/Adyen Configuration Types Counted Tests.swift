#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen
    import Adyen_Configuration_Types
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `The mirror of Adyen.Configuration.PaymentInstrumentRevealInfo, which hides a secret`() {
            let value5: Swift.String = "a"
            let value78: Adyen.Configuration.Expiry = Adyen.Configuration.Expiry()
            let value79: Adyen.Configuration.PaymentInstrumentRevealInfo = Adyen.Configuration.PaymentInstrumentRevealInfo(cvc: value5, expiration: value78, pan: value5)
            Self.record("Adyen.Configuration.PaymentInstrumentRevealInfo.customMirror", expected: 5) {
                Benchmark.consume(value79.customMirror)
            }
        }

        @Test
        func `The mirror of Adyen.Configuration.Authentication, which hides a secret`() {
            let value155: Adyen.Configuration.Authentication = Adyen.Configuration.Authentication()
            Self.record("Adyen.Configuration.Authentication.customMirror", expected: 5) {
                Benchmark.consume(value155.customMirror)
            }
        }

        @Test
        func `The mirror of Adyen.Configuration.Card, which hides a secret`() {
            let value5: Swift.String = "a"
            let value158: Adyen.Configuration.Card.FormFactor = Adyen.Configuration.Card.FormFactor.physical
            let value159: Adyen.Configuration.Card = Adyen.Configuration.Card(brand: value5, brandVariant: value5, cardholderName: value5, formFactor: value158)
            Self.record("Adyen.Configuration.Card.customMirror", expected: 8) {
                Benchmark.consume(value159.customMirror)
            }
        }
    }
#endif

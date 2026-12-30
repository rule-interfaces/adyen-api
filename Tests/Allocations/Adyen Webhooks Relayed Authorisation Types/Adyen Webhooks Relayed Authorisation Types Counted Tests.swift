#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen
    import Adyen_Webhooks_Relayed_Authorisation_Types
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `The mirror of Adyen.Webhooks.Relayed.Authorisation.Card, which hides a secret`() {
            let value1: Swift.String = "a"
            let value9: Adyen.Webhooks.Relayed.Authorisation.Card.FormFactor = Adyen.Webhooks.Relayed.Authorisation.Card.FormFactor.physical
            let value10: Adyen.Webhooks.Relayed.Authorisation.Card = Adyen.Webhooks.Relayed.Authorisation.Card(brand: value1, brandVariant: value1, cardholderName: value1, formFactor: value9)
            Self.record("Adyen.Webhooks.Relayed.Authorisation.Card.customMirror", expected: 8) {
                Benchmark.consume(value10.customMirror)
            }
        }

        @Test
        func `The mirror of Adyen.Webhooks.Relayed.Authorisation.Authentication, which hides a secret`() {
            let value11: Adyen.Webhooks.Relayed.Authorisation.Authentication = Adyen.Webhooks.Relayed.Authorisation.Authentication()
            Self.record("Adyen.Webhooks.Relayed.Authorisation.Authentication.customMirror", expected: 5) {
                Benchmark.consume(value11.customMirror)
            }
        }
    }
#endif

#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen
    import Adyen_Webhooks_Configuration_Types
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `The mirror of Adyen.Webhooks.Configuration.Card, which hides a secret`() {
            let value2: Swift.String = "a"
            let value79: Adyen.Webhooks.Configuration.Card.FormFactor = Adyen.Webhooks.Configuration.Card.FormFactor.physical
            let value80: Adyen.Webhooks.Configuration.Card = Adyen.Webhooks.Configuration.Card(brand: value2, brandVariant: value2, cardholderName: value2, formFactor: value79)
            Self.record("Adyen.Webhooks.Configuration.Card.customMirror", expected: 8) {
                Benchmark.consume(value80.customMirror)
            }
        }

        @Test
        func `The mirror of Adyen.Webhooks.Configuration.Authentication, which hides a secret`() {
            let value87: Adyen.Webhooks.Configuration.Authentication = Adyen.Webhooks.Configuration.Authentication()
            Self.record("Adyen.Webhooks.Configuration.Authentication.customMirror", expected: 5) {
                Benchmark.consume(value87.customMirror)
            }
        }
    }
#endif

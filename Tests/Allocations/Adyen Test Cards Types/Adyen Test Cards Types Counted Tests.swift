#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen
    import Adyen_Test_Cards_Types
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `The mirror of Adyen.Test.Cards.TestCardRange, which hides a secret`() {
            let value1: Swift.String = "a"
            let value2: Adyen.Test.Cards.TestCardRange.ExpiryMonth = Adyen.Test.Cards.TestCardRange.ExpiryMonth.april
            let value3: Swift.Int32 = 1
            let value5: Adyen.Test.Cards.TestCardRange = Adyen.Test.Cards.TestCardRange(cardHolderName: value1, expiryMonth: value2, expiryYear: value3, rangeEnd: value1, rangeStart: value1)
            Self.record("Adyen.Test.Cards.TestCardRange.customMirror", expected: 5) {
                Benchmark.consume(value5.customMirror)
            }
        }
    }
#endif

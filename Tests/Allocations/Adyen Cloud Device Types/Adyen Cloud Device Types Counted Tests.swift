#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen
    import Adyen_Cloud_Device_Types
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `The mirror of Adyen.Cloud.Device.PaymentToken, which hides a secret`() {
            let value119: Adyen.Cloud.Device.PaymentToken.TokenRequestedType = Adyen.Cloud.Device.PaymentToken.TokenRequestedType.transaction
            let value6: Swift.String = "a"
            let value120: Adyen.Cloud.Device.PaymentToken = Adyen.Cloud.Device.PaymentToken(tokenRequestedType: value119, tokenValue: value6)
            Self.record("Adyen.Cloud.Device.PaymentToken.customMirror", expected: 5) {
                Benchmark.consume(value120.customMirror)
            }
        }
    }
#endif

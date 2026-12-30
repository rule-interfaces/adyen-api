#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen
    import Adyen_Soft_POS
    import Adyen_Soft_POS_Types
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `The mirror of AdyenSoftPOSContracts.API.Auth.Certificate.Request.Create, which hides a secret`() {
            let value1: Swift.String = "a"
            let value2: AdyenSoftPOSContracts.API.Auth.Certificate.Request.Create = AdyenSoftPOSContracts.API.Auth.Certificate.Request.Create(merchantAccount: value1, setupToken: value1)
            Self.record("AdyenSoftPOSContracts.API.Auth.Certificate.Request.Create.customMirror", expected: 5) {
                Benchmark.consume(value2.customMirror)
            }
        }
    }
#endif

#if (os(macOS) || os(Linux)) && !DEBUG
    import Adyen
    import Adyen_Management_Types
    import Benchmark
    import Testing

    extension Allocations {
        @Test
        func `The mirror of Adyen.Management.CreateCompanyApiCredentialResponse, which hides a secret`() {
            let value9: Swift.Bool = true
            let value10: [Swift.String] = ["a", "b"]
            let value5: Swift.String = "a"
            let value11: Adyen.Management.CreateCompanyApiCredentialResponse = Adyen.Management.CreateCompanyApiCredentialResponse(
                active: value9,
                allowedIpAddresses: value10,
                apiKey: value5,
                associatedMerchantAccounts: value10,
                clientKey: value5,
                id: value5,
                password: value5,
                roles: value10,
                username: value5
            )
            Self.record("Adyen.Management.CreateCompanyApiCredentialResponse.customMirror", expected: 5) {
                Benchmark.consume(value11.customMirror)
            }
        }

        @Test
        func `The mirror of Adyen.Management.CreateApiCredentialResponse, which hides a secret`() {
            let value9: Swift.Bool = true
            let value10: [Swift.String] = ["a", "b"]
            let value5: Swift.String = "a"
            let value48: Adyen.Management.CreateApiCredentialResponse = Adyen.Management.CreateApiCredentialResponse(
                active: value9,
                allowedIpAddresses: value10,
                apiKey: value5,
                clientKey: value5,
                id: value5,
                password: value5,
                roles: value10,
                username: value5
            )
            Self.record("Adyen.Management.CreateApiCredentialResponse.customMirror", expected: 5) {
                Benchmark.consume(value48.customMirror)
            }
        }
    }
#endif

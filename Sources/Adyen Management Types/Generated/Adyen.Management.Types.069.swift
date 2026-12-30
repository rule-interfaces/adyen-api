public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificateSearchResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Adyen.Management.ClientCertificateWithChain]

        public init(data: [Adyen.Management.ClientCertificateWithChain]) {
            self.data = data
        }
    }
}

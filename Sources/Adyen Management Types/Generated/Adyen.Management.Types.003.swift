import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReprocessAndroidAppResponse: Hashable, Sendable, JSON.Coded {
        @Named("Message")
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AndroidCertificatesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Adyen.Management.AndroidCertificate]?

        public init(data: [Adyen.Management.AndroidCertificate]? = nil) {
            self.data = data
        }
    }
}

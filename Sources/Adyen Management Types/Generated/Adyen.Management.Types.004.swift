public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadAndroidCertificateResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllowedOriginsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Adyen.Management.AllowedOrigin]?

        public init(data: [Adyen.Management.AllowedOrigin]? = nil) {
            self.data = data
        }
    }
}

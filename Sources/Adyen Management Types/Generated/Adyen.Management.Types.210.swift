import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmexResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("midNumber")
        public var midNumber: String?
        @Named("reuseMidNumber")
        public var reuseMidNumber: Bool?
        @Named("serviceLevel")
        public var serviceLevel: String?

        public init(midNumber: String? = nil, reuseMidNumber: Bool? = nil, serviceLevel: String? = nil) {
            self.midNumber = midNumber
            self.reuseMidNumber = reuseMidNumber
            self.serviceLevel = serviceLevel
        }
    }
}

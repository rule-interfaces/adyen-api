import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RiskData: Hashable, Sendable, JSON.Coded {
        @Named("clientData")
        public var clientData: String?
        @Named("customFields")
        public var customFields: [String: String]?
        @Named("fraudOffset")
        public var fraudOffset: Int32?
        @Named("profileReference")
        public var profileReference: String?

        public init(clientData: String? = nil, customFields: [String: String]? = nil, fraudOffset: Int32? = nil, profileReference: String? = nil) {
            self.clientData = clientData
            self.customFields = customFields
            self.fraudOffset = fraudOffset
            self.profileReference = profileReference
        }
    }
}

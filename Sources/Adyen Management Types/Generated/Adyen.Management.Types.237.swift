import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayMeResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        public var logo: String?
        @Named("supportEmail")
        public var supportEmail: String?

        public init(displayName: String? = nil, logo: String? = nil, supportEmail: String? = nil) {
            self.displayName = displayName
            self.logo = logo
            self.supportEmail = supportEmail
        }
    }
}

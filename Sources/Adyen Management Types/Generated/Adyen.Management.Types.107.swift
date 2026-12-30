import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PayMeInfo: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String
        public var logo: String
        @Named("supportEmail")
        public var supportEmail: String

        public init(displayName: String, logo: String, supportEmail: String) {
            self.displayName = displayName
            self.logo = logo
            self.supportEmail = supportEmail
        }
    }
}

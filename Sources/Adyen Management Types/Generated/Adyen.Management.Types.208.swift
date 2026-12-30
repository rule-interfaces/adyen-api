import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AfterpayTouchResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("supportEmail")
        public var supportEmail: String?
        @Named("supportUrl")
        public var supportUrl: String?

        public init(supportEmail: String? = nil, supportUrl: String? = nil) {
            self.supportEmail = supportEmail
            self.supportUrl = supportUrl
        }
    }
}

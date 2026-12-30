import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AfterpayTouchInfo: Hashable, Sendable, JSON.Coded {
        @Named("supportUrl")
        public var supportUrl: String
        @Named("supportEmail")
        public var supportEmail: String?

        public init(supportUrl: String, supportEmail: String? = nil) {
            self.supportUrl = supportUrl
            self.supportEmail = supportEmail
        }
    }
}

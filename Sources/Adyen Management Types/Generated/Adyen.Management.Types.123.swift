import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WeChatPayPosInfo: Hashable, Sendable, JSON.Coded {
        @Named("contactPersonName")
        public var contactPersonName: String
        public var email: String

        public init(contactPersonName: String, email: String) {
            self.contactPersonName = contactPersonName
            self.email = email
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactDetails: Hashable, Sendable, JSON.Coded {
        public var address: Adyen.Webhooks.Configuration.Address
        public var email: String
        public var phone: Adyen.Webhooks.Configuration.Phone
        @Named("webAddress")
        public var webAddress: String?

        public init(address: Adyen.Webhooks.Configuration.Address, email: String, phone: Adyen.Webhooks.Configuration.Phone, webAddress: String? = nil) {
            self.address = address
            self.email = email
            self.phone = phone
            self.webAddress = webAddress
        }
    }
}

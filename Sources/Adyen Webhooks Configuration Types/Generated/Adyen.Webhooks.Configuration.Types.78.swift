import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryContact: Hashable, Sendable, JSON.Coded {
        public var address: Adyen.Webhooks.Configuration.DeliveryAddress
        public var name: Adyen.Webhooks.Configuration.Name
        public var company: String?
        public var email: String?
        @Named("fullPhoneNumber")
        public var fullPhoneNumber: String?
        @Named("phoneNumber")
        public var phoneNumber: Adyen.Webhooks.Configuration.PhoneNumber?
        @Named("webAddress")
        public var webAddress: String?

        public init(
            address: Adyen.Webhooks.Configuration.DeliveryAddress,
            name: Adyen.Webhooks.Configuration.Name,
            company: String? = nil,
            email: String? = nil,
            fullPhoneNumber: String? = nil,
            phoneNumber: Adyen.Webhooks.Configuration.PhoneNumber? = nil,
            webAddress: String? = nil
        ) {
            self.address = address
            self.name = name
            self.company = company
            self.email = email
            self.fullPhoneNumber = fullPhoneNumber
            self.phoneNumber = phoneNumber
            self.webAddress = webAddress
        }
    }
}

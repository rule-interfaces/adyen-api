import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryContact: Hashable, Sendable, JSON.Coded {
        public var address: Adyen.Configuration.DeliveryAddress
        public var name: Adyen.Configuration.Name
        public var company: String?
        public var email: String?
        @Named("fullPhoneNumber")
        public var fullPhoneNumber: String?
        @Named("phoneNumber")
        public var phoneNumber: Adyen.Configuration.PhoneNumber?
        @Named("webAddress")
        public var webAddress: String?

        public init(
            address: Adyen.Configuration.DeliveryAddress,
            name: Adyen.Configuration.Name,
            company: String? = nil,
            email: String? = nil,
            fullPhoneNumber: String? = nil,
            phoneNumber: Adyen.Configuration.PhoneNumber? = nil,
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

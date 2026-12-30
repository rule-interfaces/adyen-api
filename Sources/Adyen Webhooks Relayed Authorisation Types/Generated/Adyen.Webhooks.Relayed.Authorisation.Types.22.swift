import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Relayed.Authorisation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryContact: Hashable, Sendable, JSON.Coded {
        public var address: Adyen.Webhooks.Relayed.Authorisation.DeliveryAddress
        public var name: Adyen.Webhooks.Relayed.Authorisation.Name
        public var company: String?
        public var email: String?
        public var phone: Adyen.Webhooks.Relayed.Authorisation.Phone?
        @Named("webAddress")
        public var webAddress: String?

        public init(
            address: Adyen.Webhooks.Relayed.Authorisation.DeliveryAddress,
            name: Adyen.Webhooks.Relayed.Authorisation.Name,
            company: String? = nil,
            email: String? = nil,
            phone: Adyen.Webhooks.Relayed.Authorisation.Phone? = nil,
            webAddress: String? = nil
        ) {
            self.address = address
            self.name = name
            self.company = company
            self.email = email
            self.phone = phone
            self.webAddress = webAddress
        }
    }
}

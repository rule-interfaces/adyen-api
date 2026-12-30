import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var city: String
        public var country: String
        @Named("houseNumberOrName")
        public var houseNumberOrName: String
        @Named("postalCode")
        public var postalCode: String
        public var street: String
        @Named("stateOrProvince")
        public var stateOrProvince: String?

        public init(city: String, country: String, houseNumberOrName: String, postalCode: String, street: String, stateOrProvince: String? = nil) {
            self.city = city
            self.country = country
            self.houseNumberOrName = houseNumberOrName
            self.postalCode = postalCode
            self.street = street
            self.stateOrProvince = stateOrProvince
        }
    }
}

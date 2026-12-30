import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ViasAddress: Hashable, Sendable, JSON.Coded {
        public var country: String
        public var city: String?
        @Named("houseNumberOrName")
        public var houseNumberOrName: String?
        @Named("postalCode")
        public var postalCode: String?
        @Named("stateOrProvince")
        public var stateOrProvince: String?
        public var street: String?

        public init(country: String, city: String? = nil, houseNumberOrName: String? = nil, postalCode: String? = nil, stateOrProvince: String? = nil, street: String? = nil) {
            self.country = country
            self.city = city
            self.houseNumberOrName = houseNumberOrName
            self.postalCode = postalCode
            self.stateOrProvince = stateOrProvince
            self.street = street
        }
    }
}

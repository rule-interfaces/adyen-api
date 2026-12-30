import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeliveryAddress: Hashable, Sendable, JSON.Coded {
        public var city: String
        public var country: String
        @Named("houseNumberOrName")
        public var houseNumberOrName: String
        @Named("postalCode")
        public var postalCode: String
        public var street: String
        @Named("firstName")
        public var firstName: String?
        @Named("lastName")
        public var lastName: String?
        @Named("stateOrProvince")
        public var stateOrProvince: String?

        public init(city: String, country: String, houseNumberOrName: String, postalCode: String, street: String, firstName: String? = nil, lastName: String? = nil, stateOrProvince: String? = nil) {
            self.city = city
            self.country = country
            self.houseNumberOrName = houseNumberOrName
            self.postalCode = postalCode
            self.street = street
            self.firstName = firstName
            self.lastName = lastName
            self.stateOrProvince = stateOrProvince
        }
    }
}

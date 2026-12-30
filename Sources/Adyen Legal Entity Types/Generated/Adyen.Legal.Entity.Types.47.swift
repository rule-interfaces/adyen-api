import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Legal.Entity {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var country: String
        public var city: String?
        @Named("postalCode")
        public var postalCode: String?
        @Named("stateOrProvince")
        public var stateOrProvince: String?
        public var street: String?
        public var street2: String?

        public init(country: String, city: String? = nil, postalCode: String? = nil, stateOrProvince: String? = nil, street: String? = nil, street2: String? = nil) {
            self.country = country
            self.city = city
            self.postalCode = postalCode
            self.stateOrProvince = stateOrProvince
            self.street = street
            self.street2 = street2
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Relayed.Authorisation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkAddress: Hashable, Sendable, JSON.Coded {
        public var country: String
        public var city: String?
        public var company: String?
        public var email: String?
        @Named("houseNumberOrName")
        public var houseNumberOrName: String?
        public var line1: String?
        public var line2: String?
        public var line3: String?
        public var mobile: String?
        public var name: String?
        @Named("postalCode")
        public var postalCode: String?
        @Named("stateOrProvince")
        public var stateOrProvince: String?
        public var street: String?

        public init(
            country: String,
            city: String? = nil,
            company: String? = nil,
            email: String? = nil,
            houseNumberOrName: String? = nil,
            line1: String? = nil,
            line2: String? = nil,
            line3: String? = nil,
            mobile: String? = nil,
            name: String? = nil,
            postalCode: String? = nil,
            stateOrProvince: String? = nil,
            street: String? = nil
        ) {
            self.country = country
            self.city = city
            self.company = company
            self.email = email
            self.houseNumberOrName = houseNumberOrName
            self.line1 = line1
            self.line2 = line2
            self.line3 = line3
            self.mobile = mobile
            self.name = name
            self.postalCode = postalCode
            self.stateOrProvince = stateOrProvince
            self.street = street
        }
    }
}

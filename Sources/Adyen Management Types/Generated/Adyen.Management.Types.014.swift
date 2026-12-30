import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address: Hashable, Sendable, JSON.Coded {
        public var city: String?
        @Named("companyName")
        public var companyName: String?
        public var country: String?
        @Named("postalCode")
        public var postalCode: String?
        @Named("stateOrProvince")
        public var stateOrProvince: String?
        @Named("streetAddress")
        public var streetAddress: String?
        @Named("streetAddress2")
        public var streetAddress2: String?

        public init(
            city: String? = nil,
            companyName: String? = nil,
            country: String? = nil,
            postalCode: String? = nil,
            stateOrProvince: String? = nil,
            streetAddress: String? = nil,
            streetAddress2: String? = nil
        ) {
            self.city = city
            self.companyName = companyName
            self.country = country
            self.postalCode = postalCode
            self.stateOrProvince = stateOrProvince
            self.streetAddress = streetAddress
            self.streetAddress2 = streetAddress2
        }
    }
}

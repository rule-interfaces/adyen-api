import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Accounting {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Address2: Hashable, Sendable, JSON.Coded {
        public var country: String
        public var city: String?
        public var line1: String?
        public var line2: String?
        @Named("postalCode")
        public var postalCode: String?
        @Named("stateOrProvince")
        public var stateOrProvince: String?

        public init(country: String, city: String? = nil, line1: String? = nil, line2: String? = nil, postalCode: String? = nil, stateOrProvince: String? = nil) {
            self.country = country
            self.city = city
            self.line1 = line1
            self.line2 = line2
            self.postalCode = postalCode
            self.stateOrProvince = stateOrProvince
        }
    }
}

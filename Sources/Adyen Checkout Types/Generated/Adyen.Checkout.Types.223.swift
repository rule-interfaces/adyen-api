import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Destination: Hashable, Sendable, JSON.Coded {
        @Named("countryCode")
        public var countryCode: String?
        @Named("postalCode")
        public var postalCode: String?
        @Named("stateOrProvince")
        public var stateOrProvince: String?

        public init(countryCode: String? = nil, postalCode: String? = nil, stateOrProvince: String? = nil) {
            self.countryCode = countryCode
            self.postalCode = postalCode
            self.stateOrProvince = stateOrProvince
        }
    }
}

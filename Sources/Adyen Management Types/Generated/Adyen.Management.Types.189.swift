public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configuration: Hashable, Sendable, JSON.Coded {
        public var brand: String
        public var currencies: [Adyen.Management.Currency]
        public var commercial: Bool?
        public var country: [String]?
        public var sources: [String]?

        public init(brand: String, currencies: [Adyen.Management.Currency], commercial: Bool? = nil, country: [String]? = nil, sources: [String]? = nil) {
            self.brand = brand
            self.currencies = currencies
            self.commercial = commercial
            self.country = country
            self.sources = sources
        }
    }
}

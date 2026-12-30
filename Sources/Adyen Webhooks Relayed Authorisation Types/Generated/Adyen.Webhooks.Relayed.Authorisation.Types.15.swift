import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Relayed.Authorisation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NameLocation: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?
        @Named("countryOfOrigin")
        public var countryOfOrigin: String?
        public var name: String?
        @Named("rawData")
        public var rawData: String?
        public var state: String?

        public init(city: String? = nil, country: String? = nil, countryOfOrigin: String? = nil, name: String? = nil, rawData: String? = nil, state: String? = nil) {
            self.city = city
            self.country = country
            self.countryOfOrigin = countryOfOrigin
            self.name = name
            self.rawData = rawData
            self.state = state
        }
    }
}

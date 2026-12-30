import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Checkout {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Donation: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var type: String
        @Named("donationType")
        public var donationType: String?
        @Named("maxRoundupAmount")
        public var maxRoundupAmount: Int64?
        public var values: [Int64]?

        public init(currency: String, type: String, donationType: String? = nil, maxRoundupAmount: Int64? = nil, values: [Int64]? = nil) {
            self.currency = currency
            self.type = type
            self.donationType = donationType
            self.maxRoundupAmount = maxRoundupAmount
            self.values = values
        }
    }
}

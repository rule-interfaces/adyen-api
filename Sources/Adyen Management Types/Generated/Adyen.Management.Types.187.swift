import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MinorUnitsMonetaryValue: Hashable, Sendable, JSON.Coded {
        public var amount: Int32?
        @Named("currencyCode")
        public var currencyCode: String?

        public init(amount: Int32? = nil, currencyCode: String? = nil) {
            self.amount = amount
            self.currencyCode = currencyCode
        }
    }
}

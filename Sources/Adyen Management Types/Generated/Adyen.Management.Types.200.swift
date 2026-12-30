import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DonationAmountUpdate: Hashable, Sendable, JSON.Coded {
        public var amounts: [Int64]?
        @Named("currencyCode")
        public var currencyCode: String?

        public init(amounts: [Int64]? = nil, currencyCode: String? = nil) {
            self.amounts = amounts
            self.currencyCode = currencyCode
        }
    }
}

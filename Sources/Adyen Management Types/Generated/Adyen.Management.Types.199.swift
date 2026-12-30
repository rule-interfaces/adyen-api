import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DonationAmount: Hashable, Sendable, JSON.Coded {
        public var amounts: [Int64]
        @Named("currencyCode")
        public var currencyCode: String

        public init(amounts: [Int64], currencyCode: String) {
            self.amounts = amounts
            self.currencyCode = currencyCode
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConvertedAmount: Hashable, Sendable, JSON.Coded {
        @Named("AmountValue")
        public var amountValue: JSON.Decimal
        @Named("Currency")
        public var currency: String

        public init(amountValue: JSON.Decimal, currency: String) {
            self.amountValue = amountValue
            self.currency = currency
        }
    }
}

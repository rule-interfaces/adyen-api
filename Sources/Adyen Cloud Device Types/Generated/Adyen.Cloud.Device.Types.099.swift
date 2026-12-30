import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CurrencyConversion: Hashable, Sendable, JSON.Coded {
        @Named("ConvertedAmount")
        public var convertedAmount: Adyen.Cloud.Device.ConvertedAmount
        @Named("CustomerApprovedFlag")
        public var customerApprovedFlag: Bool?
        @Named("Rate")
        public var rate: JSON.Decimal?
        @Named("Markup")
        public var markup: JSON.Decimal?
        @Named("Commission")
        public var commission: JSON.Decimal?
        @Named("Declaration")
        public var declaration: String?

        public init(
            convertedAmount: Adyen.Cloud.Device.ConvertedAmount,
            customerApprovedFlag: Bool? = nil,
            rate: JSON.Decimal? = nil,
            markup: JSON.Decimal? = nil,
            commission: JSON.Decimal? = nil,
            declaration: String? = nil
        ) {
            self.convertedAmount = convertedAmount
            self.customerApprovedFlag = customerApprovedFlag
            self.rate = rate
            self.markup = markup
            self.commission = commission
            self.declaration = declaration
        }
    }
}

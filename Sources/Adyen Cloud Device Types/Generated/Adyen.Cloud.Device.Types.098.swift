import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmountsResp: Hashable, Sendable, JSON.Coded {
        @Named("AuthorizedAmount")
        public var authorizedAmount: JSON.Decimal
        @Named("Currency")
        public var currency: String?
        @Named("TotalRebatesAmount")
        public var totalRebatesAmount: JSON.Decimal?
        @Named("TotalFeesAmount")
        public var totalFeesAmount: JSON.Decimal?
        @Named("CashBackAmount")
        public var cashBackAmount: JSON.Decimal?
        @Named("TipAmount")
        public var tipAmount: JSON.Decimal?

        public init(
            authorizedAmount: JSON.Decimal,
            currency: String? = nil,
            totalRebatesAmount: JSON.Decimal? = nil,
            totalFeesAmount: JSON.Decimal? = nil,
            cashBackAmount: JSON.Decimal? = nil,
            tipAmount: JSON.Decimal? = nil
        ) {
            self.authorizedAmount = authorizedAmount
            self.currency = currency
            self.totalRebatesAmount = totalRebatesAmount
            self.totalFeesAmount = totalFeesAmount
            self.cashBackAmount = cashBackAmount
            self.tipAmount = tipAmount
        }
    }
}

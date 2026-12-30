import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Adyen.Cloud.Device {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmountsReq: Hashable, Sendable, JSON.Coded {
        @Named("Currency")
        public var currency: String
        @Named("RequestedAmount")
        public var requestedAmount: JSON.Decimal
        @Named("CashBackAmount")
        public var cashBackAmount: JSON.Decimal?
        @Named("TipAmount")
        public var tipAmount: JSON.Decimal?
        @Named("PaidAmount")
        public var paidAmount: JSON.Decimal?
        @Named("MinimumAmountToDeliver")
        public var minimumAmountToDeliver: JSON.Decimal?
        @Named("MaximumCashBackAmount")
        public var maximumCashBackAmount: JSON.Decimal?
        @Named("MinimumSplitAmount")
        public var minimumSplitAmount: JSON.Decimal?

        public init(
            currency: String,
            requestedAmount: JSON.Decimal,
            cashBackAmount: JSON.Decimal? = nil,
            tipAmount: JSON.Decimal? = nil,
            paidAmount: JSON.Decimal? = nil,
            minimumAmountToDeliver: JSON.Decimal? = nil,
            maximumCashBackAmount: JSON.Decimal? = nil,
            minimumSplitAmount: JSON.Decimal? = nil
        ) {
            self.currency = currency
            self.requestedAmount = requestedAmount
            self.cashBackAmount = cashBackAmount
            self.tipAmount = tipAmount
            self.paidAmount = paidAmount
            self.minimumAmountToDeliver = minimumAmountToDeliver
            self.maximumCashBackAmount = maximumCashBackAmount
            self.minimumSplitAmount = minimumSplitAmount
        }
    }
}

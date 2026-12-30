import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Adyen.Foreign.Exchange {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CalculateRateResponseItem: Hashable, Sendable, JSON.Coded {
        @Named("appliedExchangeRate")
        public var appliedExchangeRate: JSON.Decimal?
        @Named("exchangeSide")
        public var exchangeSide: String?
        @Named("sourceAmount")
        public var sourceAmount: Adyen.Foreign.Exchange.Amount?
        @Named("targetAmount")
        public var targetAmount: Adyen.Foreign.Exchange.Amount?
        public var type: String?

        public init(
            appliedExchangeRate: JSON.Decimal? = nil,
            exchangeSide: String? = nil,
            sourceAmount: Adyen.Foreign.Exchange.Amount? = nil,
            targetAmount: Adyen.Foreign.Exchange.Amount? = nil,
            type: String? = nil
        ) {
            self.appliedExchangeRate = appliedExchangeRate
            self.exchangeSide = exchangeSide
            self.sourceAmount = sourceAmount
            self.targetAmount = targetAmount
            self.type = type
        }
    }
}

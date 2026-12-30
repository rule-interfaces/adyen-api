import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Bin.Lookup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostEstimateResponse: Hashable, Sendable, JSON.Coded {
        @Named("cardBin")
        public var cardBin: Adyen.Bin.Lookup.CardBin?
        @Named("costEstimateAmount")
        public var costEstimateAmount: Adyen.Bin.Lookup.Amount?
        @Named("costEstimateReference")
        public var costEstimateReference: String?
        @Named("resultCode")
        public var resultCode: String?

        public init(cardBin: Adyen.Bin.Lookup.CardBin? = nil, costEstimateAmount: Adyen.Bin.Lookup.Amount? = nil, costEstimateReference: String? = nil, resultCode: String? = nil) {
            self.cardBin = cardBin
            self.costEstimateAmount = costEstimateAmount
            self.costEstimateReference = costEstimateReference
            self.resultCode = resultCode
        }
    }
}

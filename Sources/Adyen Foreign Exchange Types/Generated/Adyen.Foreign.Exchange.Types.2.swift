import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Foreign.Exchange {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CalculateRateResponse: Hashable, Sendable, JSON.Coded {
        @Named("exchangeCalculations")
        public var exchangeCalculations: [Adyen.Foreign.Exchange.CalculateRateResponseItem]?

        public init(exchangeCalculations: [Adyen.Foreign.Exchange.CalculateRateResponseItem]? = nil) {
            self.exchangeCalculations = exchangeCalculations
        }
    }
}

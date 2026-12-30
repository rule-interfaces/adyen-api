import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlipayPlusResponseInfo: Hashable, Sendable, JSON.Coded {
        @Named("settlementCurrencyCode")
        public var settlementCurrencyCode: String?

        public init(settlementCurrencyCode: String? = nil) {
            self.settlementCurrencyCode = settlementCurrencyCode
        }
    }
}

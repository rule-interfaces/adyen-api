public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopUpAmountUpdate: Hashable, Sendable, JSON.Coded {
        public var fixed: Adyen.Configuration.AmountUpdate?
        public var target: Adyen.Configuration.AmountUpdate?

        public init(fixed: Adyen.Configuration.AmountUpdate? = nil, target: Adyen.Configuration.AmountUpdate? = nil) {
            self.fixed = fixed
            self.target = target
        }
    }
}

public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopUpAmount: Hashable, Sendable, JSON.Coded {
        public var fixed: Adyen.Configuration.AmountDTO?
        public var target: Adyen.Configuration.AmountDTO?

        public init(fixed: Adyen.Configuration.AmountDTO? = nil, target: Adyen.Configuration.AmountDTO? = nil) {
            self.fixed = fixed
            self.target = target
        }
    }
}

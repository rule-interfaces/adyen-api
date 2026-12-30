import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commission: Hashable, Sendable, JSON.Coded {
        @Named("fixedAmount")
        public var fixedAmount: Int64?
        @Named("variablePercentage")
        public var variablePercentage: Int64?

        public init(fixedAmount: Int64? = nil, variablePercentage: Int64? = nil) {
            self.fixedAmount = fixedAmount
            self.variablePercentage = variablePercentage
        }
    }
}

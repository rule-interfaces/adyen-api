import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RepaymentTerm: Hashable, Sendable, JSON.Coded {
        @Named("estimatedDays")
        public var estimatedDays: Int32
        @Named("maximumDays")
        public var maximumDays: Int32?

        public init(estimatedDays: Int32, maximumDays: Int32? = nil) {
            self.estimatedDays = estimatedDays
            self.maximumDays = maximumDays
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManualKeyEntry: Hashable, Sendable, JSON.Coded {
        @Named("maxAmount")
        public var maxAmount: Int32?

        public init(maxAmount: Int32? = nil) {
            self.maxAmount = maxAmount
        }
    }
}

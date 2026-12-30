public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refunds: Hashable, Sendable, JSON.Coded {
        public var referenced: Adyen.Management.Referenced?
        public var unreferenced: Adyen.Management.Unreferenced?

        public init(referenced: Adyen.Management.Referenced? = nil, unreferenced: Adyen.Management.Unreferenced? = nil) {
            self.referenced = referenced
            self.unreferenced = unreferenced
        }
    }
}

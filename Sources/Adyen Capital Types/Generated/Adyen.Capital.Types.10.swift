public import JSON
public import JSON_Macros

extension Adyen.Capital {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Grants: Hashable, Sendable, JSON.Coded {
        public var grants: [Adyen.Capital.Grant]

        public init(grants: [Adyen.Capital.Grant]) {
            self.grants = grants
        }
    }
}

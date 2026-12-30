public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapitalGrants: Hashable, Sendable, JSON.Coded {
        public var grants: [Adyen.Transfers.CapitalGrant]

        public init(grants: [Adyen.Transfers.CapitalGrant]) {
            self.grants = grants
        }
    }
}

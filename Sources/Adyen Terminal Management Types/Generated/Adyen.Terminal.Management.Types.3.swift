public import JSON
public import JSON_Macros

extension Adyen.Terminal.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetStoresUnderAccountResponse: Hashable, Sendable, JSON.Coded {
        public var stores: [Adyen.Terminal.Management.Store]?

        public init(stores: [Adyen.Terminal.Management.Store]? = nil) {
            self.stores = stores
        }
    }
}

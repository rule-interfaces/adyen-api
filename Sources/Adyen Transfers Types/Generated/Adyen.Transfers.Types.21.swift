public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var next: Adyen.Transfers.Link?
        public var prev: Adyen.Transfers.Link?

        public init(next: Adyen.Transfers.Link? = nil, prev: Adyen.Transfers.Link? = nil) {
            self.next = next
            self.prev = prev
        }
    }
}

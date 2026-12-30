import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionSearchResponse: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: Adyen.Transfers.Links?
        public var data: [Adyen.Transfers.Transaction]?

        public init(links: Adyen.Transfers.Links? = nil, data: [Adyen.Transfers.Transaction]? = nil) {
            self.links = links
            self.data = data
        }
    }
}

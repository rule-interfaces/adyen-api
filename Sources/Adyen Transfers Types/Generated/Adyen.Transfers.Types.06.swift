import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindTransfersResponse: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: Adyen.Transfers.Links?
        public var data: [Adyen.Transfers.TransferData]?

        public init(links: Adyen.Transfers.Links? = nil, data: [Adyen.Transfers.TransferData]? = nil) {
            self.links = links
            self.data = data
        }
    }
}

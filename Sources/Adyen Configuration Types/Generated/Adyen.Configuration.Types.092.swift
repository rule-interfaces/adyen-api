import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAssociationsResponse: Hashable, Sendable, JSON.Coded {
        @Named("_links")
        public var links: Adyen.Configuration.Link
        public var data: [Adyen.Configuration.AssociationListing]
        @Named("itemsTotal")
        public var itemsTotal: Int32
        @Named("pagesTotal")
        public var pagesTotal: Int32

        public init(links: Adyen.Configuration.Link, data: [Adyen.Configuration.AssociationListing], itemsTotal: Int32, pagesTotal: Int32) {
            self.links = links
            self.data = data
            self.itemsTotal = itemsTotal
            self.pagesTotal = pagesTotal
        }
    }
}

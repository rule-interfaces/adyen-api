import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListNonprofitsResponse: Hashable, Sendable, JSON.Coded {
        @Named("itemsTotal")
        public var itemsTotal: Int32
        @Named("pagesTotal")
        public var pagesTotal: Int32
        @Named("_links")
        public var links: Adyen.Management.PaginationLinks?
        public var nonprofits: [Adyen.Management.Nonprofit]?

        public init(itemsTotal: Int32, pagesTotal: Int32, links: Adyen.Management.PaginationLinks? = nil, nonprofits: [Adyen.Management.Nonprofit]? = nil) {
            self.itemsTotal = itemsTotal
            self.pagesTotal = pagesTotal
            self.links = links
            self.nonprofits = nonprofits
        }
    }
}

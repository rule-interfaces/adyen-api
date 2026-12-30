import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCompanyApiCredentialsResponse: Hashable, Sendable, JSON.Coded {
        @Named("itemsTotal")
        public var itemsTotal: Int32
        @Named("pagesTotal")
        public var pagesTotal: Int32
        @Named("_links")
        public var links: Adyen.Management.PaginationLinks?
        public var data: [Adyen.Management.CompanyApiCredential]?

        public init(itemsTotal: Int32, pagesTotal: Int32, links: Adyen.Management.PaginationLinks? = nil, data: [Adyen.Management.CompanyApiCredential]? = nil) {
            self.itemsTotal = itemsTotal
            self.pagesTotal = pagesTotal
            self.links = links
            self.data = data
        }
    }
}

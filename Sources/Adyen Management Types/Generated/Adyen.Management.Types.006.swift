import Coder_Macros
public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllowedOrigin: Hashable, Sendable, JSON.Coded {
        public var domain: String
        @Named("_links")
        public var links: Adyen.Management.Links?
        public var id: String?

        public init(domain: String, links: Adyen.Management.Links? = nil, id: String? = nil) {
            self.domain = domain
            self.links = links
            self.id = id
        }
    }
}

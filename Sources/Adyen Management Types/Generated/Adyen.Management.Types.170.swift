public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinksElement: Hashable, Sendable, JSON.Coded {
        public var href: String?

        public init(href: String? = nil) {
            self.href = href
        }
    }
}

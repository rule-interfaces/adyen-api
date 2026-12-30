public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Href: Hashable, Sendable, JSON.Coded {
        public var href: String?

        public init(href: String? = nil) {
            self.href = href
        }
    }
}

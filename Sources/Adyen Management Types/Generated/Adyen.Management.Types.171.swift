public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginationLinks: Hashable, Sendable, JSON.Coded {
        public var first: Adyen.Management.LinksElement
        public var last: Adyen.Management.LinksElement
        public var `self`: Adyen.Management.LinksElement
        public var next: Adyen.Management.LinksElement?
        public var prev: Adyen.Management.LinksElement?

        public init(
            first: Adyen.Management.LinksElement,
            last: Adyen.Management.LinksElement,
            self _self: Adyen.Management.LinksElement,
            next: Adyen.Management.LinksElement? = nil,
            prev: Adyen.Management.LinksElement? = nil
        ) {
            self.first = first
            self.last = last
            self.`self` = _self
            self.next = next
            self.prev = prev
        }
    }
}

public import JSON
public import JSON_Macros

extension Adyen.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Link: Hashable, Sendable, JSON.Coded {
        public var first: Adyen.Configuration.Href?
        public var last: Adyen.Configuration.Href?
        public var next: Adyen.Configuration.Href?
        public var previous: Adyen.Configuration.Href?
        public var `self`: Adyen.Configuration.Href?

        public init(
            first: Adyen.Configuration.Href? = nil,
            last: Adyen.Configuration.Href? = nil,
            next: Adyen.Configuration.Href? = nil,
            previous: Adyen.Configuration.Href? = nil,
            self _self: Adyen.Configuration.Href? = nil
        ) {
            self.first = first
            self.last = last
            self.next = next
            self.previous = previous
            self.`self` = _self
        }
    }
}

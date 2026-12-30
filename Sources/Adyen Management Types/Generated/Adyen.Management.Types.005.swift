public import JSON
public import JSON_Macros

extension Adyen.Management {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var `self`: Adyen.Management.LinksElement

        public init(self _self: Adyen.Management.LinksElement) {
            self.`self` = _self
        }
    }
}

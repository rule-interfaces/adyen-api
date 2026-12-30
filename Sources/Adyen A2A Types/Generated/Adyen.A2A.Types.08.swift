public import JSON
public import JSON_Macros

extension Adyen.A2A {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var cancel: Adyen.A2A.Href?
        public var success: Adyen.A2A.Href?

        public init(cancel: Adyen.A2A.Href? = nil, success: Adyen.A2A.Href? = nil) {
            self.cancel = cancel
            self.success = success
        }
    }
}

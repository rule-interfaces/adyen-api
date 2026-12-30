public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Transfers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalReason: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var description: String?
        public var namespace: String?

        public init(code: String? = nil, description: String? = nil, namespace: String? = nil) {
            self.code = code
            self.description = description
            self.namespace = namespace
        }
    }
}

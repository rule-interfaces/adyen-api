public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenAuthentication: Hashable, Sendable, JSON.Coded {
        public var method: String?
        public var result: String?

        public init(method: String? = nil, result: String? = nil) {
            self.method = method
            self.result = result
        }
    }
}

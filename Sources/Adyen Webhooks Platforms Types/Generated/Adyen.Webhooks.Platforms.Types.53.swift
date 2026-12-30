public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Platforms {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Message: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var text: String?

        public init(code: String? = nil, text: String? = nil) {
            self.code = code
            self.text = text
        }
    }
}

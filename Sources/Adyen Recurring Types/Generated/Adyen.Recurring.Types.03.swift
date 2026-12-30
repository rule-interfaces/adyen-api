public import JSON
public import JSON_Macros

extension Adyen.Recurring {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisableResult: Hashable, Sendable, JSON.Coded {
        public var response: String?

        public init(response: String? = nil) {
            self.response = response
        }
    }
}

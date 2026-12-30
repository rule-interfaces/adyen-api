public import JSON
public import JSON_Macros

extension Adyen.Webhooks.Configuration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Expiry: Hashable, Sendable, JSON.Coded {
        public var month: String?
        public var year: String?

        public init(month: String? = nil, year: String? = nil) {
            self.month = month
            self.year = year
        }
    }
}
